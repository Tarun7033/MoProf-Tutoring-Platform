using System;
using System.Configuration;
using System.Data.SqlClient;

namespace moproff
{
    public partial class MakePayment : System.Web.UI.Page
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
                    lblMessage.Text = "No reservation selected.";
                    btnMakePayment.Enabled = false;
                    return;
                }

                LoadReservationDetails();
            }
        }

        private void LoadReservationDetails()
        {
            int reservationId;

            if (!int.TryParse(Request.QueryString["id"], out reservationId))
            {
                lblMessage.ForeColor = System.Drawing.Color.Red;
                lblMessage.Text = "Invalid reservation selected.";
                btnMakePayment.Enabled = false;
                return;
            }

            int studentId = Convert.ToInt32(Session["UserId"]);

            using (SqlConnection con = new SqlConnection(conStr))
            {
                string query = @"SELECT 
                                    r.Reservation_Status,
                                    s.Subject_Name,
                                    s.Fees,
                                    s.Schedule,
                                    t.Full_Name AS TutorName
                                FROM Reservation r
                                INNER JOIN Subject s ON r.Subject_Id = s.Subject_Id
                                INNER JOIN Tutor t ON s.Tutor_Id = t.Tutor_Id
                                WHERE r.Reservation_Id = @ReservationId
                                AND r.Student_Id = @StudentId";

                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@ReservationId", reservationId);
                cmd.Parameters.AddWithValue("@StudentId", studentId);

                con.Open();

                SqlDataReader reader = cmd.ExecuteReader();

                if (reader.Read())
                {
                    string status = reader["Reservation_Status"].ToString();

                    lblSubject.Text = reader["Subject_Name"].ToString();
                    lblTutor.Text = reader["TutorName"].ToString();
                    lblSchedule.Text = reader["Schedule"].ToString();
                    lblAmount.Text = reader["Fees"].ToString();

                    if (status != "Accepted")
                    {
                        lblMessage.ForeColor = System.Drawing.Color.Red;
                        lblMessage.Text = "Payment is allowed only after the tutor accepts your reservation.";
                        btnMakePayment.Enabled = false;
                    }
                }
                else
                {
                    lblMessage.ForeColor = System.Drawing.Color.Red;
                    lblMessage.Text = "Reservation not found.";
                    btnMakePayment.Enabled = false;
                }

                reader.Close();
                con.Close();
            }

            if (PaymentAlreadyMade(reservationId, studentId))
            {
                lblMessage.ForeColor = System.Drawing.Color.Green;
                lblMessage.Text = "Payment has already been completed for this reservation.";
                btnMakePayment.Enabled = false;
            }
        }

        protected void btnMakePayment_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid)
            {
                return;
            }

            int reservationId;

            if (!int.TryParse(Request.QueryString["id"], out reservationId))
            {
                lblMessage.ForeColor = System.Drawing.Color.Red;
                lblMessage.Text = "Invalid reservation selected.";
                return;
            }

            int studentId = Convert.ToInt32(Session["UserId"]);

            if (PaymentAlreadyMade(reservationId, studentId))
            {
                lblMessage.ForeColor = System.Drawing.Color.Red;
                lblMessage.Text = "Payment has already been completed for this reservation.";
                return;
            }

            decimal amount = GetReservationAmount(reservationId, studentId);

            if (amount <= 0)
            {
                lblMessage.ForeColor = System.Drawing.Color.Red;
                lblMessage.Text = "Payment cannot be completed.";
                return;
            }

            using (SqlConnection con = new SqlConnection(conStr))
            {
                string query = @"INSERT INTO Payment
                                 (Reservation_Id, Student_Id, Amount, Payment_Method, Payment_Reference, Payment_Status, Payment_Date)
                                 VALUES
                                 (@ReservationId, @StudentId, @Amount, @PaymentMethod, @PaymentReference, @PaymentStatus, GETDATE())";

                SqlCommand cmd = new SqlCommand(query, con);

                cmd.Parameters.AddWithValue("@ReservationId", reservationId);
                cmd.Parameters.AddWithValue("@StudentId", studentId);
                cmd.Parameters.AddWithValue("@Amount", amount);
                cmd.Parameters.AddWithValue("@PaymentMethod", ddlPaymentMethod.SelectedValue);
                cmd.Parameters.AddWithValue("@PaymentReference", txtPaymentReference.Text.Trim());
                cmd.Parameters.AddWithValue("@PaymentStatus", "Completed");

                con.Open();
                cmd.ExecuteNonQuery();
                con.Close();
            }

            lblMessage.ForeColor = System.Drawing.Color.Green;
            lblMessage.Text = "Payment completed successfully.";

            btnMakePayment.Enabled = false;
            ddlPaymentMethod.Enabled = false;
            txtPaymentReference.Enabled = false;
        }

        private bool PaymentAlreadyMade(int reservationId, int studentId)
        {
            using (SqlConnection con = new SqlConnection(conStr))
            {
                string query = @"SELECT COUNT(*)
                                 FROM Payment
                                 WHERE Reservation_Id = @ReservationId
                                 AND Student_Id = @StudentId";

                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@ReservationId", reservationId);
                cmd.Parameters.AddWithValue("@StudentId", studentId);

                con.Open();

                int count = Convert.ToInt32(cmd.ExecuteScalar());

                con.Close();

                return count > 0;
            }
        }

        private decimal GetReservationAmount(int reservationId, int studentId)
        {
            using (SqlConnection con = new SqlConnection(conStr))
            {
                string query = @"SELECT s.Fees
                                 FROM Reservation r
                                 INNER JOIN Subject s ON r.Subject_Id = s.Subject_Id
                                 WHERE r.Reservation_Id = @ReservationId
                                 AND r.Student_Id = @StudentId
                                 AND r.Reservation_Status = 'Accepted'";

                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@ReservationId", reservationId);
                cmd.Parameters.AddWithValue("@StudentId", studentId);

                con.Open();

                object result = cmd.ExecuteScalar();

                con.Close();

                if (result == null)
                {
                    return 0;
                }

                return Convert.ToDecimal(result);
            }
        }
    }
}