using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace HRMS.Admin.Leave.Manager_Temp
{
    public partial class Leave_Approval : System.Web.UI.Page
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
                FetchRows();
            }
        }
        public string GetManagerName()
        {
            return Session["UserFullName"]
                .ToString()
                .Split(' ')[0];
        }

        protected void GridView1_RowCommand(
    object sender,
    GridViewCommandEventArgs e)
        {
            if (e.CommandName == "ApproveLeave")
            {
                SqlCommand cmd =
                    new SqlCommand(
                        "exec sp_leave_approve @LeaveRequestId,@ManagerName",
                        conn);

                cmd.Parameters.AddWithValue(
                    "@LeaveRequestId",
                    Convert.ToInt32(e.CommandArgument));

                cmd.Parameters.AddWithValue(
                    "@ManagerName",
                    GetManagerName());

                cmd.ExecuteNonQuery();

                FetchRows();

                ScriptManager.RegisterStartupScript(
                    this,
                    GetType(),
                    "msg",
                    "alert('Leave Approved Successfully');",
                    true);
            }

            else if (e.CommandName == "RejectLeave")
            {
                SqlCommand cmd =
                    new SqlCommand(
                        "exec sp_leave_reject @LeaveRequestId,@ManagerName",
                        conn);

                cmd.Parameters.AddWithValue(
                    "@LeaveRequestId",
                    Convert.ToInt32(e.CommandArgument));

                cmd.Parameters.AddWithValue(
                    "@ManagerName",
                    GetManagerName());

                cmd.ExecuteNonQuery();

                FetchRows();

                ScriptManager.RegisterStartupScript(
                    this,
                    GetType(),
                    "msg",
                    "alert('Leave Rejected Successfully');",
                    true);
            }
        }
        public void FetchRows()
        {
            SqlCommand cmd =
                new SqlCommand(
                    "exec sp_leave_manager_fetch @ManagerEmail",
                    conn);

            cmd.Parameters.AddWithValue(
                "@ManagerEmail",
                Session["UserEmail"]);

            SqlDataAdapter da =
                new SqlDataAdapter(cmd);

            DataTable dt =
                new DataTable();

            da.Fill(dt);

            GridView1.DataSource = dt;
            GridView1.DataBind();

            if (GridView1.Rows.Count > 0)
            {
                GridView1.UseAccessibleHeader = true;
                GridView1.HeaderRow.TableSection =
                    TableRowSection.TableHeader;
            }
        }
    }
}