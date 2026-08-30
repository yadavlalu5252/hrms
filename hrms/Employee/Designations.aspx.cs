using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace hrms.Employee
{
    public partial class Designations : System.Web.UI.Page
    {
        DesignationController controller = new DesignationController();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                FetchDesignation();
                FetchDepartment();
            }
        }

        public void FetchDesignation()
        {
            var designations = controller.FetchAllDesignation();

            GridView1.DataSource = designations;
            GridView1.DataBind();
        }

        public void FetchDepartment()
        {
            DepartmentController deptController = new DepartmentController();

            var departments = deptController.FetchAllDepartment();

            DropDownList1.DataSource = departments;
            DropDownList1.DataTextField = "DeptName";
            DropDownList1.DataValueField = "DeptId";
            DropDownList1.DataBind();

            DropDownList1.Items.Insert(0, new ListItem("-- Select Department --", "0"));
        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            AddDesignation();
        }

        public void AddDesignation()
        {
            Designation d = new Designation();

            d.Name = TextBox1.Text;
            d.DepartmentId = int.Parse(DropDownList1.SelectedValue);
            d.Status = DropDownList2.SelectedValue;

            string msg = controller.AddDesignation(d);

            FetchDesignation();

            TextBox1.Text = "";
            DropDownList1.SelectedValue = "0";
            DropDownList2.SelectedValue = "Active";
        }

        protected void GridView1_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            int id = int.Parse(e.CommandArgument.ToString());

            if (e.CommandName == "EditDesignation")
            {
                Designation d = controller.FetchDesignationById(id);

                TextBox1.Text = d.Name;
                DropDownList1.SelectedValue = d.DepartmentId.ToString();
                DropDownList2.SelectedValue = d.Status;
            }

            if (e.CommandName == "DeleteDesignation")
            {
                string msg = controller.DeleteDesignation(id);

                FetchDesignation();
            }
        }
    }
}