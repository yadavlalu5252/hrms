using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.Common;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace HRMS.Admin.Payroll.Admin
{
    public partial class Add_Emp_Salary : System.Web.UI.Page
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
                LoadEmployees();
                

            }
        }
        public void CalculateEarnings()
        {
            decimal TotalSalary;

            if (!decimal.TryParse(
                txtSalary.Text,
                out TotalSalary))
            {
                lblTotalEarnings.Text = "0";
                return;
            }

            decimal TotalEarnings = 0;

            SqlCommand cmd =
                new SqlCommand(
                    "exec sp_payslip_employee_earnings @UserId",
                    conn);

            cmd.Parameters.AddWithValue(
                "@UserId",
                ddlEmployee.SelectedValue);

            SqlDataAdapter da =
                new SqlDataAdapter(cmd);

            DataTable dt =
                new DataTable();

            da.Fill(dt);

            foreach (DataRow row in dt.Rows)
            {
                decimal percentage =
                    Convert.ToDecimal(
                        row["EarningsPercentage"]);

                decimal amount =
                    (TotalSalary * percentage) / 100;

                TotalEarnings += amount;
            }

            lblTotalEarnings.Text =
                TotalEarnings.ToString("0.00");
        }



            public void CalculateDeductions()
        {
            decimal TotalSalary;

            if (!decimal.TryParse(
                txtSalary.Text,
                out TotalSalary))
            {
                lblTotalEarnings.Text = "0";
                return;
            }

            decimal Totaldeductions = 0;

            SqlCommand cmd =
                new SqlCommand(
                    "exec sp_payslip_employee_deductions @UserId",
                    conn);

            cmd.Parameters.AddWithValue(
                "@UserId",
                ddlEmployee.SelectedValue);

            SqlDataAdapter da =
                new SqlDataAdapter(cmd);

            DataTable dt =
                new DataTable();

            da.Fill(dt);

            foreach (DataRow row in dt.Rows)
            {
                decimal percentage =
                    Convert.ToDecimal(
                        row["DeductionPercentage"]);

                decimal amount =
                    (TotalSalary * percentage) / 100;

                Totaldeductions += amount;
            }

            lblTotalDeductions.Text =
                Totaldeductions.ToString("0.00");
        }





        protected void ddlEmployee_SelectedIndexChanged(
    object sender,
    EventArgs e)
        {
            LoadEarnings();
            LoadDeductions();

            if (!string.IsNullOrEmpty(
                txtSalary.Text))
            {
                CalculateEarnings();
                CalculateDeductions();
            }
        }

        protected void txtSalary_TextChanged(
    object sender,
    EventArgs e)
        {
            if (string.IsNullOrWhiteSpace(txtSalary.Text))
            {
                lblTotalEarnings.Text = "0.00";
                lblTotalDeductions.Text = "0.00";
                lblNetSalary.Text = "0.00";
                return;
            }

            CalculateEarnings();
            CalculateDeductions();

            decimal Salary =
                Convert.ToDecimal(txtSalary.Text);

            decimal TotalEarnings =
                Convert.ToDecimal(lblTotalEarnings.Text);

            decimal TotalDeductions =
                Convert.ToDecimal(lblTotalDeductions.Text);

            decimal NetSalary =
                Salary +
                TotalEarnings -
                TotalDeductions;

            lblNetSalary.Text =
                NetSalary.ToString("0.00");
        }


        public void LoadEarnings()
        {
            SqlCommand cmd =
                new SqlCommand(
                    "exec sp_payslip_employee_earnings @UserId",
                    conn);

            cmd.Parameters.AddWithValue(
                "@UserId",
                ddlEmployee.SelectedValue);

            SqlDataAdapter da =
                new SqlDataAdapter(cmd);

            DataTable dt =
                new DataTable();

            da.Fill(dt);

            GridViewEarnings.DataSource = dt;
            GridViewEarnings.DataBind();
        }



        public void LoadDeductions()
        {
            SqlCommand cmd =
                new SqlCommand(
                    "exec sp_payslip_employee_deductions @UserId",
                    conn);

            cmd.Parameters.AddWithValue(
                "@UserId",
                ddlEmployee.SelectedValue);

            SqlDataAdapter da =
                new SqlDataAdapter(cmd);

            DataTable dt =
                new DataTable();

            da.Fill(dt);

            GridViewDeductions.DataSource = dt;
            GridViewDeductions.DataBind();
        }

        protected void btnSaveSalary_Click(
    object sender,
    EventArgs e)
        {
            SqlCommand cmd =
                new SqlCommand(
                    "exec sp_payslip_insert_employee_salary " +
                    "@UserId,@TotalSalary,@NetSalary",
                    conn);

            cmd.Parameters.AddWithValue(
                "@UserId",
                ddlEmployee.SelectedValue);

            cmd.Parameters.AddWithValue(
                "@TotalSalary",
                txtSalary.Text);

            cmd.Parameters.AddWithValue(
                "@NetSalary",
                lblNetSalary.Text);

            int result =
                Convert.ToInt32(
                    cmd.ExecuteScalar());

            if (result == 0)
            {
                ScriptManager.RegisterStartupScript(
                    this,
                    GetType(),
                    "msg",
                    "alert('Employee Salary Already Exists');",
                    true);

                return;
            }

            ScriptManager.RegisterStartupScript(
                this,
                GetType(),
                "msg",
                "alert('Employee Salary Saved Successfully');",
                true);

            ddlEmployee.SelectedIndex = 0;
            txtSalary.Text = "";

            lblTotalEarnings.Text = "0.00";
            lblTotalDeductions.Text = "0.00";
            lblNetSalary.Text = "0.00";

            GridViewEarnings.DataSource = null;
            GridViewEarnings.DataBind();

            GridViewDeductions.DataSource = null;
            GridViewDeductions.DataBind();
        }

        public void LoadEmployees()
        {
            string q ="exec sp_payslip_loademployees";

            SqlCommand cmd =
                new SqlCommand(q, conn);

            SqlDataReader rdr =
                cmd.ExecuteReader();

            ddlEmployee.Items.Clear();

            ddlEmployee.Items.Add(
                new ListItem(
                    "Select Employee",
                    "")
            );

            while (rdr.Read())
            {
                ddlEmployee.Items.Add(
                    new ListItem(
                        rdr["EmployeeName"].ToString(),
                        rdr["UserId"].ToString()
                    )
                );
            }

            rdr.Close();
        }
    }
}