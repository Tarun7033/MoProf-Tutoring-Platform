using System;
using System.Configuration;
using System.Data.SqlClient;

namespace moproff
{
    public partial class ReserveSeat : System.Web.UI.Page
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
                if (Request.QueryString["id"] == null)
                {
                    lblMessage.ForeColor = System.Drawing.Color.Red;
                    lblMessage.Text = "No subject selected.";
                    btnReserve.Enabled = false;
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
                btnReserve.Enabled = false;
                return;
            }

            using (SqlConnection con = new SqlConnection(conStr))
            {
                string query = @"SELECT 
                                    s.Subject_Name,
                                    s.Fees,
                                    s.Schedule,
                                    s.Availability,
                                    t.Full_Name,
                                    c.Category_Name,
                                    d.District_Name,
                                    g.Grade_Name
                                FROM Subject s
                                INNER JOIN Tutor t ON s.Tutor_Id = t.Tutor_Id
                                INNER JOIN Category c ON s.Category_Id = c.Category_Id
                                INNER JOIN District d ON s.District_Id = d.District_Id
                                INNER JOIN Grade g ON s.Grade_Id = g.Grade_Id
                                WHERE s.Subject_Id = @SubjectId";

                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@SubjectId", subjectId);

                con.Open();

                SqlDataReader reader = cmd.ExecuteReader();

                if (reader.Read())
                {
                    lblSubjectName.Text = reader["Subject_Name"].ToString();
                    lblTutor.Text = reader["Full_Name"].ToString();
                    lblCategory.Text = reader["Category_Name"].ToString();
                    lblDistrict.Text = reader["District_Name"].ToString();
                    lblGrade.Text = reader["Grade_Name"].ToString();
                    lblSchedule.Text = reader["Schedule"].ToString();
                    lblFees.Text = reader["Fees"].ToString();
                    lblAvailability.Text = reader["Availability"].ToString();

                    if (reader["Availability"].ToString() == "Unavailable")
                    {
                        btnReserve.Enabled = false;
                        lblMessage.ForeColor = System.Drawing.Color.Red;
                        lblMessage.Text = "This subject is currently unavailable.";
                    }
                }
                else
                {
                    lblMessage.ForeColor = System.Drawing.Color.Red;
                    lblMessage.Text = "Subject not found.";
                    btnReserve.Enabled = false;
                }

                reader.Close();
                con.Close();
            }
        }

        protected void btnReserve_Click(object sender, EventArgs e)
        {
            int subjectId;

            if (!int.TryParse(Request.QueryString["id"], out subjectId))
            {
                lblMessage.ForeColor = System.Drawing.Color.Red;
                lblMessage.Text = "Invalid subject selected.";
                return;
            }

            int studentId = Convert.ToInt32(Session["UserId"]);

            if (ReservationAlreadyExists(studentId, subjectId))
            {
                lblMessage.ForeColor = System.Drawing.Color.Red;
                lblMessage.Text = "You have already reserved this subject.";
                return;
            }

            using (SqlConnection con = new SqlConnection(conStr))
            {
                string query = @"INSERT INTO Reservation
                                 (Student_Id, Subject_Id, Reservation_Status, Reservation_Date)
                                 VALUES
                                 (@StudentId, @SubjectId, @Status, GETDATE())";

                SqlCommand cmd = new SqlCommand(query, con);

                cmd.Parameters.AddWithValue("@StudentId", studentId);
                cmd.Parameters.AddWithValue("@SubjectId", subjectId);
                cmd.Parameters.AddWithValue("@Status", "Pending");

                con.Open();
                cmd.ExecuteNonQuery();
                con.Close();
            }

            lblMessage.ForeColor = System.Drawing.Color.Green;
            lblMessage.Text = "Seat reserved successfully. Your request is pending tutor approval.";

            btnReserve.Enabled = false;
        }

        private bool ReservationAlreadyExists(int studentId, int subjectId)
        {
            using (SqlConnection con = new SqlConnection(conStr))
            {
                string query = @"SELECT COUNT(*) 
                                 FROM Reservation
                                 WHERE Student_Id = @StudentId
                                 AND Subject_Id = @SubjectId";

                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@StudentId", studentId);
                cmd.Parameters.AddWithValue("@SubjectId", subjectId);

                con.Open();

                int count = Convert.ToInt32(cmd.ExecuteScalar());

                con.Close();

                return count > 0;
            }
        }
    }
}