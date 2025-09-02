using System;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace FreelanceFlow
{
    public partial class Profile : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                // Simulate loading from database
                LoadProfileData();
            }
        }

        private void LoadProfileData()
        {
            // In real app: fetch from DB or session
            lblFullName.Text = "Leeh Hleh";
            lblWork.Text = "Behind the Desk";
            lblSchool.Text = "Ibisi High School Umzimkulu";
            lblLocation.Text = "Pietermaritzburg, KZN";
            lblHometown.Text = "Durban, KZN";
            lblFooterName.Text = "Leeh Hleh";

            // Optional: ProfileImage.ImageUrl = GetUserImage();
        }

        protected void EditButton_Click(object sender, EventArgs e)
        {
            // Redirect to edit page
            Response.Redirect("EditProfile.aspx");
        }

        protected void ApplyJob_Click(object sender, EventArgs e)
        {
            var button = (Button)sender;
            string jobId = button.CommandArgument;

            // Log or save application
            ClientScript.RegisterStartupScript(this.GetType(), "alert",
                $"alert('Applied to Job ID: {jobId}. Application submitted!');", true);
        }
    }
}