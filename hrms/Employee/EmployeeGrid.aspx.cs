using System;
using System.Collections.Generic;
using System.Web.UI;

namespace hrms.Employee
{
    public partial class EmployeeGrid : System.Web.UI.Page
    {
        EmployeeGridController controller = new EmployeeGridController();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                FetchEmployeeGrid();
                FetchEmployeeStats();
            }
        }

        public void FetchEmployeeGrid()
        {
            List<Employees> employees = controller.FetchEmployeeGrid();

            rptEmployees.DataSource = employees;
            rptEmployees.DataBind();
        }
        public void FetchEmployeeStats()
        {
            EmployeesStats stats = controller.FetchEmployeeStats();

            lblTotalEmployee.Text = stats.TotalEmployee.ToString();
            lblActiveEmployee.Text = stats.ActiveEmployee.ToString();
            lblInactiveEmployee.Text = stats.InactiveEmployee.ToString();
            lblNewJoiners.Text = stats.NewJoiners.ToString();
        }
    }
}