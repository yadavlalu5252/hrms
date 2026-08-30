using System.Collections.Generic;

interface IEmployeeGridService
{
    List<Employees> FetchEmployeeGrid();
    EmployeesStats FetchEmployeeStats();
}
