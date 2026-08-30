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
    public partial class PaySlip : System.Web.UI.Page
    {
        SqlConnection conn;
        protected void Page_Load(object sender, EventArgs e)
        {
            conn = new SqlConnection(
                ConfigurationManager.ConnectionStrings["DefaultConnection"].ConnectionString);

            conn.Open();

            if (!IsPostBack)
            {
                if (Request.QueryString["UserId"] != null)
                {
                    int userId =
                        Convert.ToInt32(
                            Request.QueryString["UserId"]);

                    string month =
                        Request.QueryString["Month"];

                    string year =
                        Request.QueryString["Year"];

                    lblMonth.Text =
                        month + " " + year;

                    lblMonth.Text =
                        month;

                    LoadPayslip(userId);
                }
            }

        }

        
        public void LoadEmployeeDetails(int userId)
        {
            string q =
                @"select
            u.FirstName + ' ' + u.LastName EmployeeName,
            u.Email,
            u.PhoneNumber,
            d.Name DepartmentName,
            dg.Name DesignationName
          from [User] u
          left join Departments d
            on u.DepartmentId = d.DepartmentId
          left join Designations dg
    on u.DesignationtId = dg.DesignationId
          where u.UserId=@UserId";

            SqlCommand cmd = new SqlCommand(q, conn);

            cmd.Parameters.AddWithValue(
                "@UserId",
                userId);

            SqlDataReader rdr = cmd.ExecuteReader();

            if (rdr.Read())
            {
                lblEmployeeName.Text =
                    rdr["EmployeeName"].ToString();

                lblEmployeeEmail.Text =
                    rdr["Email"].ToString();

                lblEmployeePhone.Text =
                    rdr["PhoneNumber"].ToString();

                lblDesignation.Text =
                    rdr["DesignationName"].ToString();
            }

            rdr.Close();
        }

        public decimal BasicSalary = 0;

        public void LoadSalaryDetails(int userId)
        {
            string q =
                @"select *
          from EmployeeSalaries
          where UserId=@UserId";

            SqlCommand cmd =
                new SqlCommand(q, conn);

            cmd.Parameters.AddWithValue(
                "@UserId",
                userId);

            SqlDataReader rdr =
                cmd.ExecuteReader();

            if (rdr.Read())
            {
                BasicSalary =
                    Convert.ToDecimal(
                        rdr["TotalSalary"]);
            }

            rdr.Close();
        }

        public decimal TotalEarnings = 0;

        public void LoadEarnings(int userId)
        {
            string q =
                "exec sp_payslip_payslip_earnings @UserId";

            SqlCommand cmd =
                new SqlCommand(q, conn);

            cmd.Parameters.AddWithValue(
                "@UserId",
                userId);

            SqlDataAdapter da =
                new SqlDataAdapter(cmd);

            DataTable dt =
                new DataTable();

            da.Fill(dt);

            if (!dt.Columns.Contains("Amount"))
            {
                dt.Columns.Add(
                    "Amount",
                    typeof(decimal));
            }

            foreach (DataRow row in dt.Rows)
            {
                decimal percentage =
                    Convert.ToDecimal(
                        row["EarningsPercentage"]);

                decimal amount =
                    (BasicSalary * percentage) / 100;

                row["Amount"] = amount;

                TotalEarnings += amount;
            }

            GridViewEarnings.DataSource = dt;
            GridViewEarnings.DataBind();

            lblTotalEarnings.Text =
                TotalEarnings.ToString("0.00");
        }

        public decimal TotalDeductions = 0;

        public void CalculateNetSalary()
        {
            decimal netSalary =
                BasicSalary +
                TotalEarnings -
                TotalDeductions;

            lblNetSalary.Text =
                netSalary.ToString("0.00");
        }

        

        public void LoadDeductions(int userId)
        {
            string q =
                "exec sp_payslip_payslip_deductions @UserId";

            SqlCommand cmd =
                new SqlCommand(q, conn);

            cmd.Parameters.AddWithValue(
                "@UserId",
                userId);

            SqlDataAdapter da =
                new SqlDataAdapter(cmd);

            DataTable dt =
                new DataTable();

            da.Fill(dt);

            if (!dt.Columns.Contains("Amount"))
            {
                dt.Columns.Add(
                    "Amount",
                    typeof(decimal));
            }

            foreach (DataRow row in dt.Rows)
            {
                decimal percentage =
                    Convert.ToDecimal(
                        row["DeductionPercentage"]);

                decimal amount =
                    (BasicSalary * percentage) / 100;

                row["Amount"] = amount;

                TotalDeductions += amount;
            }

            GridViewDeductions.DataSource = dt;
            GridViewDeductions.DataBind();

            lblTotalDeductions.Text =
                TotalDeductions.ToString("0.00");
        }


        public void LoadPayslip(int userId)
        {
            LoadEmployeeDetails(userId);

            LoadSalaryDetails(userId);

            LoadEarnings(userId);

            LoadDeductions(userId);

            CalculateNetSalary();
        }
    }
}