using System;
using System.Configuration;
using System.Data.SqlClient;

namespace moproff
{
    public partial class Login : System.Web.UI.Page
    {
        string conStr = ConfigurationManager.ConnectionStrings["MoProfConnectionString"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadSavedLoginCookies();
            }
        }

        protected void btnLogin_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid)
            {
                return;
            }

            string email = txtEmail.Text.Trim();
            string password = txtPassword.Text.Trim();
            string role = ddlRole.SelectedValue;

            if (role == "Student")
            {
                LoginStudent(email, password);
            }
            else if (role == "Tutor")
            {
                LoginTutor(email, password);
            }
            else if (role == "Admin")
            {
                LoginAdmin(email, password);
            }
        }

        private void LoginStudent(string email, string password)
        {
            int studentId = 0;
            string fullName = "";
            string storedHash = "";
            bool isFrozen = false;

            using (SqlConnection con = new SqlConnection(conStr))
            {
                string query = @"SELECT Student_Id, Full_Name, Password, Is_Frozen
                                 FROM Student
                                 WHERE Email = @Email";

                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@Email", email);

                con.Open();

                using (SqlDataReader reader = cmd.ExecuteReader())
                {
                    if (reader.Read())
                    {
                        studentId = Convert.ToInt32(reader["Student_Id"]);
                        fullName = reader["Full_Name"].ToString();
                        storedHash = reader["Password"].ToString();
                        isFrozen = Convert.ToBoolean(reader["Is_Frozen"]);
                    }
                }

                con.Close();
            }

            if (studentId != 0 && isFrozen)
            {
                lblMessage.ForeColor = System.Drawing.Color.Red;
                lblMessage.Text = "Your account has been frozen. Please contact the administrator.";
                return;
            }

            if (studentId != 0 && PasswordHelper.VerifyPassword(password, storedHash))
            {
                Session["UserId"] = studentId.ToString();
                Session["FullName"] = fullName;
                Session["Role"] = "Student";

                UpdateStudentLastLogin(studentId);

                SaveLoginCookies();

                Response.Redirect("StudentDashboard.aspx", false);
                Context.ApplicationInstance.CompleteRequest();
                return;
            }

            lblMessage.ForeColor = System.Drawing.Color.Red;
            lblMessage.Text = "Invalid email or password.";
        }

        private void LoginTutor(string email, string password)
        {
            int tutorId = 0;
            string fullName = "";
            string storedHash = "";
            bool isFrozen = false;
            string approvalStatus = "";

            using (SqlConnection con = new SqlConnection(conStr))
            {
                string query = @"SELECT Tutor_Id, Full_Name, Password, Is_Frozen, Approval_Status
                                 FROM Tutor
                                 WHERE Email = @Email";

                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@Email", email);

                con.Open();

                using (SqlDataReader reader = cmd.ExecuteReader())
                {
                    if (reader.Read())
                    {
                        tutorId = Convert.ToInt32(reader["Tutor_Id"]);
                        fullName = reader["Full_Name"].ToString();
                        storedHash = reader["Password"].ToString();
                        isFrozen = Convert.ToBoolean(reader["Is_Frozen"]);
                        approvalStatus = reader["Approval_Status"].ToString();
                    }
                }

                con.Close();
            }

            if (tutorId != 0 && isFrozen)
            {
                lblMessage.ForeColor = System.Drawing.Color.Red;
                lblMessage.Text = "Your account has been frozen. Please contact the administrator.";
                return;
            }

            if (tutorId != 0 && approvalStatus != "Approved")
            {
                lblMessage.ForeColor = System.Drawing.Color.Red;

                if (approvalStatus == "Pending")
                {
                    lblMessage.Text = "Your tutor account is still pending admin approval.";
                }
                else if (approvalStatus == "Denied")
                {
                    lblMessage.Text = "Your tutor registration has been denied by the administrator.";
                }
                else
                {
                    lblMessage.Text = "Your tutor account is not approved.";
                }

                return;
            }

            if (tutorId != 0 && PasswordHelper.VerifyPassword(password, storedHash))
            {
                Session["UserId"] = tutorId.ToString();
                Session["FullName"] = fullName;
                Session["Role"] = "Tutor";

                SaveLoginCookies();

                Response.Redirect("TutorDashboard.aspx", false);
                Context.ApplicationInstance.CompleteRequest();
                return;
            }

            lblMessage.ForeColor = System.Drawing.Color.Red;
            lblMessage.Text = "Invalid email or password.";
        }

        private void LoginAdmin(string email, string password)
        {
            int adminId = 0;
            string fullName = "";
            string storedHash = "";

            using (SqlConnection con = new SqlConnection(conStr))
            {
                string query = @"SELECT Admin_Id, Full_Name, Password
                                 FROM Admin
                                 WHERE Email = @Email";

                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@Email", email);

                con.Open();

                using (SqlDataReader reader = cmd.ExecuteReader())
                {
                    if (reader.Read())
                    {
                        adminId = Convert.ToInt32(reader["Admin_Id"]);
                        fullName = reader["Full_Name"].ToString();
                        storedHash = reader["Password"].ToString();
                    }
                }

                con.Close();
            }

            if (adminId != 0 && PasswordHelper.VerifyPassword(password, storedHash))
            {
                Session["UserId"] = adminId.ToString();
                Session["FullName"] = fullName;
                Session["Role"] = "Admin";

                SaveLoginCookies();

                Response.Redirect("AdminDashboard.aspx", false);
                Context.ApplicationInstance.CompleteRequest();
                return;
            }

            lblMessage.ForeColor = System.Drawing.Color.Red;
            lblMessage.Text = "Invalid email or password.";
        }

        private void UpdateStudentLastLogin(int studentId)
        {
            using (SqlConnection con = new SqlConnection(conStr))
            {
                string query = @"UPDATE Student
                                 SET Last_Login_Date = GETDATE()
                                 WHERE Student_Id = @StudentId";

                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@StudentId", studentId);

                con.Open();
                cmd.ExecuteNonQuery();
                con.Close();
            }
        }

        private void LoadSavedLoginCookies()
        {
            if (Request.Cookies["MoProfEmail"] != null)
            {
                txtEmail.Text = Request.Cookies["MoProfEmail"].Value;
            }

            if (Request.Cookies["MoProfRole"] != null)
            {
                string savedRole = Request.Cookies["MoProfRole"].Value;

                if (ddlRole.Items.FindByValue(savedRole) != null)
                {
                    ddlRole.SelectedValue = savedRole;
                }
            }

            if (Request.Cookies["MoProfEmail"] != null || Request.Cookies["MoProfRole"] != null)
            {
                chkRememberMe.Checked = true;
            }
        }

        private void SaveLoginCookies()
        {
            if (chkRememberMe.Checked)
            {
                Response.Cookies["MoProfEmail"].Value = txtEmail.Text.Trim();
                Response.Cookies["MoProfEmail"].Expires = DateTime.Now.AddDays(7);
                Response.Cookies["MoProfEmail"].Path = "/";

                Response.Cookies["MoProfRole"].Value = ddlRole.SelectedValue;
                Response.Cookies["MoProfRole"].Expires = DateTime.Now.AddDays(7);
                Response.Cookies["MoProfRole"].Path = "/";
            }
            else
            {
                Response.Cookies["MoProfEmail"].Value = "";
                Response.Cookies["MoProfEmail"].Expires = DateTime.Now.AddDays(-1);
                Response.Cookies["MoProfEmail"].Path = "/";

                Response.Cookies["MoProfRole"].Value = "";
                Response.Cookies["MoProfRole"].Expires = DateTime.Now.AddDays(-1);
                Response.Cookies["MoProfRole"].Path = "/";
            }
        }
    }
}