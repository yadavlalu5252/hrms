using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Configuration;

namespace HRMS.Admin.Leave
{
    public partial class LeaveSetting : System.Web.UI.Page
    {
        SqlConnection conn;
        protected void Page_Load(object sender, EventArgs e)
        {
            conn = new SqlConnection(ConfigurationManager.ConnectionStrings["DefaultConnection"].ConnectionString);
            conn.Open();
            if (!IsPostBack)
            {
                FetchLeaveTypes();
            }
        }

        protected void checkbox_status_CheckedChanged(object sender, EventArgs e)
        {
            CheckBox chk = (CheckBox)sender;

            RepeaterItem item = (RepeaterItem)chk.NamingContainer;

            HiddenField hf = (HiddenField)item.FindControl("hidden_leave_type_id");

            string status = chk.Checked ? "Active" : "Inactive";

            string q = "exec sp_leave_settings_update @LeaveTypeId,@Status";

            SqlCommand cmd = new SqlCommand(q, conn);

            cmd.Parameters.AddWithValue("@LeaveTypeId", hf.Value);

            cmd.Parameters.AddWithValue("@Status", status);

            cmd.ExecuteNonQuery();

            FetchLeaveTypes();
        }

        public void FetchLeaveTypes()
        {
            string q = "exec sp_leave_settings_fetch";

            SqlCommand cmd = new SqlCommand(q, conn);

            SqlDataAdapter da = new SqlDataAdapter(cmd);

            DataTable dt = new DataTable();

            da.Fill(dt);

            repeater_leave_settings.DataSource = dt;
            repeater_leave_settings.DataBind();
        }
    }
}