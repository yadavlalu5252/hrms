using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.Script.Serialization;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace hrms.Dashboard
{
    public partial class AdminDashboard : System.Web.UI.Page
    {
        AdminDashboardController controller = new AdminDashboardController();
        EmployeeController empController = new EmployeeController();
        List<ClockInOut> clockInOutList;
        protected void Page_Load(object sender, EventArgs e)
        {

            User u = Session["User"] as User;

            if (u == null)
            {
                Response.Redirect("~/Auth/SignIn.aspx");
                return;
            }

            if (u.RoleName != "Admin")
            {
                Response.Redirect("~/Auth/SignIn.aspx");
                return;
            }
            if (!IsPostBack)
            {
                GetAllEmployee();
                GetAttendenceStat();
                GetProjectStat();
                GetTaskCount();
                FetchTotalEarning();
                
                // fetch emp by dept chart
                FetchEmpByDept();

                // Get Emp Status bar
                GetEmpStatus();

                GetAttendanceOverview();

                LoadClockInOut("Today");
                GetAdminDashboardProjects();
            }

        }
        public void GetAttendenceStat()
        {
            AdminDashboardModel adm = controller.GetAtdStat();

            lblAttendanceOverview.Text = adm.TotalAttendance + "/" + adm.TotalEmployee;
        }

        public void GetProjectStat()
        {
            AdminDashboardModel adm = controller.GetProjectCount();
            lblProjectsCount.Text = adm.CompletedProjects + "/" + adm.TotalProjects;
        }
        public void GetAllEmployee()
        {
            List<Employees> list = empController.FetchAllEmployee();

            rptEmployees.DataSource = list;
            rptEmployees.DataBind();
        }

        public void GetTaskCount()
        {
            int count = controller.TaskCount();
            lblTasksCount.Text = count.ToString();
        }

        public void FetchTotalEarning()
        {
            decimal earning = controller.EarningCount();
            lblEarnings.Text = earning.ToString();
        }


        // emp by dept chart
        public void FetchEmpByDept()
        {
            var departmentList = controller.GetEmployeeByDepartment();

            JavaScriptSerializer js = new JavaScriptSerializer();

            string departmentData = js.Serialize(departmentList);

            ClientScript.RegisterStartupScript(
                this.GetType(),
                "departmentData",
                "var departmentData = " + departmentData + ";",
                true
                );
        }

        // emp status bar
        public void GetEmpStatus()
        {
            EmployeeStatusBar e = controller.GetEmpStatusBar();

            lblTotalEmployeeStatus.Text = e.TotalEmployee.ToString();

            lblProductionPercentage.Text = e.ProductionPercentage.ToString("0.##");
            lblWorkingPercentage.Text = e.WorkingPercentage.ToString("0.##");
            lblBreakPercentage.Text = e.BreakPercentage.ToString("0.##");
            lblOvertimePercentage.Text = e.OvertimePercentage.ToString("0.##");

            productionBar.Style["width"] = e.ProductionPercentage + "%";
            workingBar.Style["width"] = e.WorkingPercentage + "%";
            breakBar.Style["width"] = e.BreakPercentage + "%";
            overtimeBar.Style["width"] = e.OvertimePercentage + "%";
        }

        // attendece overview
        public void GetAttendanceOverview()
        {
            AdminDashboardModel adm = controller.GetAttedenceOverview();

            lblTotalAttendance.Text = adm.TotalAttendance.ToString();
            lblPresentPercentage.Text = adm.PresentPercentage.ToString("0.##") + "%";
            lblLatePercentage.Text = adm.LatePercentage.ToString("0.##") + "%";
            lblPermissionPercentage.Text = adm.PermissionPercentage.ToString("0.##") + "%";
            lblAbsentPercentage.Text = adm.AbsentPercentage.ToString("0.##") + "%";
            lblTotalAbsenties.Text = adm.TotalAbsenties.ToString();
        }
        protected void ClockFilter_Click(object sender, EventArgs e)
        {
            LinkButton btn = (LinkButton)sender;

            string filter = btn.CommandArgument;

            lblClockFilter.Text = filter;

            LoadClockInOut(filter);
        }
        public void LoadClockInOut(string filter)
        {
            var list = controller.GetClockInOut(filter);

            rptClockInOut.DataSource = list;
            rptClockInOut.DataBind();
        }

        public void GetAdminDashboardProjects()
        {
            List<AdminDashboardProject> list = controller.GetAdminDashboardProjects();

            rptProjects.DataSource = list;
            rptProjects.DataBind();
        }
    }
}