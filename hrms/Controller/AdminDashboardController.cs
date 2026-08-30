using System.Collections.Generic;

public class AdminDashboardController
{

    IAdminDashboardService service = new AdminDashboardService();

    public AdminDashboardModel GetAtdStat()
    {
        return service.GetAttendenceStat();
    }
    public AdminDashboardModel GetProjectCount()
    {
        return service.GetProjectStat();
    }

    public int TaskCount()
    {
        return service.GetTaskCount();
    }

    public decimal EarningCount()
    {
        return service.GetTotalEarning();
    }


    public AdminDashboardModel GetEmpStat()
    {
        return service.GetEmployeeStats();
    }

    // emp by dept chart
    public List<EmployeesByDept> GetEmployeeByDepartment()
    {
        return service.GetEmployeeByDepartment();
    }

    // emp status bar
    public EmployeeStatusBar GetEmpStatusBar()
    {
        return service.GetEmpStatusBar();
    }
    
    // attendence
    public AdminDashboardModel GetAttedenceOverview()
    {
        return service.GetAttendanceOverview();
    }

    public List<ClockInOut> GetClockInOut(string filter)
    {
        return service.GetClockInOut(filter);
    }

    public List<AdminDashboardProject> GetAdminDashboardProjects()
    {
        return service.GetAdminDashboardProjects();
    }
}