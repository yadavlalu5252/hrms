public class EmployeeGridProjectModel
{
    public int EmployeeId { get; set; }
    public string FirstName { get; set; }
    public string LastName { get; set; }
    public string DesignationName { get; set; }
    public string ProfilePicture { get; set; }

    public int Projects { get; set; }
    public int Done { get; set; }
    public int Progress { get; set; }
    public int Productivity { get; set; }
}