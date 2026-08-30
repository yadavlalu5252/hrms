using System;

public class ClockInOut
{
    public int UserId { get; set; }

    public string EmployeeName { get; set; }

    public string DesignationName { get; set; }

    public string ProfilePicture { get; set; }

    public DateTime Date { get; set; }

    public DateTime? CheckIn { get; set; }

    public DateTime? CheckOut { get; set; }

    public decimal WorkingHours { get; set; }

    public decimal ProductionHours { get; set; }

    public string Late { get; set; }

    public string Status { get; set; }
}