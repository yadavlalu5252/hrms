using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace hrms.Employee
{
    public partial class EmployeeList : System.Web.UI.Page
    {
        EmployeeController controller = new EmployeeController();
        RoleController roleController = new RoleController();
        DepartmentController departmentController = new DepartmentController();
        DesignationController designationController = new DesignationController();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                FetchAllEmployee();
                FetchAllManager();
                FetchAllRole();
                FetchAllDepartment();
                FetchAllDesignation();
            }
        }
        public void FetchAllManager()
        {
            List<Employees> list = controller.FetchAllManager();

            ddlManager.DataSource = list;
            ddlManager.DataTextField = "FirstName";
            ddlManager.DataValueField = "EmployeeId";
            ddlManager.DataBind();

            ddlManager.Items.Insert(0, new ListItem("-- Select Manager --", "0"));
        }
        public void FetchAllRole()
        {
            List<Role> list = roleController.FetchRole();

            ddlRole.DataSource = list;
            ddlRole.DataTextField = "RoleName";
            ddlRole.DataValueField = "RoleId";
            ddlRole.DataBind();

            ddlRole.Items.Insert(0, new ListItem("-- Select Role --", "0"));
        }
        public void FetchAllDepartment()
        {
            List<Department> list = departmentController.FetchAllDepartment();

            ddlDepartment.DataSource = list;
            ddlDepartment.DataTextField = "DeptName";
            ddlDepartment.DataValueField = "DeptId";
            ddlDepartment.DataBind();

            ddlDepartment.Items.Insert(0, new ListItem("-- Select Department --", "0"));
        }
        public void FetchAllDesignation()
        {
            List<Designation> list = designationController.FetchAllDesignation();

            ddlDesignation.DataSource = list;
            ddlDesignation.DataTextField = "Name";
            ddlDesignation.DataValueField = "DesignationId";
            ddlDesignation.DataBind();

            ddlDesignation.Items.Insert(0, new ListItem("-- Select Designation --", "0"));
        }

        public void FetchAllEmployee()
        {
            List<Employees> list = controller.FetchAllEmployee();

            gvEmployee.DataSource = list;
            gvEmployee.DataBind();
        }

        protected void btnSave_Click(object sender, EventArgs e)
        {
            Employees emp = new Employees();

            emp.FirstName = txtFirstName.Text;
            emp.LastName = txtLastName.Text;
            emp.Email = txtEmail.Text;
            emp.PhoneNumber = txtPhone.Text;
            emp.Address = txtAddress.Text;
            emp.Gender = ddlGender.SelectedValue;
            emp.Status = ddlStatus.SelectedValue;
            emp.About = txtAbout.Text;

            emp.RoleId = int.Parse(ddlRole.SelectedValue);
            emp.DepartmentId = int.Parse(ddlDepartment.SelectedValue);
            emp.DesignationId = int.Parse(ddlDesignation.SelectedValue);
            emp.ManagerId = int.Parse(ddlManager.SelectedValue);

            emp.DateOfJoining = DateTime.Parse(txtJoiningDate.Text);
            emp.BirthDate = DateTime.Parse(txtBirthDate.Text);

            string msg;

            if (ViewState["EditId"] != null &&
                int.Parse(ViewState["EditId"].ToString()) > 0)
            {
                emp.EmployeeId = int.Parse(ViewState["EditId"].ToString());

                msg = controller.UpdateEmployee(emp);
            }
            else
            {
                msg = controller.AddEmployee(emp);
            }

            Response.Write("<script>alert('" + msg + "');</script>");

            ViewState["EditId"] = 0;

            btnSave.Text = "Save";

            FetchAllEmployee();
        }
       
        protected void btnAddEmployee_Click(object sender, EventArgs e)
        {
            ViewState["EditId"] = 0;

            btnSave.Text = "Save";

            txtFirstName.Text = "";
            txtLastName.Text = "";
            txtEmail.Text = "";
            txtPhone.Text = "";
            txtAddress.Text = "";
            txtAbout.Text = "";
            txtJoiningDate.Text = "";
            txtBirthDate.Text = "";

            ddlGender.SelectedIndex = 0;
            ddlStatus.SelectedIndex = 0;
            ddlRole.SelectedIndex = 0;
            ddlDepartment.SelectedIndex = 0;
            ddlDesignation.SelectedIndex = 0;
            ddlManager.SelectedIndex = 0;

            ScriptManager.RegisterStartupScript(
                this,
                GetType(),
                "showModal",
                "$('#addEmployeeModal').modal('show');",
                true
            );
        }
        protected void gvEmployee_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            int id = int.Parse(e.CommandArgument.ToString());

            if (e.CommandName == "EditEmployee")
            {
                Employees emp = controller.FetchEmpById(id);

                if (emp != null)
                {
                    ViewState["EditId"] = id;

                    txtFirstName.Text = emp.FirstName;
                    txtLastName.Text = emp.LastName;
                    txtEmail.Text = emp.Email;
                    txtPhone.Text = emp.PhoneNumber;
                    txtAddress.Text = emp.Address;
                    txtAbout.Text = emp.About;

                    ddlGender.SelectedValue = emp.Gender;
                    ddlStatus.SelectedValue = emp.Status;

                    ddlRole.SelectedValue = emp.RoleId.ToString();
                    ddlDepartment.SelectedValue = emp.DepartmentId.ToString();
                    ddlDesignation.SelectedValue = emp.DesignationId.ToString();
                    ddlManager.SelectedValue = emp.ManagerId.ToString();

                    txtJoiningDate.Text = emp.DateOfJoining.ToString("yyyy-MM-dd");
                    txtBirthDate.Text = emp.BirthDate.ToString("yyyy-MM-dd");

                    btnSave.Text = "Update";

                    ScriptManager.RegisterStartupScript(
                        this,
                        GetType(),
                        "showModal",
                        "$('#addEmployeeModal').modal('show');",
                        true
                    );
                }
            }

            if (e.CommandName == "DeleteEmployee")
            {
                string msg = controller.DeleteEmployee(id);

                Response.Write("<script>alert('" + msg + "');</script>");

                FetchAllEmployee();
            }
        }

    }
}