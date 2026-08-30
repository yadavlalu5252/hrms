using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data.SqlClient;

public class DesignationService : IDesignationService
{

    SqlConnection conn;
    public DesignationService()
    {
        string cs = ConfigurationManager.ConnectionStrings["dbconn"].ConnectionString;
        conn = new SqlConnection(cs);
        conn.Open();
    }
    public string AddDesignation(Designation d)
    {
        string q = $"exec sp_SaveDesignation '{d.Name}','{d.DepartmentId}','{d.Status}'";

        SqlCommand cmd = new SqlCommand(q, conn);

        string msg = cmd.ExecuteScalar().ToString();

        return msg;
    }

    public string DeleteDesignation(int id)
    {
        string q = $"exec sp_DeleteDesignation '{id}'";

        SqlCommand cmd = new SqlCommand(q, conn);

        string msg = cmd.ExecuteScalar().ToString();

        return msg;
    }

    public List<Designation> FetchAllDesignation()
    {
        string q = "exec sp_FetchAllDesignation";

        SqlCommand cmd = new SqlCommand(q, conn);

        SqlDataReader rdr = cmd.ExecuteReader();

        var list = new List<Designation>();

        while (rdr.Read())
        {
            Designation d = new Designation()
            {
                DesignationId = int.Parse(rdr["DesignationId"].ToString()),
                Name = rdr["Name"].ToString(),
                DepartmentId = int.Parse(rdr["DepartmentId"].ToString()),
                DepartmentName = rdr["DepartmentName"].ToString(),
                NoOfEmployee = rdr["NoOfEmployee"] == DBNull.Value ? 0 : int.Parse(rdr["NoOfEmployee"].ToString()),
                Status = rdr["Status"].ToString(),
                CreatedBy = rdr["CreatedBy"].ToString(),
                ModifiedBy = rdr["ModifiedBy"].ToString()
            };

            list.Add(d);
        }

        return list;
    }

    public Designation FetchDesignationById(int id)
    {
        string q = $"exec sp_FetchDesignationById '{id}'";

        SqlCommand cmd = new SqlCommand(q, conn);

        SqlDataReader rdr = cmd.ExecuteReader();

        Designation d = null;

        if (rdr.Read())
        {
            d = new Designation()
            {
                DesignationId = int.Parse(rdr["DesignationId"].ToString()),
                Name = rdr["Name"].ToString(),
                DepartmentId = int.Parse(rdr["DepartmentId"].ToString()),
                DepartmentName = rdr["DepartmentName"].ToString(),
                NoOfEmployee = rdr["NoOfEmployee"] == DBNull.Value ? 0 : int.Parse(rdr["NoOfEmployee"].ToString()),
                Status = rdr["Status"].ToString(),
                CreatedBy = rdr["CreatedBy"].ToString(),
                ModifiedBy = rdr["ModifiedBy"].ToString()
            };
        }

        return d;
    }

    public string UpdateDesignation(Designation d)
    {
        string q = $"exec sp_UpdateDesignation '{d.DesignationId}','{d.Name}','{d.DepartmentId}','{d.Status}'";

        SqlCommand cmd = new SqlCommand(q, conn);

        string msg = cmd.ExecuteScalar().ToString();

        return msg;
    }
}