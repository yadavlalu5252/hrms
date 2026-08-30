using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data.SqlClient;

public class DepartmentService : IDepartmentService
{
    SqlConnection conn;
    public DepartmentService()
    {
        string cs = ConfigurationManager.ConnectionStrings["dbconn"].ConnectionString;
        conn = new SqlConnection(cs);
        conn.Open();
    }
    public string AddDepartment(Department d)
    {
        string q = $"exec sp_AddDepartment '{d.DeptName}','{d.DeptStatus}'";
        SqlCommand cmd = new SqlCommand(q, conn);

        string msg = cmd.ExecuteScalar().ToString();

        return msg;

    }



    public List<Department> FetchAllDepartment()
    {

        string q = "exec sp_FetchAllDepartment";
        SqlCommand cmd = new SqlCommand(q, conn);
        SqlDataReader rdr = cmd.ExecuteReader();

        var list = new List<Department>();

        while (rdr.Read())
        {
            Department d = new Department()
            {
                DeptId = int.Parse(rdr["DepartmentId"].ToString()),
                DeptName = rdr["Name"].ToString(),
                DeptEmpSize = rdr["NoOfEmployee"] == DBNull.Value ? 0 : int.Parse(rdr["NoOfEmployee"].ToString()),
                DeptStatus = rdr["Status"].ToString(),
                DeptCreatedBy = rdr["CreatedBy"].ToString(),
                DeptModifiedBy = rdr["ModifiedBy"].ToString()
            };

            list.Add(d);
        }

        return list;
}

    public string UpdateDepartment(Department d)
    {
        string q = $"exec sp_UpdateDepartment '{d.DeptId}','{d.DeptName}','{d.DeptStatus}'";

        SqlCommand cmd = new SqlCommand(q, conn);

        string msg = cmd.ExecuteScalar().ToString();

        return msg;
    }
    public string DeleteDepartment(int id)
    {
        string q = $"exec sp_DeleteDepartment '{id}'";

        SqlCommand cmd = new SqlCommand(q, conn);

        string msg = cmd.ExecuteScalar().ToString();

        return msg;
    }
    public Department FetchDepartmentById(int id)
    {
        string q = $"exec sp_FetchDeptById '{id}'";

        SqlCommand cmd = new SqlCommand(q, conn);

        SqlDataReader rdr = cmd.ExecuteReader();

        Department d = null;

        if (rdr.Read())
        {
            d = new Department()
            {
                DeptId = int.Parse(rdr["DepartmentId"].ToString()),
                DeptName = rdr["Name"].ToString(),
                DeptEmpSize = rdr["NoOfEmployee"] == DBNull.Value ? 0 : int.Parse(rdr["NoOfEmployee"].ToString()),
                DeptStatus = rdr["Status"].ToString(),
                DeptCreatedBy = rdr["CreatedBy"].ToString(),
                DeptModifiedBy = rdr["ModifiedBy"].ToString()
            };
        }

        return d;
    }
}