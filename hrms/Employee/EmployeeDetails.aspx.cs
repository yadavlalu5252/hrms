using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace hrms.Employee
{
    public partial class EmployeeDetails : System.Web.UI.Page
    {
        EmployeeDetailsController controller = new EmployeeDetailsController();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                if (Session["UserId"] != null)
                {
                    int id = int.Parse(Session["UserId"].ToString());

                    FetchEmployeeProfile(id);
                }
            }
        }

        private void FetchEmployeeProfile(int id)
        {
            Employees emp = controller.FetchEmployeeProfile(id);

            if (emp != null)
            {
                lblName.Text = emp.FirstName + " " + emp.LastName;
                lblDesignation.Text = emp.DesignationName;

                lblEmployeeId.Text = emp.EmployeeId.ToString();
                lblDepartment.Text = emp.DepartmentName;
                lblJoiningDate.Text = emp.DateOfJoining.ToString("dd-MM-yyyy");
                lblManager.Text = emp.ReportingManager;

                lblPhone.Text = emp.PhoneNumber;
                lblEmail.Text = emp.Email;
                lblGender.Text = emp.Gender;
                lblBirthDate.Text = emp.BirthDate.ToString("dd-MM-yyyy");
                lblAddress.Text = emp.Address;

                lblAboutEmployee.Text = emp.About;

                imgProfile.ImageUrl = emp.ProfileImage;
            }
        }

        protected void btnEditEmployee_Click(object sender, EventArgs e)
        {
            int id = int.Parse(Session["UserId"].ToString());

            Employees emp = controller.FetchEmployeeProfile(id);

            if (emp != null)
            {
                lblEmployeeId.Text = emp.EmployeeId.ToString();

                txtEditFirstName.Text = emp.FirstName;
                txtEditLastName.Text = emp.LastName;
                txtEditBirthDate.Text = emp.BirthDate.ToString("yyyy-MM-dd");
                txtEditEmail.Text = emp.Email;
                txtEditPhone.Text = emp.PhoneNumber;
                txtEditAddress.Text = emp.Address;
                txtEditAbout.Text = emp.About;
            }

            ClientScript.RegisterStartupScript(
                this.GetType(),
                "showEditModal",
                "showEditModal();",
                true
            );
        }


        protected void btnUpdateEmployee_Click(object sender, EventArgs e)
        {
            Employees emp = new Employees();

            emp.EmployeeId = int.Parse(lblEmployeeId.Text);

            emp.FirstName = txtEditFirstName.Text;
            emp.LastName = txtEditLastName.Text;
            emp.BirthDate = DateTime.Parse(txtEditBirthDate.Text);
            emp.Email = txtEditEmail.Text;
            emp.PhoneNumber = txtEditPhone.Text;
            emp.Address = txtEditAddress.Text;
            emp.About = txtEditAbout.Text;

            // check here what it returns
            string msg = controller.UpdateEmployeeProfile(emp);
            Response.Write($"<script>alert('{msg}')</script>");
            FetchEmployeeProfile(emp.EmployeeId);
        }
    }
}