using System.Configuration;
using System.Data.SqlClient;

public class AuthService : IAuthService
{
    SqlConnection conn;
    public AuthService()
    {
        string cs = ConfigurationManager.ConnectionStrings["dbconn"].ConnectionString;
        conn = new SqlConnection(cs);
        conn.Open();
    }

    public User SignIn(string email, string password)
    {
        string q = $"exec sp_AuthLogin '{email}','{password}'";
        SqlCommand cmd = new SqlCommand(q, conn);

        SqlDataReader rdr = cmd.ExecuteReader();

        User u = null;

        if (rdr.Read())
        {
            u = new User()
            {
                UserId= int.Parse(rdr["UserId"].ToString()),
                Email = rdr["Email"].ToString(),
                PasswordHash = rdr["PasswordHash"].ToString(),
                RoleId = int.Parse(rdr["RoleId"].ToString()),
                RoleName = rdr["RoleName"].ToString(),
                Status = rdr["Status"].ToString()
            };
        }
        return u;
    }
    public User GoogleLogin(string email)
    {
        string q = $"exec sp_GoogleLogin '{email}'";
        SqlCommand cmd = new SqlCommand(q, conn);

        SqlDataReader rdr = cmd.ExecuteReader();

        User u = null;

        if (rdr.Read())
        {
            u = new User()
            {
                UserId = int.Parse(rdr["UserId"].ToString()),
                Email = rdr["Email"].ToString(),
                PasswordHash = rdr["PasswordHash"].ToString(),
                RoleId = int.Parse(rdr["RoleId"].ToString()),
                RoleName = rdr["RoleName"].ToString(),
                Status = rdr["Status"].ToString()
            };
        }

        return u;
    }
}