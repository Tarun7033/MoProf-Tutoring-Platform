using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Text;
using System.Net;
using System.Net.Mail;
using System.Net.Configuration;
using System.Web.UI.WebControls;

namespace moproff
{
    public partial class ViewBookings : System.Web.UI.Page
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
                LoadBookings();
            }
        }

        private void LoadBookings()
        {
            int tutorId = Convert.ToInt32(Session["UserId"]);

            using (SqlConnection con = new SqlConnection(conStr))
            {
                string query = @"SELECT 
                                    r.Reservation_Id,
                                    r.Reservation_Status,
                                    r.Reservation_Date,
                                    s.Subject_Name,
                                    st.Full_Name AS StudentName,
                                    st.Email,
                                    st.Phone,
                                    d.District_Name,
                                    g.Grade_Name
                                FROM Reservation r
                                INNER JOIN Subject s ON r.Subject_Id = s.Subject_Id
                                INNER JOIN Student st ON r.Student_Id = st.Student_Id
                                INNER JOIN District d ON st.District_Id = d.District_Id
                                INNER JOIN Grade g ON st.Grade_Id = g.Grade_Id
                                WHERE s.Tutor_Id = @TutorId
                                ORDER BY r.Reservation_Date DESC";

                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@TutorId", tutorId);

                SqlDataAdapter da = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                da.Fill(dt);

                rptBookings.DataSource = dt;
                rptBookings.DataBind();

                if (dt.Rows.Count == 0)
                {
                    lblMessage.ForeColor = System.Drawing.Color.Red;
                    lblMessage.Text = "No booking requests found.";
                }
                else
                {
                    lblMessage.ForeColor = System.Drawing.Color.Green;
                    lblMessage.Text = dt.Rows.Count + " booking request(s) found.";
                }
            }
        }

        protected void rptBookings_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            int reservationId = Convert.ToInt32(e.CommandArgument);
            int tutorId = Convert.ToInt32(Session["UserId"]);

            if (e.CommandName == "AcceptBooking")
            {
                bool updated = UpdateBookingStatus(reservationId, tutorId, "Accepted");

                if (updated)
                {
                    try
                    {
                        SendSeatConfirmationEmail(reservationId, tutorId);

                        lblMessage.ForeColor = System.Drawing.Color.Green;
                        lblMessage.Text = "Booking accepted successfully. Confirmation email sent to student.";
                    }
                    catch (Exception ex)
                    {
                        lblMessage.ForeColor = System.Drawing.Color.Green;
                        lblMessage.Text = "Booking accepted successfully, but email could not be sent. " + ex.Message;
                    }
                }
                else
                {
                    lblMessage.ForeColor = System.Drawing.Color.Red;
                    lblMessage.Text = "Booking could not be accepted.";
                }
            }
            else if (e.CommandName == "RejectBooking")
            {
                bool updated = UpdateBookingStatus(reservationId, tutorId, "Rejected");

                if (updated)
                {
                    lblMessage.ForeColor = System.Drawing.Color.Green;
                    lblMessage.Text = "Booking rejected successfully.";
                }
                else
                {
                    lblMessage.ForeColor = System.Drawing.Color.Red;
                    lblMessage.Text = "Booking could not be rejected.";
                }
            }

            LoadBookings();
        }

        private bool UpdateBookingStatus(int reservationId, int tutorId, string status)
        {
            using (SqlConnection con = new SqlConnection(conStr))
            {
                string query = @"UPDATE r
                                 SET r.Reservation_Status = @Status
                                 FROM Reservation r
                                 INNER JOIN Subject s ON r.Subject_Id = s.Subject_Id
                                 WHERE r.Reservation_Id = @ReservationId
                                 AND s.Tutor_Id = @TutorId";

                SqlCommand cmd = new SqlCommand(query, con);

                cmd.Parameters.AddWithValue("@Status", status);
                cmd.Parameters.AddWithValue("@ReservationId", reservationId);
                cmd.Parameters.AddWithValue("@TutorId", tutorId);

                con.Open();

                int rowsAffected = cmd.ExecuteNonQuery();

                con.Close();

                return rowsAffected > 0;
            }
        }

        private void SendSeatConfirmationEmail(int reservationId, int tutorId)
        {
            string studentName = "";
            string studentEmail = "";
            string subjectName = "";
            string tutorName = "";
            string schedule = "";
            string fees = "";
            string location = "";

            using (SqlConnection con = new SqlConnection(conStr))
            {
                string query = @"SELECT 
                                    st.Full_Name AS StudentName,
                                    st.Email AS StudentEmail,
                                    s.Subject_Name,
                                    s.Schedule,
                                    s.Fees,
                                    s.Location,
                                    t.Full_Name AS TutorName
                                FROM Reservation r
                                INNER JOIN Student st ON r.Student_Id = st.Student_Id
                                INNER JOIN Subject s ON r.Subject_Id = s.Subject_Id
                                INNER JOIN Tutor t ON s.Tutor_Id = t.Tutor_Id
                                WHERE r.Reservation_Id = @ReservationId
                                AND s.Tutor_Id = @TutorId";

                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@ReservationId", reservationId);
                cmd.Parameters.AddWithValue("@TutorId", tutorId);

                con.Open();

                SqlDataReader reader = cmd.ExecuteReader();

                if (reader.Read())
                {
                    studentName = reader["StudentName"].ToString();
                    studentEmail = reader["StudentEmail"].ToString();
                    subjectName = reader["Subject_Name"].ToString();
                    tutorName = reader["TutorName"].ToString();
                    schedule = reader["Schedule"].ToString();
                    fees = reader["Fees"].ToString();
                    location = reader["Location"].ToString();
                }

                reader.Close();
                con.Close();
            }

            if (studentEmail == "")
            {
                throw new Exception("Student email not found.");
            }

            SmtpSection smtpSection = (SmtpSection)ConfigurationManager.GetSection("system.net/mailSettings/smtp");

            using (MailMessage message = new MailMessage(smtpSection.From, studentEmail))
            {
                SmtpClient client = new SmtpClient();

                message.Subject = "MoProf Seat Reservation Confirmed";
                message.IsBodyHtml = true;

                StringBuilder body = new StringBuilder();

                body.Append("<h2>Seat Reservation Confirmed</h2>");
                body.Append("<p>Dear " + studentName + ",</p>");
                body.Append("<p>Your seat reservation has been accepted by the tutor.</p>");
                body.Append("<hr/>");
                body.Append("<p><strong>Subject:</strong> " + subjectName + "</p>");
                body.Append("<p><strong>Tutor:</strong> " + tutorName + "</p>");
                body.Append("<p><strong>Schedule:</strong> " + schedule + "</p>");
                body.Append("<p><strong>Location:</strong> " + location + "</p>");
                body.Append("<p><strong>Fees:</strong> Rs " + fees + "</p>");
                body.Append("<hr/>");
                body.Append("<p>Please login to MoProf to view your reservation status.</p>");
                body.Append("<p>Thank you for using MoProf.</p>");

                message.Body = body.ToString();

                client.Host = smtpSection.Network.Host;
                client.Port = smtpSection.Network.Port;
                client.EnableSsl = smtpSection.Network.EnableSsl;
                client.UseDefaultCredentials = false;
                client.Credentials = new NetworkCredential(
                    smtpSection.Network.UserName,
                    smtpSection.Network.Password
                );

                client.Send(message);
            }
        }
    }
}