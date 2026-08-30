using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data.SqlClient;

public class AdminDashboardService: IAdminDashboardService
{

    SqlConnection conn;
    public AdminDashboardService()
    {
        string cs = ConfigurationManager.ConnectionStrings["dbconn"].ConnectionString;
        conn = new SqlConnection(cs);
        conn.Open();
    }

    public AdminDashboardModel GetAttendenceStat()
    {
        string q = "exec sp_FetchAttendanceOverview";

        SqlCommand cmd = new SqlCommand(q, conn);

        SqlDataReader rdr = cmd.ExecuteReader();

        AdminDashboardModel adm = new AdminDashboardModel();

        if (rdr.Read())
        {
            adm.TotalAttendance = int.Parse(rdr["TotalAttendance"].ToString());
            adm.TotalEmployee = int.Parse(rdr["TotalEmployee"].ToString());
        }

        return adm;
    }



    public AdminDashboardModel GetEmployeeStats()
    {
        string q = "exec sp_FetchEmployeeStats";
        SqlCommand cmd = new SqlCommand(q, conn);
        SqlDataReader rdr = cmd.ExecuteReader();
        AdminDashboardModel adm = new AdminDashboardModel();
        if (rdr.Read())
        {
            adm.TotalEmployee = int.Parse(rdr["TotalEmployee"].ToString());
            adm.ActiveEmployee = int.Parse(rdr["ActiveEmployee"].ToString());
            adm.InactiveEmployee = int.Parse(rdr["InactiveEmployee"].ToString());
            adm.NewJoiners = int.Parse(rdr["NewJoiners"].ToString());
        }
        return adm;
    }

    public AdminDashboardModel GetProjectStat()
    {
        string q = "exec sp_FetchProjectsCount";

        SqlCommand cmd = new SqlCommand(q, conn);

        SqlDataReader rdr = cmd.ExecuteReader();

        AdminDashboardModel adm = new AdminDashboardModel();

        if (rdr.Read())
        {
            adm.CompletedProjects = int.Parse(rdr["CompletedProjects"].ToString());
            adm.TotalProjects = int.Parse(rdr["TotalProjects"].ToString());
        }

        return adm;
    }

    public int GetTaskCount()
    {
        string q = "exec sp_TaskCount";

        SqlCommand cmd = new SqlCommand(q, conn);

        int count = int.Parse(cmd.ExecuteScalar().ToString());

        return count;
    }
    public decimal GetTotalEarning()
    {
        string q = "exec sp_FetchTotalEarning";
        SqlCommand cmd = new SqlCommand(q, conn);
        decimal earning = decimal.Parse(cmd.ExecuteScalar().ToString());
        return earning;
    }

    // emp by dept chart
    public List<EmployeesByDept> GetEmployeeByDepartment()
    {
        string q = "exec sp_EmployeesByDepartment";
        SqlCommand cmd = new SqlCommand(q, conn);

        SqlDataReader rdr = cmd.ExecuteReader();

        var list = new List<EmployeesByDept>();

        while (rdr.Read())
        {
            EmployeesByDept e = new EmployeesByDept()
            {
                DepartmentName = rdr["DepartmentName"].ToString(),
                EmployeeCount = int.Parse(rdr["EmployeeCount"].ToString())
            };

            list.Add(e);
        }

        return list;

    }

    // emp status bar
    public EmployeeStatusBar GetEmpStatusBar()
    {
        string q = "exec sp_EmployeeStatus";

        SqlCommand cmd = new SqlCommand(q, conn);

        SqlDataReader rdr = cmd.ExecuteReader();

        EmployeeStatusBar e = new EmployeeStatusBar();

        if (rdr.Read())
        {
            e.TotalEmployee = int.Parse(rdr["TotalEmployee"].ToString());

            e.ProductionHours = decimal.Parse(rdr["ProductionHours"].ToString());
            e.WorkingHours = decimal.Parse(rdr["WorkingHours"].ToString());
            e.BreakHours = decimal.Parse(rdr["BreakHours"].ToString());
            e.OvertimeHours = decimal.Parse(rdr["OvertimeHours"].ToString());

            e.ProductionPercentage = decimal.Parse(rdr["ProductionPercentage"].ToString());
            e.WorkingPercentage = decimal.Parse(rdr["WorkingPercentage"].ToString());
            e.BreakPercentage = decimal.Parse(rdr["BreakPercentage"].ToString());
            e.OvertimePercentage = decimal.Parse(rdr["OvertimePercentage"].ToString());
        }
    
        return e;
    }

    public AdminDashboardModel GetAttendanceOverview()
    {
        string q = "exec sp_AttendanceOverview";

        SqlCommand cmd = new SqlCommand(q, conn);


        SqlDataReader reader = cmd.ExecuteReader();

        AdminDashboardModel adm = new AdminDashboardModel();

        if (reader.Read())
        {
            adm.TotalAttendance = int.Parse(reader["TotalAttendance"].ToString());
            adm.PresentPercentage = decimal.Parse(reader["PresentPercentage"].ToString());
            adm.LatePercentage = decimal.Parse(reader["LatePercentage"].ToString());
            adm.PermissionPercentage = decimal.Parse(reader["PermissionPercentage"].ToString());
            adm.AbsentPercentage = decimal.Parse(reader["AbsentPercentage"].ToString());
            adm.TotalAbsenties = int.Parse(reader["TotalAbsenties"].ToString());
        }

        return adm;
    }
    public List<ClockInOut> GetClockInOut(string filter)
    {
        string q = $"exec sp_ClockInOut '{filter}'";

        SqlCommand cmd = new SqlCommand(q, conn);

        SqlDataReader rdr = cmd.ExecuteReader();

        var list = new List<ClockInOut>();

        while (rdr.Read())
        {
            ClockInOut c = new ClockInOut()
            {
                UserId = int.Parse(rdr["UserId"].ToString()),
                EmployeeName = rdr["EmployeeName"].ToString(),
                Date = DateTime.Parse(rdr["Date"].ToString()),
                CheckIn = rdr["CheckIn"] == DBNull.Value ? (DateTime?)null : DateTime.Parse(rdr["CheckIn"].ToString()),
                CheckOut = rdr["CheckOut"] == DBNull.Value ? (DateTime?)null : DateTime.Parse(rdr["CheckOut"].ToString()),
                WorkingHours = decimal.Parse(rdr["WorkingHours"].ToString()),
                ProductionHours = decimal.Parse(rdr["ProductionHours"].ToString()),
                Late = rdr["Late"].ToString(),
                Status = rdr["Status"].ToString(),
                ProfilePicture = rdr["ProfilePicture"].ToString()
            };

            list.Add(c);
        }


        return list;
    }
    public List<AdminDashboardProject> GetAdminDashboardProjects()
    {
        string q = "exec sp_AdminDashboardProjects";

        SqlCommand cmd = new SqlCommand(q, conn);

        SqlDataReader rdr = cmd.ExecuteReader();

        List<AdminDashboardProject> list = new List<AdminDashboardProject>();

        while (rdr.Read())
        {
            AdminDashboardProject p = new AdminDashboardProject();

            p.ProjectId = int.Parse(rdr["ProjectId"].ToString());
            p.ProjectName = rdr["ProjectName"].ToString();
            p.Deadline = Convert.ToDateTime(rdr["Deadline"]);
            p.Priority = rdr["Priority"].ToString();

            list.Add(p);
        }


        return list;
    }
}

