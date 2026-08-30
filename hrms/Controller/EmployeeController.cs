using System.Collections.Generic;

public class EmployeeController
{
    IEmployeeService service = new EmployeeService();


    public string AddEmployee(Employees e)
    {
        return service.AddEmployee(e);
    }
    public List<Employees> FetchAllEmployee()
    {
        return service.FetchAllEmp();
    }
    public Employees FetchEmpById(int id)
    {
        return service.FetchEmployeeById(id);
    }
    public string UpdateEmployee(Employees e)
    {
        return service.UpdateEmployee(e);
    }
    public string DeleteEmployee(int id)
    {
        return service.DeleteEmployee(id);
    }

    public List<Employees> FetchAllManager()
    {
        return service.FetchAllManager();
    }
}