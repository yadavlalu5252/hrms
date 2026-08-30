using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data.SqlClient;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace HRMS.Admin.Leave.Employee
{
    public partial class Apply_Leave : System.Web.UI.Page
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
                LoadLeaveCards();
                LoadLeaves();
            }
        }

        public void LoadLeaveCards()
        {
            SqlCommand cmd =
                new SqlCommand(
                    "exec sp_leave_employee_cards @UserId",
                    conn);

            cmd.Parameters.AddWithValue(
                "@UserId",
                Session["UserId"]);

            SqlDataAdapter da =
                new SqlDataAdapter(cmd);

            DataTable dt =
                new DataTable();

            da.Fill(dt);

            rptLeaveCards.DataSource = dt;
            rptLeaveCards.DataBind();
        }

        public void LoadLeaves()
        {
            SqlCommand cmd =
                new SqlCommand(
                    "exec sp_leave_employee_fetch @UserId",
                    conn);

            cmd.Parameters.AddWithValue(
                "@UserId",
                Session["UserId"]);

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