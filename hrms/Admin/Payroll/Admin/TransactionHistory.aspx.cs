using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace HRMS.Admin.Payroll.Admin
{
    public partial class TransactionHistory : System.Web.UI.Page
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
                LoadDepartments();
                LoadDesignations();
                
            }
        }

        protected void btnFilter_Click(object sender, EventArgs e)
        {
            if (GridView1.Rows.Count > 0)
            {
                GridView1.UseAccessibleHeader = true;
                GridView1.HeaderRow.TableSection =
                    TableRowSection.TableHeader;
            }
            string q =
                "exec sp_payslip_transaction_history_filter " +
                "@Month,@Year,@DepartmentId,@DesignationId";

            SqlCommand cmd =
                new SqlCommand(q, conn);

            cmd.Parameters.AddWithValue(
    "@Month",
    string.IsNullOrEmpty(ddlMonth.SelectedValue)
    ? (object)DBNull.Value
    : ddlMonth.SelectedValue);

            cmd.Parameters.AddWithValue(
                "@Year",
                string.IsNullOrEmpty(ddlYear.SelectedValue)
                ? (object)DBNull.Value
                : ddlYear.SelectedValue);

            cmd.Parameters.AddWithValue(
                "@DepartmentId",
                string.IsNullOrEmpty(ddlDepartment.SelectedValue)
                ? (object)DBNull.Value
                : ddlDepartment.SelectedValue);

            cmd.Parameters.AddWithValue(
                "@DesignationId",
                string.IsNullOrEmpty(ddlDesignation.SelectedValue)
                ? (object)DBNull.Value
                : ddlDesignation.SelectedValue);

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

        public void LoadDepartments()
        {
            string q =
                "select DepartmentId, Name from Departments order by Name";

            SqlCommand cmd =
                new SqlCommand(q, conn);

            SqlDataReader rdr =
                cmd.ExecuteReader();

            ddlDepartment.Items.Clear();

            ddlDepartment.Items.Add(
                new ListItem("Select Department", "")
            );

            while (rdr.Read())
            {
                ddlDepartment.Items.Add(
                    new ListItem(
                        rdr["Name"].ToString(),
                        rdr["DepartmentId"].ToString()
                    ));
            }

            rdr.Close();
        }

        public void LoadDesignations()
        {
            string q =
                "select DesignationId, Name from Designations order by Name";

            SqlCommand cmd =
                new SqlCommand(q, conn);

            SqlDataReader rdr =
                cmd.ExecuteReader();

            ddlDesignation.Items.Clear();

            ddlDesignation.Items.Add(
                new ListItem("Select Designation", "")
            );

            while (rdr.Read())
            {
                ddlDesignation.Items.Add(
                    new ListItem(
                        rdr["Name"].ToString(),
                        rdr["DesignationId"].ToString()
                    ));
            }

            rdr.Close();
        }

        protected void GridView1_RowCommand(
    object sender,
    GridViewCommandEventArgs e)
        {
            if (e.CommandName == "DeletePayslip")
            {
                string q =
                    "exec sp_payslip_transaction_history_delete @PayslipId";

                SqlCommand cmd =
                    new SqlCommand(q, conn);

                cmd.Parameters.AddWithValue(
                    "@PayslipId",
                    e.CommandArgument);

                cmd.ExecuteNonQuery();

                FetchRows();
            }

            else if (e.CommandName == "ViewPayslip")
            {
                Response.Redirect(
        e.CommandArgument.ToString());
            }

            else if (e.CommandName == "DownloadPayslip")
            {
                int payslipId =
                    Convert.ToInt32(e.CommandArgument);

                string q =
                    "select PayslipPath from Payslips where PayslipId=@PayslipId";

                SqlCommand cmd =
                    new SqlCommand(q, conn);

                cmd.Parameters.AddWithValue(
                    "@PayslipId",
                    payslipId);

                string path =
                    Convert.ToString(
                        cmd.ExecuteScalar());

                Response.ContentType =
                    "application/pdf";

                Response.AppendHeader(
                    "Content-Disposition",
                    "attachment; filename=Payslip.pdf");

                Response.TransmitFile(
                    Server.MapPath(path));

                Response.End();
            }
        }

        public void FetchRows()
        {
            string q =
                "exec sp_payslip_transaction_history_fetch";

            SqlCommand cmd =
                new SqlCommand(q, conn);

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