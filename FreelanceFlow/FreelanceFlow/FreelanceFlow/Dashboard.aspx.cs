using System;
using System.Web.UI;

namespace FreelanceFlow
{
    public partial class Dashboard : Page
    {
        private string GetUserName() => Session["Username"]?.ToString() ?? "Guest";
        private string GetUserRole() => Session["Role"]?.ToString()?.ToLower() ?? "client";

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                string userName = GetUserName();
                string userRole = GetUserRole();

                lblUserName.Text = userName;
                lblUserRole.Text = $"Role: {userRole}";
                lblWelcomeName.Text = userName;
                lblWelcomeFreelancer.Text = userName;

                ConfigureRoleUI(userRole);
            }
        }

        private void ConfigureRoleUI(string role)
        {
            pnlClientMenu.Visible = false;
            pnlFreelancerMenu.Visible = false;
            pnlAdminMenu.Visible = false;
            pnlWelcomeClient.Visible = false;
            pnlWelcomeFreelancer.Visible = false;

            switch (role)
            {
                case "client":
                    pnlClientMenu.Visible = true;
                    pnlWelcomeClient.Visible = true;
                    break;

                case "freelancer":
                    pnlFreelancerMenu.Visible = true;
                    pnlWelcomeFreelancer.Visible = true;
                    break;

                case "admin":
                    pnlAdminMenu.Visible = true;
                    break;

                default:
                    pnlClientMenu.Visible = true;
                    pnlWelcomeClient.Visible = true;
                    break;
            }
        }

        // Client Buttons
        protected void btnClientDashboard_Click(object sender, EventArgs e)
        {
            Response.Redirect("ClientDashboard.aspx");
        }

        protected void btnClientProjects_Click(object sender, EventArgs e)
        {
            Response.Redirect("ClientProjects.aspx");
        }

        protected void btnClientProfile_Click(object sender, EventArgs e)
        {
            Response.Redirect("ClientProfile.aspx");
        }

        // Freelancer Buttons
        protected void btnFreelancerDashboard_Click(object sender, EventArgs e)
        {
            Response.Redirect("FreelancerDashboard.aspx");
        }

        protected void btnFreelancerJobs_Click(object sender, EventArgs e)
        {
            Response.Redirect("FreelancerJobs.aspx");
        }

        protected void btnFreelancerProfile_Click(object sender, EventArgs e)
        {
            Response.Redirect("FreelancerProfile.aspx");
        }

        // Admin Buttons
        protected void btnAdminDashboard_Click(object sender, EventArgs e)
        {
            Response.Redirect("AdminDashboard.aspx");
        }

        protected void btnManageUsers_Click(object sender, EventArgs e)
        {
            Response.Redirect("ManageUsers.aspx");
        }

        protected void lblLogout_Click(object sender, EventArgs e)
        {
            Session.Clear();
            Session.Abandon();
            Response.Redirect("Login.aspx");
        }
    }
}
