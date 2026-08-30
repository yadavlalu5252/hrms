using System.Collections.Generic;

interface IAdminDashboardService
{
    AdminDashboardModel GetAttendenceStat();
    AdminDashboardModel GetProjectStat();
    int GetTaskCount();
    decimal GetTotalEarning();
    AdminDashboardModel GetEmployeeStats();

    // emp by dept chart
    List<EmployeesByDept> GetEmployeeByDepartment();

    // emp status bar
    EmployeeStatusBar GetEmpStatusBar();
    
    // attedence graph
    AdminDashboardModel GetAttendanceOverview();

    List<ClockInOut> GetClockInOut(string filter);
    List<AdminDashboardProject> GetAdminDashboardProjects();

}