using System;
using System.Configuration;
using System.Data.SqlClient;

namespace moproff
{
    public partial class EditSubject : System.Web.UI.Page
    {
        string conStr = ConfigurationManager.ConnectionStrings["MoProfConnectionString"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            Response.Cache.SetCacheability(System.Web.HttpCacheability.NoCache);
            Response.Cache.SetNoStore();
            Response.Cache.SetExpires(DateTime.Now.AddSeconds(-1));

            if (Session["UserId"] == null || Session["Role"] == null || Session["Role"].ToString() != "Tutor")
            {
                Response.Redirect("Login.aspx");
            }

            if (!IsPostBack)
            {
                if (Request.QueryString["id"] == null)
                {
                    lblMessage.ForeColor = System.Drawing.Color.Red;
                    lblMessage.Text = "No subject selected.";
                    btnUpdateSubject.Enabled = false;
                    return;
                }

                LoadSubjectDetails();
            }
        }

        private void LoadSubjectDetails()
        {
            int subjectId;

            if (!int.TryParse(Request.QueryString["id"], out subjectId))
            {
                lblMessage.ForeColor = System.Drawing.Color.Red;
                lblMessage.Text = "Invalid subject selected.";
                btnUpdateSubject.Enabled = false;
                return;
            }

            int tutorId = Convert.ToInt32(Session["UserId"]);

            using (SqlConnection con = new SqlConnection(conStr))
            {
                string query = @"SELECT 
                                    Subject_Name,
                                    Fees,
                                    Schedule,
                                    Availability,
                                    Location,
                                    Teaching_Experience
                                FROM Subject
                                WHERE Subject_Id = @SubjectId
                                AND Tutor_Id = @TutorId";

                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@SubjectId", subjectId);
                cmd.Parameters.AddWithValue("@TutorId", tutorId);

                con.Open();

                SqlDataReader reader = cmd.ExecuteReader();

                if (reader.Read())
                {
                    txtSubjectName.Text = reader["Subject_Name"].ToString();
                    txtFees.Text = reader["Fees"].ToString();
                    txtSchedule.Text = reader["Schedule"].ToString();
                    ddlAvailability.SelectedValue = reader["Availability"].ToString();
                    txtLocation.Text = reader["Location"].ToString();
                    txtTeachingExperience.Text = reader["Teaching_Experience"].ToString();
                }
                else
                {
                    lblMessage.ForeColor = System.Drawing.Color.Red;
                    lblMessage.Text = "Subject not found or you are not allowed to edit this subject.";
                    btnUpdateSubject.Enabled = false;
                }

                reader.Close();
                con.Close();
            }
        }

        protected void btnUpdateSubject_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid)
            {
                return;
            }

            int subjectId;

            if (!int.TryParse(Request.QueryString["id"], out subjectId))
            {
                lblMessage.ForeColor = System.Drawing.Color.Red;
                lblMessage.Text = "Invalid subject selected.";
                return;
            }

            decimal fees;

            if (!decimal.TryParse(txtFees.Text.Trim(), out fees))
            {
                lblMessage.ForeColor = System.Drawing.Color.Red;
                lblMessage.Text = "Fees must be a valid number.";
                return;
            }

            int tutorId = Convert.ToInt32(Session["UserId"]);

            using (SqlConnection con = new SqlConnection(conStr))
            {
                string query = @"UPDATE Subject
                                 SET Subject_Name = @SubjectName,
                                     Fees = @Fees,
                                     Schedule = @Schedule,
                                     Availability = @Availability,
                                     Location = @Location,
                                     Teaching_Experience = @TeachingExperience
                                 WHERE Subject_Id = @SubjectId
                                 AND Tutor_Id = @TutorId";

                SqlCommand cmd = new SqlCommand(query, con);

                cmd.Parameters.AddWithValue("@SubjectName", txtSubjectName.Text.Trim());
                cmd.Parameters.AddWithValue("@Fees", fees);
                cmd.Parameters.AddWithValue("@Schedule", txtSchedule.Text.Trim());
                cmd.Parameters.AddWithValue("@Availability", ddlAvailability.SelectedValue);
                cmd.Parameters.AddWithValue("@Location", txtLocation.Text.Trim());
                cmd.Parameters.AddWithValue("@TeachingExperience", txtTeachingExperience.Text.Trim());
                cmd.Parameters.AddWithValue("@SubjectId", subjectId);
                cmd.Parameters.AddWithValue("@TutorId", tutorId);

                con.Open();

                int rowsAffected = cmd.ExecuteNonQuery();

                con.Close();

                if (rowsAffected > 0)
                {
                    lblMessage.ForeColor = System.Drawing.Color.Green;
                    lblMessage.Text = "Subject updated successfully.";
                }
                else
                {
                    lblMessage.ForeColor = System.Drawing.Color.Red;
                    lblMessage.Text = "Subject could not be updated. You are not allowed to edit this subject.";
                }
            }
        }
    }
}