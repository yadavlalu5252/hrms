using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data.SqlClient;

public class RoleService : IRoleService
{
    SqlConnection conn;
    public RoleService()
    {
        string cs = ConfigurationManager.ConnectionStrings["dbconn"].ConnectionString;
        conn = new SqlConnection(cs);
        conn.Open();
    }

    public string AddRole(Role r)
    {
        string q = $"exec sp_SaveRole '{r.RoleName}','{r.Status}'";

        SqlCommand cmd = new SqlCommand(q, conn);

        string msg = cmd.ExecuteScalar().ToString();

        return msg;
    }

    public List<Role> FetchAllRole()
    {
        string q = "exec sp_FetchAllRole";

        SqlCommand cmd = new SqlCommand(q, conn);

        SqlDataReader rdr = cmd.ExecuteReader();

        var list = new List<Role>();

        while (rdr.Read())
        {
            Role r = new Role()
            {
                RoleId = int.Parse(rdr["RoleId"].ToString()),
                RoleName = rdr["RoleName"].ToString(),
                Status = rdr["Status"].ToString(),
                CreatedAt = rdr["CreatedAt"] == DBNull.Value ? DateTime.MinValue : DateTime.Parse(rdr["CreatedAt"].ToString()),
                CreatedBy = rdr["CreatedBy"].ToString(),
                ModifiedBy = rdr["ModifiedBy"].ToString(),
                ModifiedAt = rdr["ModifiedAt"] == DBNull.Value ? DateTime.MinValue : DateTime.Parse(rdr["ModifiedAt"].ToString())
            };

            list.Add(r);
        }

        return list;
    }

    public Role FetchRoleById(int id)
    {
        string q = $"exec sp_GetRoleById '{id}'";

        SqlCommand cmd = new SqlCommand(q, conn);

        SqlDataReader rdr = cmd.ExecuteReader();

        Role r = null;

        if (rdr.Read())
        {
            r = new Role()
            {
                RoleId = int.Parse(rdr["RoleId"].ToString()),
                RoleName = rdr["RoleName"].ToString(),
                Status = rdr["Status"].ToString(),
                CreatedAt = rdr["CreatedAt"] == DBNull.Value ? DateTime.MinValue : DateTime.Parse(rdr["CreatedAt"].ToString()),
                CreatedBy = rdr["CreatedBy"].ToString(),
                ModifiedBy = rdr["ModifiedBy"].ToString(),
                ModifiedAt = rdr["ModifiedAt"] == DBNull.Value ? DateTime.MinValue : DateTime.Parse(rdr["ModifiedAt"].ToString())
            };
        }

        return r;
    }

    public string UpdateRole(Role r)
    {
        string q = $"exec sp_UpdateRole '{r.RoleId}','{r.RoleName}','{r.Status}'";

        SqlCommand cmd = new SqlCommand(q, conn);

        string msg = cmd.ExecuteScalar().ToString();

        return msg;
    }

    public string DeleteRole(int id)
    {
        string q = $"exec sp_DeleteRole '{id}'";

        SqlCommand cmd = new SqlCommand(q, conn);

        string msg = cmd.ExecuteScalar().ToString();

        return msg;
    }
}