using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace HRMS.Admin.Leave.Employee
{
    public partial class ApplyLeave_Event : System.Web.UI.Page
    {
        SqlConnection conn;
        protected void Page_Load(object sender, EventArgs e)
        {
            
            conn = new SqlConnection(
                ConfigurationManager.ConnectionStrings["DefaultConnection"]
                .ConnectionString);

            conn.Open();

            if (!IsPostBack)
            {
                LoadLeaveTypes();
            }
        }

        protected void btnApply_Click(
    object sender,
    EventArgs e)
        {
            int userId =
                Convert.ToInt32(
                    Session["UserId"]);

            DateTime startDate =
                Convert.ToDateTime(
                    txtStartDate.Text);

            DateTime endDate =
                Convert.ToDateTime(
                    txtEndDate.Text);

            int numberOfDays =
                (endDate - startDate).Days + 1;

            SqlCommand cmd =
                new SqlCommand(
                    "exec sp_leave_apply " +
                    "@UserId," +
                    "@LeaveTypeId," +
                    "@StartDate," +
                    "@EndDate," +
                    "@NumberOfDays," +
                    "@Reason",
                    conn);

            cmd.Parameters.AddWithValue(
                "@UserId",
                userId);

            cmd.Parameters.AddWithValue(
                "@LeaveTypeId",
                ddlLeaveType.SelectedValue);

            cmd.Parameters.AddWithValue(
                "@StartDate",
                startDate);

            cmd.Parameters.AddWithValue(
                "@EndDate",
                endDate);

            cmd.Parameters.AddWithValue(
                "@NumberOfDays",
                numberOfDays);

            cmd.Parameters.AddWithValue(
                "@Reason",
                txtReason.Text);

            try
            {
                cmd.ExecuteNonQuery();

                ScriptManager.RegisterStartupScript(
                    this,
                    GetType(),
                    "msg",
                    "alert('Leave Applied Successfully');window.location='Apply_Leave.aspx';",
                    true);
            }
            catch (SqlException ex)
            {
                ScriptManager.RegisterStartupScript(
                    this,
                    GetType(),
                    "msg",
                    "alert('" + ex.Message.Replace("'", "") + "');",
                    true);
            }
        }


        public void LoadLeaveTypes()
        {
            SqlCommand cmd =
                new SqlCommand(
                    "exec sp_leave_load_leave_types @UserId",
                    conn);

            cmd.Parameters.AddWithValue(
                "@UserId",
                Session["UserId"]);

            SqlDataReader rdr =
                cmd.ExecuteReader();

            ddlLeaveType.Items.Clear();

            ddlLeaveType.Items.Add(
                new ListItem(
                    "-- Select Leave Type --",
                    ""));

            while (rdr.Read())
            {
                ddlLeaveType.Items.Add(
                    new ListItem(
                        rdr["LeaveType"].ToString(),
                        rdr["LeaveTypeId"].ToString()));
            }

            rdr.Close();
        }
    }
}