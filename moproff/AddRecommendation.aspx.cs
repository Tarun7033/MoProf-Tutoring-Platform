using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI.WebControls;

namespace moproff
{
    public partial class AddRecommendation : System.Web.UI.Page
    {
        string conStr = ConfigurationManager.ConnectionStrings["MoProfConnectionString"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            Response.Cache.SetCacheability(System.Web.HttpCacheability.NoCache);
            Response.Cache.SetNoStore();
            Response.Cache.SetExpires(DateTime.Now.AddSeconds(-1));


            if (Session["UserId"] == null || Session["Role"] == null || Session["Role"].ToString() != "Student")
            {
                Response.Redirect("Login.aspx");
            }

            if (!IsPostBack)
            {
                LoadTutors();
            }
        }

        private void LoadTutors()
        {
            using (SqlConnection con = new SqlConnection(conStr))
            {
                string query = @"SELECT Tutor_Id, Full_Name 
                                 FROM Tutor
                                 WHERE Availability_Status = 'Available'
                                 AND Approval_Status = 'Approved'
                                 ORDER BY Full_Name";

                SqlDataAdapter da = new SqlDataAdapter(query, con);
                DataTable dt = new DataTable();
                da.Fill(dt);

                ddlTutor.DataSource = dt;
                ddlTutor.DataTextField = "Full_Name";
                ddlTutor.DataValueField = "Tutor_Id";
                ddlTutor.DataBind();

                ddlTutor.Items.Insert(0, new ListItem("-- Select Tutor --", "0"));
            }
        }

        protected void btnAddRecommendation_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid)
            {
                return;
            }

            int studentId = Convert.ToInt32(Session["UserId"]);
            int tutorId = Convert.ToInt32(ddlTutor.SelectedValue);
            int rating = Convert.ToInt32(ddlRating.SelectedValue);

            if (AlreadyRecommended(studentId, tutorId))
            {
                lblMessage.ForeColor = System.Drawing.Color.Red;
                lblMessage.Text = "You have already recommended this tutor.";
                return;
            }

            using (SqlConnection con = new SqlConnection(conStr))
            {
                string query = @"INSERT INTO Recommendation
                                 (Student_Id, Tutor_Id, Rating, Testimonial, Recommendation_Date)
                                 VALUES
                                 (@StudentId, @TutorId, @Rating, @Testimonial, GETDATE())";

                SqlCommand cmd = new SqlCommand(query, con);

                cmd.Parameters.AddWithValue("@StudentId", studentId);
                cmd.Parameters.AddWithValue("@TutorId", tutorId);
                cmd.Parameters.AddWithValue("@Rating", rating);
                cmd.Parameters.AddWithValue("@Testimonial", txtTestimonial.Text.Trim());

                con.Open();
                cmd.ExecuteNonQuery();
                con.Close();
            }

            lblMessage.ForeColor = System.Drawing.Color.Green;
            lblMessage.Text = "Recommendation submitted successfully.";

            ClearForm();
        }

        private bool AlreadyRecommended(int studentId, int tutorId)
        {
            using (SqlConnection con = new SqlConnection(conStr))
            {
                string query = @"SELECT COUNT(*)
                                 FROM Recommendation
                                 WHERE Student_Id = @StudentId
                                 AND Tutor_Id = @TutorId";

                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@StudentId", studentId);
                cmd.Parameters.AddWithValue("@TutorId", tutorId);

                con.Open();

                int count = Convert.ToInt32(cmd.ExecuteScalar());

                con.Close();

                return count > 0;
            }
        }

        private void ClearForm()
        {
            ddlTutor.SelectedIndex = 0;
            ddlRating.SelectedIndex = 0;
            txtTestimonial.Text = "";
        }
    }
}