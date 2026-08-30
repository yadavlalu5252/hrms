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
    public partial class TimeSheet : System.Web.UI.Page
    {
        SqlConnection conn;
        protected void Page_Load(object sender, EventArgs e)
        {
            conn = new SqlConnection(ConfigurationManager.ConnectionStrings["DefaultConnection"].ConnectionString);
            conn.Open();
            if (!IsPostBack)
            {
                FetchRows();
                loadProjects();
            }
        }
            
        public void FetchRows()
        {
            string q = "exec sp_timesheet_admin_fetch";

            SqlCommand cmd = new SqlCommand(q, conn);

            SqlDataAdapter da = new SqlDataAdapter(cmd);
            DataTable dt = new DataTable();
            da.Fill(dt);



            GridView1.DataSource = dt;
            GridView1.DataBind();

            if (GridView1.Rows.Count > 0)
            {
                GridView1.HeaderRow.TableSection = TableRowSection.TableHeader;
            }
        }

        public void loadProjects()
        {
            string q = "exec sp_timesheet_load_projects";

            SqlCommand cmd = new SqlCommand(q, conn);

            SqlDataReader rdr = cmd.ExecuteReader();

            ddlProjects.Items.Clear();

            ddlProjects.Items.Add(
                new ListItem("All Projects","")
                );

            while (rdr.Read())
            {
                ddlProjects.Items.Add(
                    new ListItem(
                        rdr["ProjectName"].ToString(),
                        rdr["ProjectId"].ToString()
                    )
                );
            }

            rdr.Close();
        }

        protected void FilterChanged(object sender, EventArgs e)
        {
            string q = "exec sp_timesheet_admin_fetch @Status,@ProjectId";

            SqlCommand cmd = new SqlCommand(q, conn);

            cmd.Parameters.AddWithValue(
                "@Status",
                string.IsNullOrEmpty(ddlStatus.SelectedValue)
                ? (object)DBNull.Value
                : ddlStatus.SelectedValue);

            cmd.Parameters.AddWithValue(
                "@ProjectId",
                string.IsNullOrEmpty(ddlProjects.SelectedValue)
                ? (object)DBNull.Value
                : ddlProjects.SelectedValue);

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

        protected void btnApproveSelected_Click(object sender, EventArgs e)
        {
            foreach(GridViewRow row in GridView1.Rows)
            {
                CheckBox chk = (CheckBox)row.FindControl("checkbox_select");
                if(chk.Checked)
                {
                    HiddenField hf =
                        (HiddenField)row.FindControl("hidden_timesheet_id");

                    string q =
                        "exec sp_timesheet_update_status @TimesheetId,@Status";

                    SqlCommand cmd = new SqlCommand(q, conn);

                    cmd.Parameters.AddWithValue(
                        "@TimesheetId",
                        hf.Value);

                    cmd.Parameters.AddWithValue(
                        "@Status",
                        "Approved");
                    
                    cmd.ExecuteNonQuery();
                }

            }
            FetchRows();
            if (GridView1.Rows.Count > 0)
            {
                GridView1.UseAccessibleHeader = true;
                GridView1.HeaderRow.TableSection = TableRowSection.TableHeader;
            }
        }

        protected void btnRejectSelected_Click(object sender, EventArgs e)
        {
            foreach (GridViewRow row in GridView1.Rows)
            {
                CheckBox chk = (CheckBox)row.FindControl("checkbox_select");
                if (chk.Checked)
                {
                    HiddenField hf =
                        (HiddenField)row.FindControl("hidden_timesheet_id");

                    string q =
                        "exec sp_timesheet_update_status @TimesheetId,@Status";

                    SqlCommand cmd = new SqlCommand(q, conn);


                    cmd.Parameters.AddWithValue(
                        "@TimesheetId",
                        hf.Value);

                    cmd.Parameters.AddWithValue(
                        "@Status",
                        "Rejected");

                    cmd.ExecuteNonQuery();
                }

            }
            if (GridView1.Rows.Count > 0)
            {
                GridView1.UseAccessibleHeader = true;
                GridView1.HeaderRow.TableSection = TableRowSection.TableHeader;
            }
            
            FetchRows();
        }

        protected void TextBox1_TextChanged(object sender, EventArgs e)
        {
            string q = "exec sp_timesheet_search_project @ProjectName";

            SqlCommand cmd = new SqlCommand(q, conn);

            cmd.Parameters.AddWithValue(
                "@ProjectName",
                TextBox1.Text.Trim());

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