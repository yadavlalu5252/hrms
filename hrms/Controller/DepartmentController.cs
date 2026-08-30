using System.Collections.Generic;

public class DepartmentController
{
    IDepartmentService service = new DepartmentService();

    public string AddDepartment(Department d)
    {
        return service.AddDepartment(d);
    }

    public List<Department> FetchAllDepartment()
    {
        return service.FetchAllDepartment();
    }

    public string UpdateDepartment(Department d)
    {
        return service.UpdateDepartment(d);
    }

    public string DeleteDepartment(int id)
    {
        return service.DeleteDepartment(id);
    }
    public Department FetchDepartmentById(int id)
    {
        return service.FetchDepartmentById(id);
    }
}