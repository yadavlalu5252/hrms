using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace HRMS.Admin.Leave
{
    public partial class Add_Leave : System.Web.UI.Page
    {
        SqlConnection conn;
        protected void Page_Load(object sender, EventArgs e)
        {
            conn = new SqlConnection(ConfigurationManager.ConnectionStrings["DefaultConnection"].ConnectionString);
            conn.Open();
            if(!IsPostBack)
            {
                loaddepartments();
                loadleavetype();
            }
            
        }

        public void loadleavetype()
        {
            string q = "exec sp_leaves_loadleavetype_mg";

            SqlCommand cmd = new SqlCommand(q, conn);

            SqlDataReader rdr = cmd.ExecuteReader();

            ddlLeaveType.Items.Clear();

            while (rdr.Read())
            {
                ddlLeaveType.Items.Add(
                    new ListItem(
                        rdr["LeaveType"].ToString(),
                        rdr["LeaveTypeId"].ToString()
                    )
                );
            }

            rdr.Close();
        }

        public void loaddepartments()
        {
            string q = "exec sp_leaves_loaddept_mg";

            SqlCommand cmd = new SqlCommand(q, conn);

            SqlDataReader rdr = cmd.ExecuteReader();

            ddlDepartment.Items.Clear();

            while (rdr.Read())
            {
                ddlDepartment.Items.Add(
                    new ListItem(
                        rdr["Name"].ToString(),
                        rdr["DepartmentId"].ToString()
                    )
                );
            }

            rdr.Close();
        }

        protected void btnAllocateLeave_Click(object sender, EventArgs e)
        {
            string q = "exec sp_leave_allocate_leave @DepartmentId,@LeaveTypeId,@Leaves";

            SqlCommand cmd = new SqlCommand(q, conn);

            cmd.Parameters.AddWithValue("@DepartmentId",
                ddlDepartment.SelectedValue);

            cmd.Parameters.AddWithValue("@LeaveTypeId",
                ddlLeaveType.SelectedValue);

            cmd.Parameters.AddWithValue("@Leaves",
                txtLeavesCount.Text);

            cmd.ExecuteNonQuery();

            ScriptManager.RegisterStartupScript(
                this,
                GetType(),
                "msg",
                "alert('Leaves Allocated Successfully');",
                true);
        }


    }
}