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
    public partial class TutorRegister : System.Web.UI.Page
    {
        string conStr = ConfigurationManager.ConnectionStrings["MoProfConnectionString"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadDistricts();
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

        protected void btnRegisterTutor_Click(object sender, EventArgs e)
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

            if (!fuCV.HasFile)
            {
                lblMessage.ForeColor = System.Drawing.Color.Red;
                lblMessage.Text = "Please upload your CV.";
                return;
            }

            string extension = Path.GetExtension(fuCV.FileName).ToLower();

            if (extension != ".pdf" && extension != ".doc" && extension != ".docx")
            {
                lblMessage.ForeColor = System.Drawing.Color.Red;
                lblMessage.Text = "Only PDF, DOC and DOCX files are allowed.";
                return;
            }

            int experienceYears;

            if (!int.TryParse(txtExperienceYears.Text.Trim(), out experienceYears))
            {
                lblMessage.ForeColor = System.Drawing.Color.Red;
                lblMessage.Text = "Experience years must be a valid number.";
                return;
            }

            string tutorName = txtFullName.Text.Trim();
            string tutorEmail = txtEmail.Text.Trim();

            string fileName = DateTime.Now.ToString("yyyyMMddHHmmss") + "_" + Path.GetFileName(fuCV.FileName);

            string folderPath = Server.MapPath("~/Uploads/CV/");

            if (!Directory.Exists(folderPath))
            {
                Directory.CreateDirectory(folderPath);
            }

            string filePath = Path.Combine(folderPath, fileName);

            fuCV.SaveAs(filePath);

            using (SqlConnection con = new SqlConnection(conStr))
            {
                string query = @"INSERT INTO Tutor
                    (Full_Name, Email, Phone, Qualification, Skills, Experience_Years, District_Id, Availability_Status, Upload_CV, Password, Approval_Status)
                    VALUES
                    (@FullName, @Email, @Phone, @Qualification, @Skills, @ExperienceYears, @DistrictId, @AvailabilityStatus, @UploadCV, @Password, @ApprovalStatus)";

                SqlCommand cmd = new SqlCommand(query, con);

                cmd.Parameters.AddWithValue("@FullName", tutorName);
                cmd.Parameters.AddWithValue("@Email", tutorEmail);
                cmd.Parameters.AddWithValue("@Phone", txtPhone.Text.Trim());
                cmd.Parameters.AddWithValue("@Qualification", txtQualification.Text.Trim());
                cmd.Parameters.AddWithValue("@Skills", txtSkills.Text.Trim());
                cmd.Parameters.AddWithValue("@ExperienceYears", experienceYears);
                cmd.Parameters.AddWithValue("@DistrictId", Convert.ToInt32(ddlDistrict.SelectedValue));
                cmd.Parameters.AddWithValue("@AvailabilityStatus", "Available");
                cmd.Parameters.AddWithValue("@ApprovalStatus", "Pending");
                cmd.Parameters.AddWithValue("@UploadCV", fileName);

                string hashedPassword = PasswordHelper.HashPassword(txtPassword.Text.Trim());
                cmd.Parameters.AddWithValue("@Password", hashedPassword);

                con.Open();
                cmd.ExecuteNonQuery();
                con.Close();
            }

            try
            {
                SendTutorEmail(tutorName, tutorEmail);

                lblMessage.ForeColor = System.Drawing.Color.Green;
                lblMessage.Text = "Tutor registered successfully. A welcome email has been sent.";
            }
            catch (Exception ex)
            {
                lblMessage.ForeColor = System.Drawing.Color.Green;
                lblMessage.Text = "Tutor registered successfully, but email could not be sent. " + ex.Message;
            }

            ClearForm();
        }

        private void SendTutorEmail(string tutorName, string tutorEmail)
        {
            SmtpSection smtpSection = (SmtpSection)ConfigurationManager.GetSection("system.net/mailSettings/smtp");

            using (MailMessage message = new MailMessage(smtpSection.From, tutorEmail))
            {
                SmtpClient client = new SmtpClient();

                message.Subject = "Welcome to MoProf Tutor Platform";
                message.IsBodyHtml = true;

                StringBuilder body = new StringBuilder();

                body.Append("<h2>Welcome to MoProf</h2>");
                body.Append("<p>Dear " + tutorName + ",</p>");
                body.Append("<p>Your tutor registration has been completed successfully.</p>");
                body.Append("<p>Your CV has been uploaded and your tutor profile is now saved in the system.</p>");
                body.Append("<p>You can create subjects, manage your subject details, and receive student booking requests.</p>");
                body.Append("<br/>");
                body.Append("<p>Thank you for joining MoProf as a tutor.</p>");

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
            txtPhone.Text = "";
            txtPassword.Text = "";
            txtConfirmPassword.Text = "";
            txtQualification.Text = "";
            txtSkills.Text = "";
            txtExperienceYears.Text = "";
            ddlDistrict.SelectedIndex = 0;
        }
    }
}