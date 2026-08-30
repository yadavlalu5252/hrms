using System;
using System.Collections.Generic;
using System.Linq;
using System.Security.Cryptography;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

using Google.Apis.Auth;

namespace hrms.Auth
{
   
    public partial class SignIn : System.Web.UI.Page
    {
        AuthController controller = new AuthController();
        protected void Page_Load(object sender, EventArgs e)
        {
  
        }


        protected void GoogleLogin_Click(object sender, EventArgs e)
        {
            string token = GoogleToken.Value;

            var payload = GoogleJsonWebSignature.ValidateAsync(token).GetAwaiter().GetResult();

            string email = payload.Email;

            User u = controller.GoogleLogin(email);

            if (u != null)
            {
                Session["User"] = u;
                Session["UserId"] = u.UserId;
                Session["Email"] = u.Email;
                Session["RoleName"] = u.RoleName;

                if (u.RoleName == "Admin")
                {
                    Response.Redirect("~/Dashboard/AdminDashboard.aspx");
                }
                else if (u.RoleName == "Manager")
                {
                    Response.Redirect("~/Dashboard/ManagerDashboard.aspx");
                }
                else
                {
                    Response.Redirect("~/Dashboard/EmpDashboard.aspx");
                }
            }
            else
            {
                Response.Write("Login failed");
            }
        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            SignInMethod();   
        }

        public void SignInMethod()
        {
            string email = TextBox1.Text;
            string password = TextBox2.Text;

            User u = controller.SignIn(email, password);

            if (u != null)
            {
                Session["User"] = u;
                Session["UserId"] = u.UserId;
                Session["Email"] = u.Email;
                Session["RoleName"] = u.RoleName;

                if (u.RoleName == "Admin")
                {
                    Response.Redirect("~/Dashboard/AdminDashboard.aspx");
                    Context.ApplicationInstance.CompleteRequest();
                }
                else if (u.RoleName == "Manager")
                {
                    Response.Redirect("~/Dashboard/ManagerDashboard.aspx");
                }
                else
                {
                    Response.Redirect("~/Dashboard/EmpDashboard.aspx");
                }
            }
            else
            {
                Response.Write("<script>alert('Invalid Credentials');</script>");
            }
        }
    }
}