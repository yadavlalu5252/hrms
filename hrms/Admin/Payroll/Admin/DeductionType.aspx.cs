using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data.SqlClient;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace HRMS.Admin.Payroll.Admin
{
    public partial class DeductionType : System.Web.UI.Page
    {
        SqlConnection conn;

        protected void Page_Load(object sender, EventArgs e)
        {
            conn = new SqlConnection(
                ConfigurationManager.ConnectionStrings["DefaultConnection"].ConnectionString);

            conn.Open();

            if (!IsPostBack)
            {
                FetchRows();
            }
        }

        protected void button_add_earning_type_Click(object sender, EventArgs e)
        {
            string q = "exec sp_payslip_insertdeductiontype @deductionname";

            SqlCommand cmd = new SqlCommand(q, conn);

            cmd.Parameters.AddWithValue(
                "@deductionname",
                txtEarningType.Text.Trim());

            cmd.ExecuteNonQuery();

            ScriptManager.RegisterStartupScript(
                this,
                GetType(),
                "msg",
                "alert('Deduction Type Added Successfully');",
                true);

            txtEarningType.Text = "";

            FetchRows();
        }

        public void FetchRows()
        {
            string q = "exec sp_payslip_getdeductiontype";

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

        protected void GridView1_RowCommand(object sender,
    GridViewCommandEventArgs e)
        {
            if (e.CommandName == "DeleteEarningType")
            {
                string q =
                    "exec sp_payslip_deletedeductiontype @deductiontypeid";

                SqlCommand cmd =
                    new SqlCommand(q, conn);

                cmd.Parameters.AddWithValue(
                    "@deductiontypeid",
                    e.CommandArgument);

                cmd.ExecuteNonQuery();

                FetchRows();
            }

            else if (e.CommandName == "EditEarningType")
            {
                if (GridView1.Rows.Count > 0)
                {
                    GridView1.UseAccessibleHeader = true;
                    GridView1.HeaderRow.TableSection =
                        TableRowSection.TableHeader;
                }
                int id =
                    Convert.ToInt32(e.CommandArgument);

                string q =
                    "select * from DeductionType where DeductionTypeId=@id";

                SqlCommand cmd =
                    new SqlCommand(q, conn);

                cmd.Parameters.AddWithValue(
                    "@id",
                    id);

                SqlDataReader rdr =
                    cmd.ExecuteReader();

                if (rdr.Read())
                {
                    hidden_edit_earning_type_id.Value =
                        rdr["DeductionTypeId"].ToString();

                    txtEditEarningType.Text =
                        rdr["DeductionsName"].ToString();
                }

                rdr.Close();

                ScriptManager.RegisterStartupScript(
    this,
    GetType(),
    "openModal",
    @"setTimeout(function(){
        var modal = new bootstrap.Modal(
            document.getElementById('edit_earning_type')
        );
        modal.show();
    },100);",
    true);
            }
        }


        protected void btnUpdateEarningType_Click(object sender, EventArgs e)
        {
            string q =
                "exec sp_payslip_updatedeductiontype @deductiontypeid,@deductionname";

            SqlCommand cmd =
                new SqlCommand(q, conn);

            cmd.Parameters.AddWithValue(
                "@deductiontypeid",
                hidden_edit_earning_type_id.Value);

            cmd.Parameters.AddWithValue(
                "@deductionname",
                txtEditEarningType.Text);

            cmd.ExecuteNonQuery();

            FetchRows();


        }
    }
}