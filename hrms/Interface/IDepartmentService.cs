using System.Collections.Generic;

interface IDepartmentService
{
    string AddDepartment(Department d);
    List<Department> FetchAllDepartment();
    string UpdateDepartment(Department d);
    string DeleteDepartment(int id);
    Department FetchDepartmentById(int id);
}
