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
    public partial class Earning : System.Web.UI.Page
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

                LoadEarningTypes();
                LoadDepartments();
                LoadDesignations();
            }
        }

        public void LoadEarningTypes()
        {
            string q = "select * from EarningType";

            SqlCommand cmd = new SqlCommand(q, conn);

            SqlDataReader rdr = cmd.ExecuteReader();

            ddlEarningType.Items.Clear();

            ddlEarningType.Items.Add(
                new ListItem("Select a Earning", "")
            );

            while (rdr.Read())
            {
                ddlEarningType.Items.Add(
                    new ListItem(
                        rdr["EarningName"].ToString(),
                        rdr["EarnTypeId"].ToString()
                    )
                );
            }

            rdr.Close();
        }

        public void LoadEditEarningTypes()
        {
            string q = "select * from EarningType";

            SqlCommand cmd = new SqlCommand(q, conn);

            SqlDataReader rdr = cmd.ExecuteReader();

            ddlEditEarningType.Items.Clear();

            while (rdr.Read())
            {
                ddlEditEarningType.Items.Add(
                    new ListItem(
                        rdr["EarningName"].ToString(),
                        rdr["EarnTypeId"].ToString()
                    ));
            }

            rdr.Close();
        }

        public void LoadEditDepartments()
        {
            string q = "select * from Departments";

            SqlCommand cmd = new SqlCommand(q, conn);

            SqlDataReader rdr = cmd.ExecuteReader();

            ddlEditDepartment.Items.Clear();

            while (rdr.Read())
            {
                ddlEditDepartment.Items.Add(
                    new ListItem(
                        rdr["Name"].ToString(),
                        rdr["DepartmentId"].ToString()
                    ));
            }

            rdr.Close();
        }

        public void LoadEditDesignations()
        {
            string q = "select * from Designations";

            SqlCommand cmd = new SqlCommand(q, conn);

            SqlDataReader rdr = cmd.ExecuteReader();

            ddlEditDesignation.Items.Clear();

            while (rdr.Read())
            {
                ddlEditDesignation.Items.Add(
                    new ListItem(
                        rdr["Name"].ToString(),
                        rdr["DesignationId"].ToString()
                    ));
            }

            rdr.Close();
        }

        public void LoadDepartments()
        {
            string q = "select * from Departments";

            SqlCommand cmd = new SqlCommand(q, conn);

            SqlDataReader rdr = cmd.ExecuteReader();

            ddlDepartment.Items.Clear();

            ddlDepartment.Items.Add(
                new ListItem("Select a Department", "")
            );

            while (rdr.Read())
            {
                ddlDepartment.Items.Add(
                    new ListItem(
                        rdr["Name"].ToString(),
                        rdr["DepartmentId"].ToString()
                    )
                );
            }

            rdr.Close();
        }

        public void LoadDesignations()
        {
            string q = "select * from Designations";

            SqlCommand cmd = new SqlCommand(q, conn);

            SqlDataReader rdr = cmd.ExecuteReader();

            ddlDesignation.Items.Clear();

            ddlDesignation.Items.Add(
                new ListItem("Select a Designation", "")
            );

            while (rdr.Read())
            {
                ddlDesignation.Items.Add(
                    new ListItem(
                        rdr["Name"].ToString(),
                        rdr["DesignationId"].ToString()
                    )
                );
            }

            rdr.Close();
        }

        protected void button_add_earning_Click(object sender, EventArgs e)
        {
            string q =
                "exec sp_payslip_insertearning " +
                "@earntypeid,@earnpercentage,@departmentid,@designationid";

            SqlCommand cmd =
                new SqlCommand(q, conn);

            cmd.Parameters.AddWithValue(
                "@earntypeid",
                ddlEarningType.SelectedValue);

            cmd.Parameters.AddWithValue(
                "@earnpercentage",
                txtEarnPercentage.Text);

            cmd.Parameters.AddWithValue(
                "@departmentid",
                ddlDepartment.SelectedValue);

            cmd.Parameters.AddWithValue(
                "@designationid",
                ddlDesignation.SelectedValue);

            cmd.ExecuteNonQuery();

            FetchRows();

            ScriptManager.RegisterStartupScript(
                this,
                GetType(),
                "msg",
                "alert('Earning Added Successfully');",
                true);
        }

        public void FetchRows()
        {
            string q =
                "exec sp_payslip_getearnings";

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

        protected void GridView1_RowCommand(object sender,
    GridViewCommandEventArgs e)
        {
            if (e.CommandName == "DeleteEarning")
            {
                string q =
                    "exec sp_payslip_deleteearning @earningsid";

                SqlCommand cmd =
                    new SqlCommand(q, conn);

                cmd.Parameters.AddWithValue(
                    "@earningsid",
                    e.CommandArgument);

                cmd.ExecuteNonQuery();

                FetchRows();
            }

            else if (e.CommandName == "EditEarning")
            {
                if (GridView1.Rows.Count > 0)
                {
                    GridView1.UseAccessibleHeader = true;
                    GridView1.HeaderRow.TableSection =
                        TableRowSection.TableHeader;
                }
                LoadEditEarningTypes();
                LoadEditDepartments();
                LoadEditDesignations();
                int id =
                    Convert.ToInt32(e.CommandArgument);

                string q =
                    "select * from Earning where EarningsId=@id";

                SqlCommand cmd =
                    new SqlCommand(q, conn);

                cmd.Parameters.AddWithValue(
                    "@id",
                    id);

                SqlDataReader rdr =
                    cmd.ExecuteReader();

                if (rdr.Read())
                {
                    hidden_earning_id.Value =
    rdr["EarningsId"].ToString();

                    ddlEditEarningType.SelectedValue =
    rdr["EarnTypeId"].ToString();

                    txtEditEarnPercentage.Text =
                        rdr["EarningsPercentage"].ToString();

                    ddlEditDepartment.SelectedValue =
                        rdr["DepartmentId"].ToString();

                    ddlEditDesignation.SelectedValue =
                        rdr["DesignationId"].ToString();
                }

                rdr.Close();

                ScriptManager.RegisterStartupScript(
                    this,
                    GetType(),
                    "openModal",
                    @"setTimeout(function(){
            var modal = new bootstrap.Modal(
                document.getElementById('edit_earning')
            );
            modal.show();
        },100);",
                    true);
            }
        }


        protected void btnUpdateEarning_Click(object sender, EventArgs e)
        {
            string q =
                "exec sp_payslip_updateearning @earningsid,@earntypeid,@earnpercentage,@departmentid,@designationid ";
                

            SqlCommand cmd =
                new SqlCommand(q, conn);

            cmd.Parameters.AddWithValue(
                "@earningsid",
                hidden_earning_id.Value);

            cmd.Parameters.AddWithValue(
                "@earntypeid",
                ddlEditEarningType.SelectedValue);

            cmd.Parameters.AddWithValue(
                "@earnpercentage",
                txtEditEarnPercentage.Text);

            cmd.Parameters.AddWithValue(
                "@departmentid",
                ddlEditDepartment.SelectedValue);

            cmd.Parameters.AddWithValue(
                "@designationid",
                ddlEditDesignation.SelectedValue);

            cmd.ExecuteNonQuery();

            FetchRows();

            ScriptManager.RegisterStartupScript(
                this,
                GetType(),
                "msg",
                "alert('Earning Updated Successfully');",
                true);
        }
    }
}