public class EmployeeStatusBar
{
    public int TotalEmployee { get; set; }

    public decimal ProductionHours { get; set; }
    public decimal WorkingHours { get; set; }
    public decimal BreakHours { get; set; }
    public decimal OvertimeHours { get; set; }

    public decimal ProductionPercentage { get; set; }
    public decimal WorkingPercentage { get; set; }
    public decimal BreakPercentage { get; set; }
    public decimal OvertimePercentage { get; set; }
}