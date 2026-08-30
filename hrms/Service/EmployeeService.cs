using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data.SqlClient;

public class EmployeeService : IEmployeeService
{
    SqlConnection conn;

    public EmployeeService()
    {
        string cs = ConfigurationManager.ConnectionStrings["dbconn"].ConnectionString;
        conn = new SqlConnection(cs);
        conn.Open();
    }

    public string AddEmployee(Employees e)
    {
        string q = $"exec sp_AddEmployee '{e.FirstName}','{e.LastName}','{e.Email}','{e.Password}','{e.PhoneNumber}','{e.RoleId}','{e.DepartmentId}','{e.DesignationId}','{e.DateOfJoining.ToString("yyyy-MM-dd")}','{e.BirthDate.ToString("yyyy-MM-dd")}','{e.Gender}','{e.Address}','{e.About}','{e.ProfileImage}','{e.ReportingManager}','{e.Status}'";

        SqlCommand cmd = new SqlCommand(q, conn);

        string msg = cmd.ExecuteScalar().ToString();

        return msg;
    }

    public string DeleteEmployee(int id)
    {
        string q = $"exec sp_DeleteEmployee '{id}'";

        SqlCommand cmd = new SqlCommand(q, conn);

        string msg = cmd.ExecuteScalar().ToString();

        return msg;
    }

    public List<Employees> FetchAllEmp()
    {
        string q = "exec sp_FetchAllEmployee";

        SqlCommand cmd = new SqlCommand(q, conn);

        SqlDataReader rdr = cmd.ExecuteReader();

        var list = new List<Employees>();

        while (rdr.Read())
        {
            Employees e = new Employees()
            {
                EmployeeId = int.Parse(rdr["UserId"].ToString()),
                FirstName = rdr["FirstName"].ToString(),
                LastName = rdr["LastName"].ToString(),
                Email = rdr["Email"].ToString(),
                PhoneNumber = rdr["PhoneNumber"].ToString(),
                DepartmentName = rdr["DepartmentName"].ToString(),
                ReportingManager = rdr["ReportingManager"].ToString(),
                DateOfJoining = DateTime.Parse(rdr["DateOfJoining"].ToString()),
                Status = rdr["Status"].ToString(),
                CreatedBy = rdr["CreatedBy"].ToString(),
                ModifiedBy = rdr["ModifiedBy"].ToString()
            };

            list.Add(e);
        }

        return list;
    }

  

    public Employees FetchEmployeeById(int id)
    {
        string q = $"exec sp_FetchEmployeeById '{id}'";

        SqlCommand cmd = new SqlCommand(q, conn);

        SqlDataReader rdr = cmd.ExecuteReader();

        Employees e = new Employees();

        if (rdr.Read())
        {
            e = new Employees()
            {
                EmployeeId = int.Parse(rdr["UserId"].ToString()),
                FirstName = rdr["FirstName"].ToString(),
                LastName = rdr["LastName"].ToString(),
                Email = rdr["Email"].ToString(),
                PhoneNumber = rdr["PhoneNumber"].ToString(),
                RoleId = int.Parse(rdr["RoleId"].ToString()),
                RoleName = rdr["RoleName"].ToString(),
                DepartmentId = int.Parse(rdr["DepartmentId"].ToString()),
                DepartmentName = rdr["DepartmentName"].ToString(),
                DesignationId = int.Parse(rdr["DesignationtId"].ToString()),
                DesignationName = rdr["DesignationName"].ToString(),
                DateOfJoining = DateTime.Parse(rdr["DateOfJoining"].ToString()),
                BirthDate = DateTime.Parse(rdr["DateOfBirth"].ToString()),
                Gender = rdr["Gender"].ToString(),
                Address = rdr["Address"].ToString(),
                About = rdr["AboutEmployee"].ToString(),
                ProfileImage = rdr["ProfilePicture"].ToString(),
                ReportingManager = rdr["ReportingManager"].ToString(),
                Status = rdr["Status"].ToString(),
                CreatedAt = DateTime.Parse(rdr["CreatedAt"].ToString()),
                CreatedBy = rdr["CreatedBy"].ToString(),
                ModifiedBy = rdr["ModifiedBy"].ToString(),
                ModifiedAt = DateTime.Parse(rdr["ModifiedAt"].ToString())
            };
        }

        return e;
    }

    public string UpdateEmployee(Employees e)
    {
        string q = $"exec sp_UpdateEmployee '{e.EmployeeId}','{e.FirstName}','{e.LastName}','{e.Email}','{e.PhoneNumber}','{e.RoleId}','{e.DepartmentId}','{e.DesignationId}','{e.DateOfJoining}','{e.BirthDate}','{e.Gender}','{e.Address}','{e.About}','{e.ProfileImage}','{e.ReportingManager}','{e.Status}'";

        SqlCommand cmd = new SqlCommand(q, conn);

        string msg = cmd.ExecuteScalar().ToString();

        return msg;
    }
    public List<Employees> FetchAllManager()
    {
        string q = "exec sp_FetchAllManager";

        SqlCommand cmd = new SqlCommand(q, conn);

        SqlDataReader rdr = cmd.ExecuteReader();

        var list = new List<Employees>();

        while (rdr.Read())
        {
            Employees e = new Employees()
            {
                EmployeeId = int.Parse(rdr["UserId"].ToString()),
                FirstName = rdr["FirstName"].ToString(),
                LastName = rdr["LastName"].ToString()
            };

            list.Add(e);
        }

        return list;
    }
}