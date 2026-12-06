using System;
using System.Configuration;
using System.Data.SqlClient;

namespace moproff
{
    public partial class CreateAdmin : System.Web.UI.Page
    {
        string conStr = ConfigurationManager.ConnectionStrings["MoProfConnectionString"].ConnectionString;

        protected void btnCreateAdmin_Click(object sender, EventArgs e)
        {
            string fullName = "System Admin";
            string email = "admin@moprof.com";
            string password = "[REDACTED]";

            if (AdminAlreadyExists(email))
            {
                lblMessage.ForeColor = System.Drawing.Color.Red;
                lblMessage.Text = "Admin account already exists.";
                return;
            }

            string hashedPassword = PasswordHelper.HashPassword(password);

            using (SqlConnection con = new SqlConnection(conStr))
            {
                string query = @"INSERT INTO Admin
                                 (Full_Name, Email, Password)
                                 VALUES
                                 (@FullName, @Email, @Password)";

                SqlCommand cmd = new SqlCommand(query, con);

                cmd.Parameters.AddWithValue("@FullName", fullName);
                cmd.Parameters.AddWithValue("@Email", email);
                cmd.Parameters.AddWithValue("@Password", hashedPassword);

                con.Open();
                cmd.ExecuteNonQuery();
                con.Close();
            }

            lblMessage.ForeColor = System.Drawing.Color.Green;
            lblMessage.Text = "Admin created successfully. Email: admin@moprof.com Password: admin123";
        }

        private bool AdminAlreadyExists(string email)
        {
            using (SqlConnection con = new SqlConnection(conStr))
            {
                string query = "SELECT COUNT(*) FROM Admin WHERE Email = @Email";

                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@Email", email);

                con.Open();

                int count = Convert.ToInt32(cmd.ExecuteScalar());

                con.Close();

                return count > 0;
            }
        }
    }
}