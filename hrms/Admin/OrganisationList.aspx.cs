using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace HRMS.Admin
{
    public partial class OrganisationList : System.Web.UI.Page
    {

        SqlConnection conn;

        protected void Page_Load(object sender, EventArgs e)
        {
            string cs = ConfigurationManager.ConnectionStrings["DefaultConnection"].ConnectionString;
            conn = new SqlConnection(cs);
            conn.Open();

            if (!IsPostBack)
            {
                LoadOrganizationGrid();
            }
        }

        public void LoadOrganizationGrid()
        {
            SqlCommand cmd = new SqlCommand("sp_GetOrganizationList", conn);
            cmd.CommandType = CommandType.StoredProcedure;

            SqlDataReader rdr = cmd.ExecuteReader();
            DataTable dt = new DataTable();
            dt.Load(rdr);
            rdr.Close();

            gvOrganizations.DataSource = dt;
            gvOrganizations.DataBind();

            if (gvOrganizations.Rows.Count > 0)
            {
                gvOrganizations.UseAccessibleHeader = true;
                gvOrganizations.HeaderRow.TableSection = TableRowSection.TableHeader;
            }
        }

        protected void gvOrganizations_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            string organizationId = e.CommandArgument.ToString();

            if (e.CommandName == "EditOrg")
            {
                Response.Redirect("EditOrganisation.aspx?id=" + organizationId);
            }
            else if (e.CommandName == "DeleteOrg")
            {
                
                string query = "DELETE FROM Organization WHERE OrganizationId = " + organizationId;
                SqlCommand cmd = new SqlCommand(query, conn);
                cmd.ExecuteNonQuery();

                LoadOrganizationGrid();

                ScriptManager.RegisterStartupScript(this, this.GetType(), "Alert", "alert('Organization deleted successfully!');", true);
            }
        }
    }
}