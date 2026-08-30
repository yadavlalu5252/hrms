using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace hrms.Employee
{
    public partial class Departments : System.Web.UI.Page
    {
        DepartmentController controller = new DepartmentController();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                FetchDept();
            }
        }

        public void FetchDept()
        {
            var depts = controller.FetchAllDepartment();

            GridView1.DataSource = depts;
            GridView1.DataBind();
            GridView1.HeaderRow.TableSection = TableRowSection.TableHeader;
        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            if (ViewState["DeptId"] != null)
            {
                EditDepartment();
            }
            else
            {
                AddDepartment();
            }
        }

        public void AddDepartment()
        {
            Department d = new Department();

            d.DeptName = TextBox1.Text;
            d.DeptStatus = DropDownList1.SelectedValue;

            string msg = controller.AddDepartment(d);

            FetchDept();

            TextBox1.Text = "";
            DropDownList1.SelectedValue = "Active";

            ViewState["DeptId"] = null;

            Button1.Text = "Add Department";
            ModalTitle.Text = "Add Department";

            ScriptManager.RegisterStartupScript(
                this,
                this.GetType(),
                "CloseModal",
                "var modal = bootstrap.Modal.getInstance(document.getElementById('add_department')); if (modal) modal.hide();",
                true
            );
        }

        public void EditDepartment()
        {
            Department d = new Department();

            d.DeptId = Convert.ToInt32(ViewState["DeptId"]);
            d.DeptName = TextBox1.Text;
            d.DeptStatus = DropDownList1.SelectedValue;

            string msg = controller.UpdateDepartment(d);

            ViewState["DeptId"] = null;

            FetchDept();

            TextBox1.Text = "";
            DropDownList1.SelectedValue = "Active";

            Button1.Text = "Add Department";

            ScriptManager.RegisterStartupScript(
                this,
                this.GetType(),
                "CloseModal",
                "var modal = bootstrap.Modal.getInstance(document.getElementById('add_department')); if (modal) modal.hide();",
                true
            );
        }

        protected void GridView1_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            int id = Convert.ToInt32(e.CommandArgument);

            if (e.CommandName == "EditDepartment")
            {
                Department d = controller.FetchDepartmentById(id);

                TextBox1.Text = d.DeptName;
                DropDownList1.SelectedValue = d.DeptStatus;

                ViewState["DeptId"] = id;

                Button1.Text = "Update Department";
                ModalTitle.Text = "Update Department";

                ScriptManager.RegisterStartupScript(
                 this,
                 this.GetType(),
                 "OpenEditModal",
                 "setTimeout(function () { var modal = new bootstrap.Modal(document.getElementById('add_department')); modal.show(); }, 100);",
                 true
             );
            }

            if (e.CommandName == "DeleteDepartment")
            {
                string msg = controller.DeleteDepartment(id);

                FetchDept();
            }
        }
    }
}