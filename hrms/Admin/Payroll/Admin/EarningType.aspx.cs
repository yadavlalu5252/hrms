using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Drawing;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace HRMS.Admin.Payroll.Admin
{
    public partial class EarningType : System.Web.UI.Page
    {
        SqlConnection conn;
        protected void Page_Load(object sender, EventArgs e)
        {
            conn = new SqlConnection(
                ConfigurationManager.ConnectionStrings["DefaultConnection"].ConnectionString
            );

            conn.Open();

            if (!IsPostBack)
            {
                FetchRows();
            }
        }

        public void FetchRows()
        {
            string q = "exec sp_payslip_getearningtype";

            SqlCommand cmd = new SqlCommand(q, conn);

            SqlDataAdapter da = new SqlDataAdapter(cmd);

            DataTable dt = new DataTable();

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

        protected void btnSave_Click(object sender, EventArgs e)
        {
            string q = "exec sp_payslip_insertearningtype @earningname";

            SqlCommand cmd = new SqlCommand(q, conn);

            cmd.Parameters.AddWithValue(
                "@earningname",
                txtEarningName.Text.Trim()
            );

            cmd.ExecuteNonQuery();

            txtEarningName.Text = "";

            FetchRows();
        }
        protected void GridView1_RowCommand( object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "DeleteRow")
            {
                hdnDeleteId.Value =
                    e.CommandArgument.ToString();

                ScriptManager.RegisterStartupScript(
                    this,
                    this.GetType(),
                    "delete",
                    "$('#delete_modal').modal('show');",
                    true
                );
            }

            if (e.CommandName == "EditRow")
            {
                hdnEarningTypeId.Value =
                    e.CommandArgument.ToString();

                string q =
                    "select * from earningtype where earntypeid=@id";

                SqlCommand cmd =
                    new SqlCommand(q, conn);

                cmd.Parameters.AddWithValue(
                    "@id",
                    e.CommandArgument.ToString()
                );

                SqlDataReader dr =
                    cmd.ExecuteReader();

                if (dr.Read())
                {
                    txtEditEarningName.Text =
                        dr["EarningName"].ToString();
                }

                dr.Close();

                ScriptManager.RegisterStartupScript(
    this,
    GetType(),
    "edit",
    "var modal = new bootstrap.Modal(document.getElementById('edit_earning_type')); modal.show();",
    true
);
            }
        }

        protected void btnUpdate_Click( object sender,EventArgs e)
        {
            string q =
                "exec sp_payslip_updateearningtype @earntypeid,@earningname";

            SqlCommand cmd =
                new SqlCommand(q, conn);

            cmd.Parameters.AddWithValue(
                "@earntypeid",
                hdnEarningTypeId.Value
            );

            cmd.Parameters.AddWithValue(
                "@earningname",
                txtEditEarningName.Text.Trim()
            );

            cmd.ExecuteNonQuery();

            FetchRows();
        }
        protected void btnDeleteConfirm_Click(object sender, EventArgs e)
        {
            string q =
                "exec sp_payslip_deleteearningtype @earntypeid";

            SqlCommand cmd =
                new SqlCommand(q, conn);

            cmd.Parameters.AddWithValue(
                "@earntypeid",
                hdnDeleteId.Value
            );

            cmd.ExecuteNonQuery();

            FetchRows();
        }
    }
}