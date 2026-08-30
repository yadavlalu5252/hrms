public class EmployeeDetailsController
{
    IEmployeeDetailsService service = new EmployeeDetailsService();
    public Employees FetchEmployeeProfile(int id)
    {
        return service.FetchEmployeeProfile(id);
    }
    public string UpdateEmployeeProfile(Employees emp)
    {
        return service.UpdateEmployeeProfile(emp);
    }
}