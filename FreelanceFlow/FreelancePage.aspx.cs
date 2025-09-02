using System;
using System.Data.SqlClient;
using System.Web.UI;

namespace FreelanceFlow
{
    public partial class FreelancePage : Page
    {
        [Serializable]
        public class FreelancerData
        {
            public string ID, Name, Surname, Qualification, Contact, Email, Place, School, Reference, Description, Skills;
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack && Session["FreelancerData"] != null)
            {
                LoadProfile((FreelancerData)Session["FreelancerData"]);
            }
        }

        protected void btnRegister_Click(object sender, EventArgs e)
        {
            var data = new FreelancerData
            {
                ID = txtFreelancerID.Text.Trim(),
                Name = txtName.Text.Trim(),
                Surname = txtSurname.Text.Trim(),
                Qualification = txtQualification.Text.Trim(),
                Contact = txtContact.Text.Trim(),
                Email = txtEmail.Text.Trim(),
                Place = txtPlace.Text.Trim(),
                School = txtSchool.Text.Trim(),
                Reference = txtReference.Text.Trim(),
                Skills = txtSkills.Text.Trim(),
                Description = txtDescription.Text.Trim()
            };

            SaveOrUpdateFreelancer(data);
            Session["FreelancerData"] = data;
            LoadProfile(data);

            ClientScript.RegisterStartupScript(this.GetType(), "closeModal", "document.getElementById('registerModal').style.display='none';", true);
        }

        protected void btnLogin_Click(object sender, EventArgs e)
        {
            string loginId = txtLoginId.Text.Trim();
            if (string.IsNullOrEmpty(loginId)) return;

            string connStr = @"Data Source=(LocalDB)\MSSQLLocalDB;AttachDbFilename=|DataDirectory|FreeLanceDBMS.mdf;Integrated Security=True";
            using (SqlConnection conn = new SqlConnection(connStr))
            {
                conn.Open();
                string query = "SELECT * FROM FreeLanceTable WHERE FreelanceID=@ID";
                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    cmd.Parameters.AddWithValue("@ID", loginId);
                    using (SqlDataReader reader = cmd.ExecuteReader())
                    {
                        if (reader.Read())
                        {
                            var data = new FreelancerData
                            {
                                ID = reader["FreelanceID"].ToString(),
                                Name = reader["Name"].ToString(),
                                Surname = reader["Surname"].ToString(),
                                Qualification = reader["Qualification"].ToString(),
                                Contact = reader["Contact"].ToString(),
                                Email = reader["Email"].ToString(),
                                Place = reader["Place"].ToString(),
                                School = reader["School"].ToString(),
                                Reference = reader["Reference"].ToString(),
                                Skills = reader["Skill"].ToString(),
                                Description = reader["Description"].ToString()
                            };
                            Session["FreelancerData"] = data;
                            LoadProfile(data);
                        }
                    }
                }
            }

            ClientScript.RegisterStartupScript(this.GetType(), "closeModal", "document.getElementById('loginModal').style.display='none';", true);
        }

        protected void btnLogout_Click(object sender, EventArgs e)
        {
            Session["FreelancerData"] = null;
            Response.Redirect("FreelancePage.aspx");
        }

        protected void btnUpdate_Click(object sender, EventArgs e)
        {
            if (Session["FreelancerData"] == null) return;
            var oldData = (FreelancerData)Session["FreelancerData"];

            var data = new FreelancerData
            {
                ID = oldData.ID,
                Name = txtUpdateName.Text.Trim(),
                Surname = txtUpdateSurname.Text.Trim(),
                Qualification = txtUpdateQualification.Text.Trim(),
                Contact = txtUpdateContact.Text.Trim(),
                Email = txtUpdateEmail.Text.Trim(),
                Place = txtUpdatePlace.Text.Trim(),
                School = txtUpdateSchool.Text.Trim(),
                Reference = txtUpdateReference.Text.Trim(),
                Skills = txtUpdateSkills.Text.Trim(),
                Description = txtUpdateDescription.Text.Trim()
            };

            SaveOrUpdateFreelancer(data);
            Session["FreelancerData"] = data;
            LoadProfile(data);

            ClientScript.RegisterStartupScript(this.GetType(), "closeModal", "document.getElementById('updateModal').style.display='none';", true);
        }

        protected void btnDelete_Click(object sender, EventArgs e)
        {
            if (Session["FreelancerData"] == null) return;
            var data = (FreelancerData)Session["FreelancerData"];

            string connStr = @"Data Source=(LocalDB)\MSSQLLocalDB;AttachDbFilename=|DataDirectory|FreeLanceDBMS.mdf;Integrated Security=True";
            using (SqlConnection conn = new SqlConnection(connStr))
            {
                conn.Open();
                string query = "DELETE FROM FreeLanceTable WHERE FreelanceID=@ID";
                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    cmd.Parameters.AddWithValue("@ID", data.ID);
                    cmd.ExecuteNonQuery();
                }
            }

            Session["FreelancerData"] = null;
            Response.Redirect("FreelancePage.aspx");
        }

        private void SaveOrUpdateFreelancer(FreelancerData data)
        {
            string connStr = @"Data Source=(LocalDB)\MSSQLLocalDB;AttachDbFilename=|DataDirectory|FreeLanceDBMS.mdf;Integrated Security=True";
            using (SqlConnection conn = new SqlConnection(connStr))
            {
                conn.Open();
                string query = @"
                    IF EXISTS (SELECT 1 FROM FreeLanceTable WHERE FreelanceID=@ID)
                        UPDATE FreeLanceTable SET Name=@Name, Surname=@Surname, Qualification=@Qualification,
                            Contact=@Contact, Email=@Email, Place=@Place, School=@School, Reference=@Reference,
                            Skill=@Skills, Description=@Description WHERE FreelanceID=@ID
                    ELSE
                        INSERT INTO FreeLanceTable(FreelanceID, Name, Surname, Qualification, Contact, Email, Place, School, Reference, Skill, Description)
                        VALUES(@ID,@Name,@Surname,@Qualification,@Contact,@Email,@Place,@School,@Reference,@Skills,@Description)";
                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    cmd.Parameters.AddWithValue("@ID", data.ID);
                    cmd.Parameters.AddWithValue("@Name", data.Name);
                    cmd.Parameters.AddWithValue("@Surname", data.Surname);
                    cmd.Parameters.AddWithValue("@Qualification", data.Qualification);
                    cmd.Parameters.AddWithValue("@Contact", data.Contact);
                    cmd.Parameters.AddWithValue("@Email", data.Email);
                    cmd.Parameters.AddWithValue("@Place", data.Place);
                    cmd.Parameters.AddWithValue("@School", data.School);
                    cmd.Parameters.AddWithValue("@Reference", data.Reference);
                    cmd.Parameters.AddWithValue("@Skills", data.Skills);
                    cmd.Parameters.AddWithValue("@Description", data.Description);
                    cmd.ExecuteNonQuery();
                }
            }
        }

        private void LoadProfile(FreelancerData data)
        {
            profileSection.Visible = true;
            actionButtons.Visible = false;
            lblID.Text = data.ID;
            lblName.Text = data.Name;
            lblFullName.Text = data.Name;
            lblSurname.Text = data.Surname;
            lblQualification.Text = data.Qualification;
            lblContact.Text = data.Contact;
            lblEmail.Text = data.Email;
            lblPlace.Text = data.Place;
            lblSchool.Text = data.School;
            lblReference.Text = data.Reference;
            lblSkills.Text = string.IsNullOrEmpty(data.Skills) ? "<em>No skills listed</em>" : data.Skills;
            lblDescription.Text = data.Description.Replace("\n", "<br/>");

            // Prefill update modal
            txtUpdateName.Text = data.Name;
            txtUpdateSurname.Text = data.Surname;
            txtUpdateQualification.Text = data.Qualification;
            txtUpdateContact.Text = data.Contact;
            txtUpdateEmail.Text = data.Email;
            txtUpdatePlace.Text = data.Place;
            txtUpdateSchool.Text = data.School;
            txtUpdateReference.Text = data.Reference;
            txtUpdateSkills.Text = data.Skills;
            txtUpdateDescription.Text = data.Description;
        }
    }
}
