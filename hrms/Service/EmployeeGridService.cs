using System.Collections.Generic;
using System.Configuration;
using System.Data.SqlClient;

public class EmployeeGridService : IEmployeeGridService
{
    SqlConnection conn;

    public EmployeeGridService()
    {
        string cs = ConfigurationManager.ConnectionStrings["dbconn"].ConnectionString;
        conn = new SqlConnection(cs);
        conn.Open();
    }

    public List<Employees> FetchEmployeeGrid()
    {
        List<Employees> employees = new List<Employees>();

        string query = "exec sp_FetchEmployeeGrid";

        SqlCommand cmd = new SqlCommand(query, conn);

        SqlDataReader reader = cmd.ExecuteReader();

        while (reader.Read())
        {
            Employees emp = new Employees();

            emp.EmployeeId = int.Parse(reader["UserId"].ToString());
            emp.FirstName = reader["FirstName"].ToString();
            emp.LastName = reader["LastName"].ToString();
            emp.DesignationName = reader["DesignationName"].ToString();
            emp.ProfileImage = reader["ProfilePicture"].ToString();

            employees.Add(emp);
        }

        reader.Close();

        return employees;
    }

    public EmployeesStats FetchEmployeeStats()
    {
        EmployeesStats stats = new EmployeesStats();

        string query = "exec sp_FetchEmployeeStats";

        SqlCommand cmd = new SqlCommand(query, conn);

        SqlDataReader reader = cmd.ExecuteReader();

        if (reader.Read())
        {
            stats.TotalEmployee = int.Parse(reader["TotalEmployee"].ToString());
            stats.ActiveEmployee = int.Parse(reader["ActiveEmployee"].ToString());
            stats.InactiveEmployee = int.Parse(reader["InactiveEmployee"].ToString());
            stats.NewJoiners = int.Parse(reader["NewJoiners"].ToString());
        }

        return stats;
    }
}