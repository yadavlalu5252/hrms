

using System;

public class Employees
{
    public int EmployeeId { get; set; }

    public string FirstName { get; set; }
    public string LastName { get; set; }

    public string Email { get; set; }
    public string Password { get; set; }

    public DateTime BirthDate { get; set; }

    public int RoleId { get; set; }
    public int DepartmentId { get; set; }
    public int ManagerId { get; set; }
    public int DesignationId { get; set; }

    public string PhoneNumber { get; set; }
    public string Address { get; set; }

    public string Gender { get; set; }
    public string Status { get; set; }

    public string About { get; set; }
    public string ProfileImage { get; set; }

    public string CreatedBy { get; set; }
    public string ModifiedBy { get; set; }

    public DateTime CreatedAt { get; set; }
    public DateTime ModifiedAt { get; set; }

    public string ReportingManager { get; set; }
    public string DepartmentName { get; set; }
    public string DesignationName { get; set; }
    public DateTime DateOfJoining { get; set; }
    public string RoleName { get; set; }


}