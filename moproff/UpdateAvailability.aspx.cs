using System;
using System.Configuration;
using System.Data.SqlClient;

namespace moproff
{
    public partial class UpdateAvailability : System.Web.UI.Page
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
                LoadCurrentStatus();
            }
        }

        private void LoadCurrentStatus()
        {
            int tutorId = Convert.ToInt32(Session["UserId"]);

            using (SqlConnection con = new SqlConnection(conStr))
            {
                string query = "SELECT Availability_Status FROM Tutor WHERE Tutor_Id = @TutorId";

                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@TutorId", tutorId);

                con.Open();

                object result = cmd.ExecuteScalar();

                con.Close();

                if (result != null)
                {
                    string status = result.ToString();

                    lblCurrentStatus.Text = status;
                    ddlAvailabilityStatus.SelectedValue = status;

                    if (status == "Available")
                    {
                        lblCurrentStatus.ForeColor = System.Drawing.Color.Green;
                    }
                    else
                    {
                        lblCurrentStatus.ForeColor = System.Drawing.Color.Red;
                    }
                }
            }
        }

        protected void btnUpdateStatus_Click(object sender, EventArgs e)
        {
            int tutorId = Convert.ToInt32(Session["UserId"]);

            using (SqlConnection con = new SqlConnection(conStr))
            {
                string query = @"UPDATE Tutor
                                 SET Availability_Status = @Status
                                 WHERE Tutor_Id = @TutorId";

                SqlCommand cmd = new SqlCommand(query, con);

                cmd.Parameters.AddWithValue("@Status", ddlAvailabilityStatus.SelectedValue);
                cmd.Parameters.AddWithValue("@TutorId", tutorId);

                con.Open();
                cmd.ExecuteNonQuery();
                con.Close();
            }

            lblMessage.ForeColor = System.Drawing.Color.Green;
            lblMessage.Text = "Availability status updated successfully.";

            LoadCurrentStatus();
        }
    }
}