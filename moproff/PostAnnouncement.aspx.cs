using System;
using System.Configuration;
using System.Data.SqlClient;

namespace moproff
{
    public partial class PostAnnouncement : System.Web.UI.Page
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
        }

        protected void btnPostAnnouncement_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid)
            {
                return;
            }

            int tutorId = Convert.ToInt32(Session["UserId"]);

            using (SqlConnection con = new SqlConnection(conStr))
            {
                string query = @"INSERT INTO Announcement
                                 (Tutor_Id, Title, Message, Posted_Date)
                                 VALUES
                                 (@TutorId, @Title, @Message, GETDATE())";

                SqlCommand cmd = new SqlCommand(query, con);

                cmd.Parameters.AddWithValue("@TutorId", tutorId);
                cmd.Parameters.AddWithValue("@Title", txtTitle.Text.Trim());
                cmd.Parameters.AddWithValue("@Message", txtMessage.Text.Trim());

                con.Open();
                cmd.ExecuteNonQuery();
                con.Close();
            }

            lblMessage.ForeColor = System.Drawing.Color.Green;
            lblMessage.Text = "Announcement posted successfully.";

            ClearForm();
        }

        private void ClearForm()
        {
            txtTitle.Text = "";
            txtMessage.Text = "";
        }
    }
}