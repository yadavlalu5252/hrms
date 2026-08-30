using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace HRMS.Admin
{
    public partial class AdminDashborad : System.Web.UI.Page
    {
        SqlConnection conn;
        protected void Page_Load(object sender, EventArgs e)
        {
            string cs = ConfigurationManager.ConnectionStrings["DefaultConnection"].ConnectionString;
            conn = new SqlConnection(cs);
            conn.Open();
            if (!IsPostBack)
            {
                ddlEmployeeStatusFilter.SelectedValue = "2";
                Dashboard_EmployeeStatus();

                ddlAttendanceFilter.SelectedValue = "2";
                Dashboard_AttendanceOverview();


                BindClockDepartments();
                ddlClockFilter.SelectedValue = "1";
                ddlClockDepartment.SelectedValue = "0";
                Dashboard_ClockInOut();



                Dashboard_Projects();

                Dashboard_EmployeesByDepartment();

                LoadDashboardMetricCards();

            }
        }


        //EmployeeDetails Status 

        public void Dashboard_EmployeeStatus()
        {

            SqlCommand cmd = new SqlCommand("SP_Dashboard_EmployeeStatus", conn);
            cmd.CommandType = CommandType.StoredProcedure;

            cmd.Parameters.AddWithValue("@Filter", Convert.ToInt32(ddlEmployeeStatusFilter.SelectedValue));

            SqlDataAdapter da = new SqlDataAdapter(cmd);
            DataTable dt = new DataTable();
            da.Fill(dt);

            if (dt.Rows.Count > 0)
            {
                lblTotalEmployee.Text = dt.Rows[0]["TotalEmployee"].ToString();
            }
            else
            {
                lblTotalEmployee.Text = "0";
            }

            rptEmployeeStatus.DataSource = dt;
            rptEmployeeStatus.DataBind();

            rptEmployeeStatusProgress.DataSource = dt;
            rptEmployeeStatusProgress.DataBind();
        }

        protected void ddlEmployeeStatusFilter_SelectedIndexChanged(object sender, EventArgs e)
        {
            Dashboard_EmployeeStatus();
        }

        public string GetEmployeeStatusBgColor(string name)
        {
            if (name == "Production Hours")
                return "bg-warning";

            if (name == "Working Hours")
                return "bg-secondary";

            if (name == "Break Hours")
                return "bg-danger";

            if (name == "Overtime Hours")
                return "bg-pink";

            return "bg-primary";
        }

        public string GetEmployeeStatusTextColor(string name)
        {
            if (name == "Production Hours")
                return "text-warning";

            if (name == "Working Hours")
                return "text-secondary";

            if (name == "Break Hours")
                return "text-danger";

            if (name == "Overtime Hours")
                return "text-pink";

            return "text-primary";
        }

        public string GetEmployeeStatusBoxClass(int index)
        {
            string css = "";

            if (index == 0 || index == 2)
                css += "border-end ";

            if (index == 0 || index == 1)
                css += "border-bottom ";

            if (index == 1 || index == 3)
                css += "text-end ";

            return css;
        }

        public string GetProgressWidth(object value)
        {
            decimal percentage = 0;

            if (value != null && value != DBNull.Value)
                percentage = Convert.ToDecimal(value);

            return percentage.ToString("0.##", System.Globalization.CultureInfo.InvariantCulture);
        }






        //Attendance Overview -----------------------------------------------------------------------------
        //-------------------------------------------------------------------------------------------------
        //-------------------------------------------------------------------------------------------------

        public void Dashboard_AttendanceOverview()
        {
            SqlCommand cmd = new SqlCommand("SP_Dashboard_AttendanceOverview", conn);
            cmd.CommandType = CommandType.StoredProcedure;

            cmd.Parameters.AddWithValue("@FilterType", Convert.ToInt32(ddlAttendanceFilter.SelectedValue));

            SqlDataAdapter da = new SqlDataAdapter(cmd);
            DataTable dt = new DataTable();
            da.Fill(dt);

            if (dt.Rows.Count > 0)
                lblTotalAttendance.Text = dt.Rows[0]["TotalAttendance"].ToString();

            rptAttendanceOverview.DataSource = dt;
            rptAttendanceOverview.DataBind();

            hfPresentPercentage.Value = "0";
            hfHalfDayPercentage.Value = "0";
            hfAbsentPercentage.Value = "0";
            lblAbsentCount.Text = "0";

            foreach (DataRow row in dt.Rows)
            {
                string name = row["Name"].ToString();
                string percentage = Convert.ToDecimal(row["Percentage"]).ToString("0.##", System.Globalization.CultureInfo.InvariantCulture);

                if (name == "Present")
                    hfPresentPercentage.Value = percentage;

                if (name == "Half Day")
                    hfHalfDayPercentage.Value = percentage;

                if (name == "Absent")
                {
                    hfAbsentPercentage.Value = percentage;
                    lblAbsentCount.Text = row["TotalCount"].ToString();
                }
            }

            ScriptManager.RegisterStartupScript(
                updAttendanceOverview,
                updAttendanceOverview.GetType(),
                "attendanceChartScript",
                "loadAttendanceChart();",
                true
            );
        }

        protected void ddlAttendanceFilter_SelectedIndexChanged(object sender, EventArgs e)
        {
            Dashboard_AttendanceOverview();
        }

        public string GetAttendanceColor(string name)
        {
            if (name == "Present")
                return "text-success";

            if (name == "Half Day")
                return "text-secondary";

            if (name == "Absent")
                return "text-danger";

            return "text-primary";
        }







        //Clock in CLock Out -----------------------------------------------------------------------------
        //-------------------------------------------------------------------------------------------------
        //-------------------------------------------------------------------------------------------------


        public void BindClockDepartments()
        {
            SqlCommand cmd = new SqlCommand("SP_Departments_ReadAll", conn);
            cmd.CommandType = CommandType.StoredProcedure;

            SqlDataAdapter da = new SqlDataAdapter(cmd);
            DataTable dt = new DataTable();
            da.Fill(dt);

            ddlClockDepartment.DataSource = dt;
            ddlClockDepartment.DataTextField = "Name";
            ddlClockDepartment.DataValueField = "DepartmentId";
            ddlClockDepartment.DataBind();

            ddlClockDepartment.Items.Insert(0, new ListItem("All Departments", "0"));
        }

        public void Dashboard_ClockInOut()
        {
            int filterType = Convert.ToInt32(ddlClockFilter.SelectedValue);
            int departmentId = Convert.ToInt32(ddlClockDepartment.SelectedValue);

            SqlCommand cmd = new SqlCommand("SP_Dashboard_ClockInOut", conn);
            cmd.CommandType = CommandType.StoredProcedure;
            cmd.Parameters.AddWithValue("@FilterType", filterType);
            cmd.Parameters.AddWithValue("@DepartmentId", departmentId);

            SqlDataAdapter da = new SqlDataAdapter(cmd);
            DataTable dt = new DataTable();
            da.Fill(dt);

            rptClockInOut.DataSource = dt;
            rptClockInOut.DataBind();

            SqlCommand cmdLate = new SqlCommand("SP_Dashboard_LateEmployees", conn);
            cmdLate.CommandType = CommandType.StoredProcedure;
            cmdLate.Parameters.AddWithValue("@FilterType", filterType);
            cmdLate.Parameters.AddWithValue("@DepartmentId", departmentId);

            SqlDataAdapter daLate = new SqlDataAdapter(cmdLate);
            DataTable dtLate = new DataTable();
            daLate.Fill(dtLate);

            rptLateEmployees.DataSource = dtLate;
            rptLateEmployees.DataBind();
        }

        protected void ddlClockFilter_SelectedIndexChanged(object sender, EventArgs e)
        {
            Dashboard_ClockInOut();
        }

        public string FormatTime(object value)
        {
            if (value == null || value == DBNull.Value)
                return "--:--";

            return Convert.ToDateTime(value).ToString("hh:mm");
        }










        //Project List -----------------------------------------------------------------------------
        //-------------------------------------------------------------------------------------------------
        //-------------------------------------------------------------------------------------------------


        public void Dashboard_Projects()
        {
            SqlCommand cmd = new SqlCommand("SP_Dashboard_Projects", conn);
            cmd.CommandType = CommandType.StoredProcedure;

            SqlDataAdapter da = new SqlDataAdapter(cmd);
            DataTable dt = new DataTable();
            da.Fill(dt);

            rptDashboardProjects.DataSource = dt;
            rptDashboardProjects.DataBind();
        }

        public string GetPriorityBadge(string priority)
        {
            if (priority == "High")
                return "badge badge-danger-transparent";

            if (priority == "Medium")
                return "badge badge-warning-transparent";

            if (priority == "Low")
                return "badge badge-success-transparent";

            return "badge badge-secondary-transparent";
        }

        public string GetTeamImages(object value)
        {
            if (value == null || value == DBNull.Value)
                return "";

            string images = value.ToString();

            if (string.IsNullOrWhiteSpace(images))
                return "";

            string html = "";

            foreach (string img in images.Split(','))
            {
                if (!string.IsNullOrWhiteSpace(img))
                {
                    string path = img.Trim();

                    if (!path.StartsWith("/"))
                        path = "/" + path;

                    html += "<span class='avatar border-0'>";
                    html += "<img src='" + ResolveUrl("~" + path) + "' alt='Profile Picture' width='40' height='40' style='border-radius:50%;' />";
                    html += "</span>";
                }
            }

            return html;
        }




        public void Dashboard_EmployeesByDepartment()
        {
            SqlCommand cmd = new SqlCommand("SP_Dashboard_EmployeesByDepartment", conn);
            cmd.CommandType = CommandType.StoredProcedure;

            SqlDataAdapter da = new SqlDataAdapter(cmd);
            DataTable dt = new DataTable();
            da.Fill(dt);

            List<string> deptNames = new List<string>();
            List<string> deptCounts = new List<string>();

            foreach (DataRow row in dt.Rows)
            {
                deptNames.Add(row["DepartmentName"].ToString());
                deptCounts.Add(row["TotalEmployees"].ToString());
            }

            hfDeptNames.Value = string.Join(",", deptNames);
            hfDeptCounts.Value = string.Join(",", deptCounts);
        }


        public void LoadDashboardMetricCards()
        {
           
            SqlCommand cmd1 = new SqlCommand("SP_Dashboard_AttendanceOverview", conn);
            cmd1.CommandType = CommandType.StoredProcedure;
            cmd1.Parameters.AddWithValue("@FilterType", 1); // Pass active context day
            SqlDataReader rdr1 = cmd1.ExecuteReader();
            if (rdr1.Read())
            {
               
                lblAttendanceOverview.Text = rdr1["TotalCount"].ToString() + "/" + rdr1["TotalAttendance"].ToString();
            }
            rdr1.Close();

  
            SqlCommand cmd2 = new SqlCommand("SP_Dashboard_GetProjectsCount", conn);
            cmd2.CommandType = CommandType.StoredProcedure;
            SqlDataReader rdr2 = cmd2.ExecuteReader();
            if (rdr2.Read())
            {
                lblProjectsCount.Text = rdr2["ActiveProjects"].ToString() + "/" + rdr2["TotalProjects"].ToString();
            }
            rdr2.Close();

          
            SqlCommand cmd3 = new SqlCommand("SP_Dashboard_GetClientsCount", conn);
            cmd3.CommandType = CommandType.StoredProcedure;
            lblClientsCount.Text = cmd3.ExecuteScalar().ToString();

         
            SqlCommand cmd4 = new SqlCommand("SP_Dashboard_GetTasksCount", conn);
            cmd4.CommandType = CommandType.StoredProcedure;
            lblTasksCount.Text = cmd4.ExecuteScalar().ToString();

          
            SqlCommand cmd5 = new SqlCommand("SP_Dashboard_GetEarnings", conn);
            cmd5.CommandType = CommandType.StoredProcedure;
            double earnings = Convert.ToDouble(cmd5.ExecuteScalar());
            lblEarnings.Text = string.Format("{0:C0}", earnings); // Formats beautifully as $2,000,200

           
            SqlCommand cmd6 = new SqlCommand("SP_Dashboard_GetWeeklyProfit", conn);
            cmd6.CommandType = CommandType.StoredProcedure;
            double profit = Convert.ToDouble(cmd6.ExecuteScalar());
            lblWeeklyProfit.Text = string.Format("{0:C0}", profit); // Formats beautifully as $5,544

         
            SqlCommand cmd7 = new SqlCommand("SP_Dashboard_GetApplicantsCount", conn);
            cmd7.CommandType = CommandType.StoredProcedure;
            lblApplicantsCount.Text = cmd7.ExecuteScalar().ToString();

         
            SqlCommand cmd8 = new SqlCommand("SP_Dashboard_GetNewHiresCount", conn);
            cmd8.CommandType = CommandType.StoredProcedure;
            SqlDataReader rdr8 = cmd8.ExecuteReader();
            if (rdr8.Read())
            {
                lblNewHires.Text = rdr8["NewHiresCount"].ToString() + "/" + rdr8["TargetHiresCount"].ToString();
            }
            rdr8.Close();
        }

    }
}