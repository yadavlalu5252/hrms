using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace HRMS.Admin.Leave
{
    public partial class WebForm1 : System.Web.UI.Page
    {
        SqlConnection conn;
        protected void Page_Load(object sender, EventArgs e)
        {
            conn = new SqlConnection(ConfigurationManager.ConnectionStrings["DefaultConnection"].ConnectionString);
            conn.Open();
            if(!IsPostBack)
            {
                FetchRows();
            }
            
        }
        public void FetchRows()
        {
            string q = "exec sp_leave_type_fetch";

            SqlCommand cmd = new SqlCommand(q, conn);

            SqlDataAdapter da = new SqlDataAdapter(cmd);

            DataTable dt = new DataTable();

            da.Fill(dt);

            GridView1.DataSource = dt;

            GridView1.DataBind();

            if (GridView1.Rows.Count > 0)
            {
                GridView1.HeaderRow.TableSection =
                    TableRowSection.TableHeader;
            }
        }

        protected void GridView1_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "DeleteLeaveType")
            {
                string q = "exec sp_leave_type_delete @LeaveTypeId";

                SqlCommand cmd = new SqlCommand(q, conn);

                cmd.Parameters.AddWithValue(
                    "@LeaveTypeId",
                    e.CommandArgument
                );

                cmd.ExecuteNonQuery();

                FetchRows();
            }
        }

        protected void button_add_leave_type_Click(object sender, EventArgs e)
        {
            string q = "exec sp_leave_addleavetype @LeaveType";

            SqlCommand cmd = new SqlCommand(q, conn);

            cmd.Parameters.AddWithValue("@LeaveType",
                textbox_leave_type.Text.Trim());

            cmd.ExecuteNonQuery();

            FetchRows();
        }



    }
}