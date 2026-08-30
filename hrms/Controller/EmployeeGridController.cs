using System.Collections.Generic;
using System.Web.Services.Description;

public class EmployeeGridController
{
    IEmployeeGridService service = new EmployeeGridService();
    public List<Employees> FetchEmployeeGrid()
    {
        return service.FetchEmployeeGrid();
    }
    public EmployeesStats FetchEmployeeStats()
    {
        return service.FetchEmployeeStats();
    }
}