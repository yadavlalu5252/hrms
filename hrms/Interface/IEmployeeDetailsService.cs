interface IEmployeeDetailsService
{
    Employees FetchEmployeeProfile(int id);
    string UpdateEmployeeProfile(Employees emp);
}
