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
    public partial class Employee_Sal_List : System.Web.UI.Page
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

        public void FetchRows()
        {
            string q =
                "exec sp_payslip_employee_salary_fetch";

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

        protected void btnFilter_Click(object sender, EventArgs e)
        {
            string q =
                "exec sp_payslip_employee_salary_filter " +
                "@StartDate,@EndDate,@Sort";

            SqlCommand cmd =
                new SqlCommand(q, conn);

            cmd.Parameters.AddWithValue(
    "@StartDate",
    string.IsNullOrEmpty(txtStartDate.Text)
    ? (object)DBNull.Value
    : txtStartDate.Text);

            cmd.Parameters.AddWithValue(
                "@EndDate",
                string.IsNullOrEmpty(txtEndDate.Text)
                ? (object)DBNull.Value
                : txtEndDate.Text);

            cmd.Parameters.AddWithValue(
                "@Sort",
                ddlFilter.SelectedValue);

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

        protected void GridView1_RowCommand(object sender,
    GridViewCommandEventArgs e)
        {
            if (e.CommandName == "GeneratePDF")
            {
                int userId =
                    Convert.ToInt32(e.CommandArgument);

                string month =
                    DateTime.Now.ToString("MMMM");

                int year =
                    DateTime.Now.Year;

                string payslipPath =
                    "PaySlip.aspx?UserId=" +
                    userId +
                    "&Month=" +
                    month +
                    "&Year=" +
                    year;

                SqlCommand cmd =
                    new SqlCommand(
                        "exec sp_payslip_insert_transaction " +
                        "@UserId,@Month,@Year,@PayslipPath",
                        conn);

                cmd.Parameters.AddWithValue(
                    "@UserId",
                    userId);

                cmd.Parameters.AddWithValue(
                    "@Month",
                    month);

                cmd.Parameters.AddWithValue(
                    "@Year",
                    year);

                cmd.Parameters.AddWithValue(
                    "@PayslipPath",
                    payslipPath);

                cmd.ExecuteNonQuery();

                Response.Redirect(payslipPath);
            }
            else if (e.CommandName == "DeleteSalary")
            {
                string q =
                    "exec sp_payslip_delete_salary @salaryid";

                SqlCommand cmd =
                    new SqlCommand(q, conn);

                cmd.Parameters.AddWithValue(
                    "@salaryid",
                    e.CommandArgument);

                cmd.ExecuteNonQuery();

                FetchRows();

                ScriptManager.RegisterStartupScript(
                    this,
                    GetType(),
                    "msg",
                    "alert('Employee Salary Deleted Successfully');",
                    true);
            }
        }
    }
}