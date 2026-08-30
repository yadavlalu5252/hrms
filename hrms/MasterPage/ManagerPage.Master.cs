using System;

namespace hrms.MasterPage
{
    public partial class ManagerPage : System.Web.UI.MasterPage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            ProjectLink.Visible = false;
            TaskLink.Visible = false;
            TaskBoardLink.Visible = false;

            LeavesLink.Visible = false;

            TicketsDetailsLink.Visible = false;
            TicketDetailsLink.Visible = false;
        }

        protected void ProjectsLink_Click(object sender, EventArgs e)
        {
            ProjectLink.Visible = !ProjectLink.Visible;
            TaskLink.Visible = !TaskLink.Visible;
            TaskBoardLink.Visible = !TaskBoardLink.Visible;
        }

        protected void LeaveLink_Click(object sender, EventArgs e)
        {
            LeavesLink.Visible = !LeavesLink.Visible;
        }

        protected void TicketsLink_Click(object sender, EventArgs e)
        {
            TicketsDetailsLink.Visible = !TicketsDetailsLink.Visible;
            TicketDetailsLink.Visible = !TicketDetailsLink.Visible;
        }
    }
}