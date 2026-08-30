using System.Collections.Generic;

interface IEmployeeService
{
    List<Employees> FetchAllEmp();
    string AddEmployee(Employees e);
    string UpdateEmployee(Employees e);
    string DeleteEmployee(int id);
    Employees FetchEmployeeById(int id);

    List<Employees> FetchAllManager();
}
