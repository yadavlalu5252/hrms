using System.Collections.Generic;

public class RoleController
{
    RoleService service = new RoleService();
    public string AddRole(Role r)
    {
        return service.AddRole(r);
    }
    public List<Role> FetchRole()
    {
        return service.FetchAllRole();
    }
    public Role FetchRoleById(int id)
    {
        return service.FetchRoleById(id);
    }
    public string UpdateRole(Role r)
    {
        return service.UpdateRole(r);
    }
    public string DeleteRole(int id)
    {
        return service.DeleteRole(id);
    }
}