using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace hrms.Employee
{
    public partial class Roles : System.Web.UI.Page
    {
        RoleController controller = new RoleController();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                FetchRole();
            }
        }

        public void FetchRole()
        {
            var roles = controller.FetchRole();

            GridView1.DataSource = roles;
            GridView1.DataBind();
        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            AddRole();
        }

        public void AddRole()
        {
            Role r = new Role();

            r.RoleName = TextBox1.Text;
            r.Status = DropDownList1.SelectedValue;

            string msg = controller.AddRole(r);

            FetchRole();

            TextBox1.Text = "";
            DropDownList1.SelectedValue = "Active";
        }

        protected void GridView1_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            int id = int.Parse(e.CommandArgument.ToString());

            if (e.CommandName == "EditRole")
            {
                Role r = controller.FetchRoleById(id);

                TextBox1.Text = r.RoleName;
                DropDownList1.SelectedValue = r.Status;
            }

            if (e.CommandName == "DeleteRole")
            {
                string msg = controller.DeleteRole(id);

                FetchRole();
            }
        }
    }
}