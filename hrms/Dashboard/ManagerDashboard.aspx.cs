using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace hrms.Dashboard
{
    public partial class ManagerDashboard : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            User u = Session["User"] as User;

            if (u == null)
            {
                Response.Redirect("~/Auth/SignIn.aspx");
                return;
            }

            if (u.RoleName != "Manager")
            {
                Response.Redirect("~/Auth/SignIn.aspx");
                return;
            }
        }
    }
}