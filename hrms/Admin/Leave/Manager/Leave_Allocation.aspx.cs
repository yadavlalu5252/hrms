using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data.SqlClient;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace HRMS.Admin.Leave.Manager_Temp
{
    public partial class Leave_Allocation : System.Web.UI.Page
    {
        SqlConnection conn;
        protected void Page_Load(object sender, EventArgs e)
        {
            conn = new SqlConnection(ConfigurationManager.ConnectionStrings["DefaultConnection"].ConnectionString);
            conn.Open();
            if (!IsPostBack)
            {
                FetchRows();
            }
        }

        protected void GridView1_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "DeleteLeave")
            {
                string q = "exec sp_leave_delete_dept_leave @DepartmentLeavesId";

                SqlCommand cmd = new SqlCommand(q, conn);

                cmd.Parameters.AddWithValue(
                    "@DepartmentLeavesId",
                    e.CommandArgument.ToString()
                );

                cmd.ExecuteNonQuery();

                FetchRows();

            }
        }

        public void FetchRows()
        {
            string q = "exec sp_leave_dept_fetch";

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
    }
}