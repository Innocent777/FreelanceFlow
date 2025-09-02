using System;
using System.Data.SqlClient;
using System.Web.UI;
using System.Xml.Linq;

namespace FreelanceFlow
{
    public partial class ClientPortal : Page
    {
        string connStr = @"Data Source=(LocalDB)\MSSQLLocalDB;AttachDbFilename=|DataDirectory|\FreeLanceDBMS.mdf;Integrated Security=True";

        protected void Page_Load(object sender, EventArgs e)
        {
            // Clear messages on first load
            if (!IsPostBack)
            {
                lblRegisterMessage.Text = "";
                lblLoginMessage.Text = "";
            }
        }

        protected void btnRegister_Click(object sender, EventArgs e)
        {
            if (Page.IsValid)
            {
                try
                {
                    using (SqlConnection conn = new SqlConnection(connStr))
                    {
                        conn.Open();

                        // Check if email already exists
                        string checkEmailQuery = "SELECT COUNT(*) FROM Client WHERE Email=@Email";
                        using (SqlCommand cmdCheck = new SqlCommand(checkEmailQuery, conn))
                        {
                            cmdCheck.Parameters.AddWithValue("@Email", txtEmail.Text.Trim());
                            int count = (int)cmdCheck.ExecuteScalar();
                            if (count > 0)
                            {
                                lblRegisterMessage.Text = "Email already registered.";
                                lblRegisterMessage.ForeColor = System.Drawing.Color.Red;
                                return;
                            }
                        }

                        // Insert new client
                        string insertQuery = @"INSERT INTO Client (FirstName, Surname, Email, Contact, Company, Password)
                                               VALUES (@FirstName, @Surname, @Email, @Contact, @Company, @Password)";

                        using (SqlCommand cmd = new SqlCommand(insertQuery, conn))
                        {
                            cmd.Parameters.AddWithValue("@FirstName", txtName.Text.Trim());
                            cmd.Parameters.AddWithValue("@Surname", txtSurname.Text.Trim());
                            cmd.Parameters.AddWithValue("@Email", txtEmail.Text.Trim());
                            cmd.Parameters.AddWithValue("@Contact", txtContact.Text.Trim());
                            cmd.Parameters.AddWithValue("@Company", txtCompany.Text.Trim());
                            cmd.Parameters.AddWithValue("@Password", txtPassword.Text.Trim());

                            int result = cmd.ExecuteNonQuery();
                            if (result > 0)
                            {
                                lblRegisterMessage.Text = $"Registration successful! Welcome {txtName.Text} {txtSurname.Text}.";
                                lblRegisterMessage.ForeColor = System.Drawing.Color.Green;
                                ClearRegisterFields();
                            }
                            else
                            {
                                lblRegisterMessage.Text = "Registration failed. Try again.";
                                lblRegisterMessage.ForeColor = System.Drawing.Color.Red;
                            }
                        }
                    }
                }
                catch (Exception ex)
                {
                    lblRegisterMessage.Text = "Error: " + ex.Message;
                    lblRegisterMessage.ForeColor = System.Drawing.Color.Red;
                }
            }
        }

        protected void btnLogin_Click(object sender, EventArgs e)
        {
            if (Page.IsValid)
            {
                try
                {
                    using (SqlConnection conn = new SqlConnection(connStr))
                    {
                        conn.Open();

                        string loginQuery = "SELECT FirstName, Surname, Password FROM Client WHERE Email=@Email";
                        using (SqlCommand cmd = new SqlCommand(loginQuery, conn))
                        {
                            cmd.Parameters.AddWithValue("@Email", txtLoginEmail.Text.Trim());
                            using (SqlDataReader reader = cmd.ExecuteReader())
                            {
                                if (reader.Read())
                                {
                                    string storedPassword = reader["Password"].ToString();
                                    if (txtLoginPassword.Text.Trim() == storedPassword)
                                    {
                                        lblLoginMessage.Text = $"Login successful! Welcome {reader["FirstName"]} {reader["Surname"]}.";
                                        lblLoginMessage.ForeColor = System.Drawing.Color.Green;
                                        // Optional: redirect to dashboard
                                        // Response.Redirect("ClientPage.aspx");
                                    }
                                    else
                                    {
                                        lblLoginMessage.Text = "Incorrect password.";
                                        lblLoginMessage.ForeColor = System.Drawing.Color.Red;
                                    }
                                }
                                else
                                {
                                    lblLoginMessage.Text = "Email not registered.";
                                    lblLoginMessage.ForeColor = System.Drawing.Color.Red;
                                }
                            }
                        }
                    }
                }
                catch (Exception ex)
                {
                    lblLoginMessage.Text = "Error: " + ex.Message;
                    lblLoginMessage.ForeColor = System.Drawing.Color.Red;
                }
            }
        }

        private void ClearRegisterFields()
        {
            txtName.Text = "";
            txtSurname.Text = "";
            txtEmail.Text = "";
            txtContact.Text = "";
            txtCompany.Text = "";
            txtPassword.Text = "";
        }
    }
}
