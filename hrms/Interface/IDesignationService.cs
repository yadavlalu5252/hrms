using System.Collections.Generic;

interface IDesignationService
{
    List<Designation> FetchAllDesignation();
    string AddDesignation(Designation d);
    Designation FetchDesignationById(int id);
    string UpdateDesignation(Designation d);
    string DeleteDesignation(int id);
}
