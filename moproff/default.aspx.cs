using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;

namespace moproff
{
    public partial class homepage : System.Web.UI.Page
    {
        string conStr = ConfigurationManager.ConnectionStrings["MoProfConnectionString"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadSubjects();
                LoadRecommendations();
            }
        }

        private void LoadSubjects()
        {
            using (SqlConnection con = new SqlConnection(conStr))
            {
                string query = @"SELECT 
                                    s.Subject_Id,
                                    s.Subject_Name,
                                    t.Full_Name,
                                    c.Category_Name,
                                    d.District_Name,
                                    g.Grade_Name,
                                    s.Fees,
                                    s.Schedule,
                                    s.Availability
                                FROM Subject s
                                INNER JOIN Tutor t ON s.Tutor_Id = t.Tutor_Id
                                INNER JOIN Category c ON s.Category_Id = c.Category_Id
                                INNER JOIN District d ON s.District_Id = d.District_Id
                                INNER JOIN Grade g ON s.Grade_Id = g.Grade_Id
                                WHERE t.Availability_Status = 'Available'
                                AND t.Approval_Status = 'Approved'
                                ORDER BY s.Subject_Id DESC";

                SqlDataAdapter da = new SqlDataAdapter(query, con);
                DataTable dt = new DataTable();
                da.Fill(dt);

                rptSubjects.DataSource = dt;
                rptSubjects.DataBind();

                if (dt.Rows.Count == 0)
                {
                    lblSubjectMessage.ForeColor = System.Drawing.Color.Red;
                    lblSubjectMessage.Text = "No subjects available yet.";
                }
                else
                {
                    lblSubjectMessage.ForeColor = System.Drawing.Color.Green;
                    lblSubjectMessage.Text = dt.Rows.Count + " subject(s) available.";
                }
            }
        }

        private void LoadRecommendations()
        {
            using (SqlConnection con = new SqlConnection(conStr))
            {
                string query = @"SELECT 
                                    r.Rating,
                                    r.Testimonial,
                                    r.Recommendation_Date,
                                    s.Full_Name AS StudentName,
                                    t.Full_Name AS TutorName
                                FROM Recommendation r
                                INNER JOIN Student s ON r.Student_Id = s.Student_Id
                                INNER JOIN Tutor t ON r.Tutor_Id = t.Tutor_Id
                                ORDER BY r.Recommendation_Date DESC";

                SqlDataAdapter da = new SqlDataAdapter(query, con);
                DataTable dt = new DataTable();
                da.Fill(dt);

                rptRecommendations.DataSource = dt;
                rptRecommendations.DataBind();

                if (dt.Rows.Count == 0)
                {
                    lblRecommendationMessage.ForeColor = System.Drawing.Color.Red;
                    lblRecommendationMessage.Text = "No recommendations available yet.";
                }
                else
                {
                    lblRecommendationMessage.ForeColor = System.Drawing.Color.Green;
                    lblRecommendationMessage.Text = dt.Rows.Count + " recommendation(s) available.";
                }
            }
        }

        protected void btnSearchSubject_Click(object sender, EventArgs e)
        {
            Page.Validate("SubjectSearch");

            if (!Page.IsValid)
            {
                return;
            }

            string keyword = txtSearchSubject.Text.Trim();

            using (SqlConnection con = new SqlConnection(conStr))
            {
                string query = @"SELECT 
                                    s.Subject_Id,
                                    s.Subject_Name,
                                    t.Full_Name,
                                    c.Category_Name,
                                    d.District_Name,
                                    g.Grade_Name,
                                    s.Fees,
                                    s.Schedule,
                                    s.Availability
                                FROM Subject s
                                INNER JOIN Tutor t ON s.Tutor_Id = t.Tutor_Id
                                INNER JOIN Category c ON s.Category_Id = c.Category_Id
                                INNER JOIN District d ON s.District_Id = d.District_Id
                                INNER JOIN Grade g ON s.Grade_Id = g.Grade_Id
                                WHERE t.Availability_Status = 'Available'
                                AND t.Approval_Status = 'Approved'
                                AND
                                (
                                    s.Subject_Name LIKE @Keyword
                                    OR c.Category_Name LIKE @Keyword
                                    OR d.District_Name LIKE @Keyword
                                    OR g.Grade_Name LIKE @Keyword
                                    OR t.Full_Name LIKE @Keyword
                                )
                                ORDER BY s.Subject_Id DESC";

                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@Keyword", "%" + keyword + "%");

                SqlDataAdapter da = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                da.Fill(dt);

                rptSubjects.DataSource = dt;
                rptSubjects.DataBind();

                if (dt.Rows.Count == 0)
                {
                    lblSubjectMessage.ForeColor = System.Drawing.Color.Red;
                    lblSubjectMessage.Text = "No subjects found for: " + keyword;
                }
                else
                {
                    lblSubjectMessage.ForeColor = System.Drawing.Color.Green;
                    lblSubjectMessage.Text = dt.Rows.Count + " subject(s) found for: " + keyword;
                }
            }
        }

        protected void btnShowAllSubjects_Click(object sender, EventArgs e)
        {
            txtSearchSubject.Text = "";
            LoadSubjects();
        }
    }
}