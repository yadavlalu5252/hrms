using System.Collections.Generic;

interface IRoleService
{
    List<Role> FetchAllRole();
    Role FetchRoleById(int id);
    string AddRole(Role r);
    string UpdateRole(Role r);
    string DeleteRole(int id);
}
