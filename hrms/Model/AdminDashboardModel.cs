public class AdminDashboardModel
{
    public int TotalEmployee { get; set; }
    public int ActiveEmployee { get; set; }
    public int InactiveEmployee { get; set; }
    public int NewJoiners { get; set; }

    public int TotalAttendance { get; set; }

    public int CompletedProjects { get; set; }

    public int TotalProjects { get; set; }
    public int TotalTasks { get; set; }
    public decimal TotalEarning { get; set; }

    public decimal PresentPercentage { get; set; }
    public decimal LatePercentage { get; set; }
    public decimal PermissionPercentage { get; set; }
    public decimal AbsentPercentage { get; set; }
    public int TotalAbsenties { get; set; }
}