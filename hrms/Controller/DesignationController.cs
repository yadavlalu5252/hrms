using System.Collections.Generic;

public class DesignationController
{
    IDesignationService service = new DesignationService();

    public List<Designation> FetchAllDesignation()
    {
        return service.FetchAllDesignation();
    }
    public string AddDesignation(Designation d)
    {
        return service.AddDesignation(d);
    }
    public Designation FetchDesignationById(int id)
    {
        return service.FetchDesignationById(id);
    }
    public string UpdateDesignation(Designation d)
    {
        return service.UpdateDesignation(d);
    }
    public string DeleteDesignation(int id)
    {
        return service.DeleteDesignation(id);
    }

}