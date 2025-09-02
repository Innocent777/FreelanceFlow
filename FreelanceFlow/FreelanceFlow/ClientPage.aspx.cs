using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Linq;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace FreelanceFlow
{
    public partial class ClientPage : Page
    {
        public class Freelancer
        {
            public string FreelanceID { get; set; }   // ✅ using string matches DB (nvarchar)
            public string Name { get; set; }
            public string Surname { get; set; }
            public string Skill { get; set; }
            public double AverageRating { get; set; }
        }

        private string connStr = @"Data Source=(LocalDB)\MSSQLLocalDB;AttachDbFilename=|DataDirectory|FreeLanceDBMS.mdf;Integrated Security=True";

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                BindFreelancers();
                BindFeatured();
            }
        }

        protected void BtnSearch_Click(object sender, EventArgs e)
        {
            BindFreelancers(txtSearch.Text.Trim());
        }

        private void BindFreelancers(string search = "")
        {
            var freelancers = new List<Freelancer>();
            using (SqlConnection conn = new SqlConnection(connStr))
            {
                conn.Open();
                string query = "SELECT F.FreelanceID, F.Name, F.Surname, F.Skill, " +
                               "ISNULL(AVG(R.RatingValue),0) as AverageRating " +
                               "FROM FreeLanceTable F " +
                               "LEFT JOIN RatingsTable R ON F.FreelanceID=R.FreelanceID ";

                if (!string.IsNullOrEmpty(search))
                    query += "WHERE F.Skill LIKE @search OR F.Name LIKE @search ";

                query += "GROUP BY F.FreelanceID, F.Name, F.Surname, F.Skill";

                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    if (!string.IsNullOrEmpty(search))
                        cmd.Parameters.AddWithValue("@search", "%" + search + "%");

                    using (SqlDataReader reader = cmd.ExecuteReader())
                    {
                        while (reader.Read())
                        {
                            freelancers.Add(new Freelancer
                            {
                                FreelanceID = reader["FreelanceID"].ToString(),
                                Name = reader["Name"].ToString(),
                                Surname = reader["Surname"].ToString(),
                                Skill = reader["Skill"].ToString(),
                                AverageRating = Math.Round(Convert.ToDouble(reader["AverageRating"]), 1)
                            });
                        }
                    }
                }
            }

            rptFreelancers.DataSource = freelancers;
            rptFreelancers.DataBind();
        }

        private void BindFeatured()
        {
            var all = new List<Freelancer>();
            using (SqlConnection conn = new SqlConnection(connStr))
            {
                conn.Open();
                string query = "SELECT F.FreelanceID, F.Name, F.Surname, F.Skill, " +
                               "ISNULL(AVG(R.RatingValue),0) as AverageRating " +
                               "FROM FreeLanceTable F " +
                               "LEFT JOIN RatingsTable R ON F.FreelanceID=R.FreelanceID " +
                               "GROUP BY F.FreelanceID, F.Name, F.Surname, F.Skill";

                using (SqlCommand cmd = new SqlCommand(query, conn))
                using (SqlDataReader reader = cmd.ExecuteReader())
                {
                    while (reader.Read())
                    {
                        all.Add(new Freelancer
                        {
                            FreelanceID = reader["FreelanceID"].ToString(),
                            Name = reader["Name"].ToString(),
                            Surname = reader["Surname"].ToString(),
                            Skill = reader["Skill"].ToString(),
                            AverageRating = Math.Round(Convert.ToDouble(reader["AverageRating"]), 1)
                        });
                    }
                }
            }

            var featured = all.OrderBy(x => Guid.NewGuid()).Take(2).ToList();
            rptFeatured.DataSource = featured;
            rptFeatured.DataBind();
        }

        protected void RptFreelancers_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            if (e.CommandName == "Rate")
            {
                string freelanceId = e.CommandArgument.ToString();  // ✅ use string
                var hfRating = e.Item.FindControl("hfRating") as HiddenField;
                int ratingValue = Convert.ToInt32(hfRating.Value);

                if (ratingValue < 1 || ratingValue > 5) return;

                using (SqlConnection conn = new SqlConnection(connStr))
                {
                    conn.Open();
                    string insert = "INSERT INTO RatingsTable(FreelanceID, RatingValue, RatingDate) VALUES(@Fid,@Val,@Date)";
                    using (SqlCommand cmd = new SqlCommand(insert, conn))
                    {
                        cmd.Parameters.AddWithValue("@Fid", freelanceId);
                        cmd.Parameters.AddWithValue("@Val", ratingValue);
                        cmd.Parameters.AddWithValue("@Date", DateTime.Now);
                        cmd.ExecuteNonQuery();
                    }
                }

                BindFreelancers(txtSearch.Text.Trim());
                BindFeatured();
            }
        }
    }
}
