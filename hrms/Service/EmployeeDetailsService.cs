using System;
using System.Configuration;
using System.Data.SqlClient;
using System.Drawing;

public class EmployeeDetailsService : IEmployeeDetailsService
{
    SqlConnection conn;
    public EmployeeDetailsService()
    {
        string cs = ConfigurationManager.ConnectionStrings["dbconn"].ConnectionString;
        conn = new SqlConnection(cs);
        conn.Open();
    }
    public Employees FetchEmployeeProfile(int id)
    {
        string q = $"exec sp_FetchEmployeeProfile '{id}'";

        SqlCommand cmd = new SqlCommand(q, conn);

        SqlDataReader rdr = cmd.ExecuteReader();

        Employees e = null;

        if (rdr.Read())
        {
            e = new Employees()
            {
                EmployeeId = int.Parse(rdr["UserId"].ToString()),
                FirstName = rdr["FirstName"].ToString(),
                LastName = rdr["LastName"].ToString(),
                Email = rdr["Email"].ToString(),
                PhoneNumber = rdr["PhoneNumber"].ToString(),
                Address = rdr["Address"].ToString(),
                Gender = rdr["Gender"].ToString(),
                About = rdr["AboutEmployee"].ToString(),
                ProfileImage = rdr["ProfilePicture"].ToString(),
                Status = rdr["Status"].ToString(),
                RoleName = rdr["RoleName"].ToString(),
                DepartmentName = rdr["DepartmentName"] == DBNull.Value ? "Not Applicable" : rdr["DepartmentName"].ToString(),
                DesignationName = rdr["DesignationName"].ToString(),
                ReportingManager = rdr["ReportingManager"]==DBNull.Value ? "Not Applicable" : rdr["ReportingManager"].ToString(),
                DateOfJoining = DateTime.Parse(rdr["DateOfJoining"].ToString()),
                BirthDate = DateTime.Parse(rdr["DateOfBirth"].ToString())
            };
        }

        return e;
    }

    public string UpdateEmployeeProfile(Employees emp)
    {
        string query = $"exec sp_UpdateEmployeeProfile {emp.EmployeeId},'{emp.FirstName}','{emp.LastName}','{emp.BirthDate:yyyy-MM-dd}','{emp.Email}','{emp.PhoneNumber}','{emp.Address}','{emp.About}'";

        SqlCommand cmd = new SqlCommand(query, conn);

        
        string msg = cmd.ExecuteNonQuery().ToString();
        return msg;
        
    }
}