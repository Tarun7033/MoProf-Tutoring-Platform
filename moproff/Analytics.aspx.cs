using System;
using System.Configuration;
using System.Data.SqlClient;

namespace moproff
{
    public partial class Analytics : System.Web.UI.Page
    {
        string conStr = ConfigurationManager.ConnectionStrings["MoProfConnectionString"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            Response.Cache.SetCacheability(System.Web.HttpCacheability.NoCache);
            Response.Cache.SetNoStore();
            Response.Cache.SetExpires(DateTime.Now.AddSeconds(-1));
            Response.Cache.SetRevalidation(System.Web.HttpCacheRevalidation.AllCaches);
            Response.AppendHeader("Pragma", "no-cache");
            Response.AppendHeader("Cache-Control", "no-cache, no-store, must-revalidate");

            if (Session["UserId"] == null || Session["Role"] == null || Session["Role"].ToString() != "Admin")
            {
                Response.Redirect("Login.aspx", false);
                Context.ApplicationInstance.CompleteRequest();
                return;
            }

            if (!IsPostBack)
            {
                LoadAnalytics();
            }
        }

        private void LoadAnalytics()
        {
            int studentCount = GetCount("Student");
            int tutorCount = GetCount("Tutor");
            int subjectCount = GetCount("Subject");
            int reservationCount = GetCount("Reservation");

            int pendingBookings = GetReservationStatusCount("Pending");
            int acceptedBookings = GetReservationStatusCount("Accepted");
            int rejectedBookings = GetReservationStatusCount("Rejected");

            lblStudents.Text = studentCount.ToString();
            lblTutors.Text = tutorCount.ToString();
            lblSubjects.Text = subjectCount.ToString();
            lblReservations.Text = reservationCount.ToString();

            lblPendingBookings.Text = pendingBookings.ToString();
            lblAcceptedBookings.Text = acceptedBookings.ToString();
            lblRejectedBookings.Text = rejectedBookings.ToString();

            lblPayments.Text = GetCount("Payment").ToString();
            lblCompletedPayments.Text = GetPaymentStatusCount("Completed").ToString();
            lblRevenue.Text = GetTotalRevenue().ToString("0.00");

            lblApprovedTutors.Text = GetTutorApprovalCount("Approved").ToString();
            lblPendingTutors.Text = GetTutorApprovalCount("Pending").ToString();
            lblDeniedTutors.Text = GetTutorApprovalCount("Denied").ToString();

            SetBarWidth(barPending, pendingBookings, reservationCount);
            SetBarWidth(barAccepted, acceptedBookings, reservationCount);
            SetBarWidth(barRejected, rejectedBookings, reservationCount);

            lblMessage.ForeColor = System.Drawing.Color.Green;
            lblMessage.Text = "Analytics loaded successfully.";
        }

        private int GetCount(string tableName)
        {
            using (SqlConnection con = new SqlConnection(conStr))
            {
                string query = "SELECT COUNT(*) FROM " + tableName;

                SqlCommand cmd = new SqlCommand(query, con);

                con.Open();

                int count = Convert.ToInt32(cmd.ExecuteScalar());

                con.Close();

                return count;
            }
        }

        private int GetReservationStatusCount(string status)
        {
            using (SqlConnection con = new SqlConnection(conStr))
            {
                string query = @"SELECT COUNT(*)
                                 FROM Reservation
                                 WHERE Reservation_Status = @Status";

                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@Status", status);

                con.Open();

                int count = Convert.ToInt32(cmd.ExecuteScalar());

                con.Close();

                return count;
            }
        }

        private int GetPaymentStatusCount(string status)
        {
            using (SqlConnection con = new SqlConnection(conStr))
            {
                string query = @"SELECT COUNT(*)
                                 FROM Payment
                                 WHERE Payment_Status = @Status";

                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@Status", status);

                con.Open();

                int count = Convert.ToInt32(cmd.ExecuteScalar());

                con.Close();

                return count;
            }
        }

        private decimal GetTotalRevenue()
        {
            using (SqlConnection con = new SqlConnection(conStr))
            {
                string query = @"SELECT ISNULL(SUM(Amount), 0)
                                 FROM Payment
                                 WHERE Payment_Status = 'Completed'";

                SqlCommand cmd = new SqlCommand(query, con);

                con.Open();

                decimal total = Convert.ToDecimal(cmd.ExecuteScalar());

                con.Close();

                return total;
            }
        }

        private int GetTutorApprovalCount(string status)
        {
            using (SqlConnection con = new SqlConnection(conStr))
            {
                string query = @"SELECT COUNT(*)
                                 FROM Tutor
                                 WHERE Approval_Status = @Status";

                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@Status", status);

                con.Open();

                int count = Convert.ToInt32(cmd.ExecuteScalar());

                con.Close();

                return count;
            }
        }

        private void SetBarWidth(System.Web.UI.HtmlControls.HtmlGenericControl bar, int value, int total)
        {
            int percent = 0;

            if (total > 0)
            {
                percent = (value * 100) / total;
            }

            if (percent < 10 && value > 0)
            {
                percent = 10;
            }

            bar.Style["width"] = percent + "%";
        }
    }
}