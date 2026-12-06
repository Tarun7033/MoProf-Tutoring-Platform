using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.IO;
using System.Text;
using System.Net;
using System.Net.Mail;
using System.Net.Configuration;
using System.Web.UI.WebControls;

namespace moproff
{
    public partial class StudentRegister : System.Web.UI.Page
    {
        string conStr = ConfigurationManager.ConnectionStrings["MoProfConnectionString"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadDistricts();
                LoadGrades();
            }
        }

        private void LoadDistricts()
        {
            using (SqlConnection con = new SqlConnection(conStr))
            {
                string query = "SELECT District_Id, District_Name FROM District";

                SqlDataAdapter da = new SqlDataAdapter(query, con);
                DataTable dt = new DataTable();
                da.Fill(dt);

                ddlDistrict.DataSource = dt;
                ddlDistrict.DataTextField = "District_Name";
                ddlDistrict.DataValueField = "District_Id";
                ddlDistrict.DataBind();

                ddlDistrict.Items.Insert(0, new ListItem("-- Select District --", "0"));
            }
        }

        private void LoadGrades()
        {
            using (SqlConnection con = new SqlConnection(conStr))
            {
                string query = "SELECT Grade_Id, Grade_Name FROM Grade";

                SqlDataAdapter da = new SqlDataAdapter(query, con);
                DataTable dt = new DataTable();
                da.Fill(dt);

                ddlGrade.DataSource = dt;
                ddlGrade.DataTextField = "Grade_Name";
                ddlGrade.DataValueField = "Grade_Id";
                ddlGrade.DataBind();

                ddlGrade.Items.Insert(0, new ListItem("-- Select Grade --", "0"));
            }
        }

        protected void btnRegister_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid)
            {
                return;
            }

            if (txtPassword.Text.Trim() != txtConfirmPassword.Text.Trim())
            {
                lblMessage.ForeColor = System.Drawing.Color.Red;
                lblMessage.Text = "Passwords do not match.";
                return;
            }

            if (!fuResult.HasFile)
            {
                lblMessage.ForeColor = System.Drawing.Color.Red;
                lblMessage.Text = "Please upload academic result.";
                return;
            }

            string extension = Path.GetExtension(fuResult.FileName).ToLower();

            if (extension != ".pdf" && extension != ".jpg" && extension != ".jpeg" && extension != ".png")
            {
                lblMessage.ForeColor = System.Drawing.Color.Red;
                lblMessage.Text = "Only PDF, JPG, JPEG and PNG files are allowed.";
                return;
            }

            int year;

            if (!int.TryParse(txtYear.Text.Trim(), out year))
            {
                lblMessage.ForeColor = System.Drawing.Color.Red;
                lblMessage.Text = "Year must be a valid number.";
                return;
            }

            string studentName = txtFullName.Text.Trim();
            string studentEmail = txtEmail.Text.Trim();

            string fileName = DateTime.Now.ToString("yyyyMMddHHmmss") + "_" + Path.GetFileName(fuResult.FileName);

            string folderPath = Server.MapPath("~/Uploads/Results/");

            if (!Directory.Exists(folderPath))
            {
                Directory.CreateDirectory(folderPath);
            }

            string filePath = Path.Combine(folderPath, fileName);

            fuResult.SaveAs(filePath);

            using (SqlConnection con = new SqlConnection(conStr))
            {
                con.Open();

                string studentQuery = @"INSERT INTO Student
                    (Full_Name, Email, Phone, District_Id, Grade_Id, Academic_Result, Password)
                    VALUES
                    (@FullName, @Email, @Phone, @DistrictId, @GradeId, @AcademicResult, @Password);
                    SELECT SCOPE_IDENTITY();";

                SqlCommand studentCmd = new SqlCommand(studentQuery, con);

                studentCmd.Parameters.AddWithValue("@FullName", studentName);
                studentCmd.Parameters.AddWithValue("@Email", studentEmail);
                studentCmd.Parameters.AddWithValue("@Phone", txtPhone.Text.Trim());
                studentCmd.Parameters.AddWithValue("@DistrictId", Convert.ToInt32(ddlDistrict.SelectedValue));
                studentCmd.Parameters.AddWithValue("@GradeId", Convert.ToInt32(ddlGrade.SelectedValue));
                studentCmd.Parameters.AddWithValue("@AcademicResult", fileName);

                string hashedPassword = PasswordHelper.HashPassword(txtPassword.Text.Trim());
                studentCmd.Parameters.AddWithValue("@Password", hashedPassword);

                int studentId = Convert.ToInt32(studentCmd.ExecuteScalar());

                string resultQuery = @"INSERT INTO Result
                    (Qualification, ResultUpload, Year, Student_Id)
                    VALUES
                    (@Qualification, @ResultUpload, @Year, @StudentId)";

                SqlCommand resultCmd = new SqlCommand(resultQuery, con);

                resultCmd.Parameters.AddWithValue("@Qualification", txtQualification.Text.Trim());
                resultCmd.Parameters.AddWithValue("@ResultUpload", fileName);
                resultCmd.Parameters.AddWithValue("@Year", year);
                resultCmd.Parameters.AddWithValue("@StudentId", studentId);

                resultCmd.ExecuteNonQuery();

                con.Close();
            }

            try
            {
                SendStudentEmail(studentName, studentEmail);

                lblMessage.ForeColor = System.Drawing.Color.Green;
                lblMessage.Text = "Student registered successfully. A welcome email has been sent.";
            }
            catch (Exception ex)
            {
                lblMessage.ForeColor = System.Drawing.Color.Green;
                lblMessage.Text = "Student registered successfully, but email could not be sent. " + ex.Message;
            }

            ClearForm();
        }

        private void SendStudentEmail(string studentName, string studentEmail)
        {
            SmtpSection smtpSection = (SmtpSection)ConfigurationManager.GetSection("system.net/mailSettings/smtp");

            using (MailMessage message = new MailMessage(smtpSection.From, studentEmail))
            {
                SmtpClient client = new SmtpClient();

                message.Subject = "Welcome to MoProf";
                message.IsBodyHtml = true;

                StringBuilder body = new StringBuilder();

                body.Append("<h2>Welcome to MoProf</h2>");
                body.Append("<p>Dear " + studentName + ",</p>");
                body.Append("<p>Your student registration has been completed successfully.</p>");
                body.Append("<p>You can now login and search for private tutors based on subject, district, category and grade.</p>");
                body.Append("<p>Your academic result has also been uploaded successfully.</p>");
                body.Append("<br/>");
                body.Append("<p>Thank you for joining MoProf.</p>");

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

        private void ClearForm()
        {
            txtFullName.Text = "";
            txtEmail.Text = "";
            txtPassword.Text = "";
            txtConfirmPassword.Text = "";
            txtPhone.Text = "";
            ddlDistrict.SelectedIndex = 0;
            ddlGrade.SelectedIndex = 0;
            txtQualification.Text = "";
            txtYear.Text = "";
        }
    }
}