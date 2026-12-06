using System;
using System.Configuration;
using System.Data.SqlClient;

namespace moproff
{
    public partial class ChangePassword : System.Web.UI.Page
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

        protected void btnChangePassword_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid)
            {
                return;
            }

            int tutorId = Convert.ToInt32(Session["UserId"]);
            string currentPassword = txtCurrentPassword.Text.Trim();
            string newPassword = txtNewPassword.Text.Trim();

            string storedHash = GetTutorPassword(tutorId);

            if (storedHash == "")
            {
                lblMessage.ForeColor = System.Drawing.Color.Red;
                lblMessage.Text = "Password record not found.";
                return;
            }

            if (!PasswordHelper.VerifyPassword(currentPassword, storedHash))
            {
                lblMessage.ForeColor = System.Drawing.Color.Red;
                lblMessage.Text = "Current password is incorrect.";
                return;
            }

            string newHashedPassword = PasswordHelper.HashPassword(newPassword);

            UpdateTutorPassword(tutorId, newHashedPassword);

            lblMessage.ForeColor = System.Drawing.Color.Green;
            lblMessage.Text = "Password changed successfully. Please use your new password next time you login.";

            ClearForm();
        }

        private string GetTutorPassword(int tutorId)
        {
            using (SqlConnection con = new SqlConnection(conStr))
            {
                string query = "SELECT Password FROM Tutor WHERE Tutor_Id = @TutorId";

                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@TutorId", tutorId);

                con.Open();

                object result = cmd.ExecuteScalar();

                con.Close();

                if (result == null)
                {
                    return "";
                }

                return result.ToString();
            }
        }

        private void UpdateTutorPassword(int tutorId, string newHashedPassword)
        {
            using (SqlConnection con = new SqlConnection(conStr))
            {
                string query = @"UPDATE Tutor
                                 SET Password = @Password
                                 WHERE Tutor_Id = @TutorId";

                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@Password", newHashedPassword);
                cmd.Parameters.AddWithValue("@TutorId", tutorId);

                con.Open();
                cmd.ExecuteNonQuery();
                con.Close();
            }
        }

        private void ClearForm()
        {
            txtCurrentPassword.Text = "";
            txtNewPassword.Text = "";
            txtConfirmPassword.Text = "";
        }
    }
}