using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Net;
using System.Net.Configuration;
using System.Net.Mail;
using System.Text;
using System.Web.UI.WebControls;

namespace moproff
{
    public partial class TutorApprovals : System.Web.UI.Page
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
                LoadTutors();
            }
        }

        private void LoadTutors()
        {
            using (SqlConnection con = new SqlConnection(conStr))
            {
                string query = @"SELECT 
                                    t.Tutor_Id,
                                    t.Full_Name,
                                    t.Email,
                                    t.Phone,
                                    t.Qualification,
                                    t.Skills,
                                    t.Upload_CV,
                                    t.Approval_Status,
                                    t.Registration_Date,
                                    d.District_Name
                                FROM Tutor t
                                INNER JOIN District d ON t.District_Id = d.District_Id
                                ORDER BY 
                                    CASE 
                                        WHEN t.Approval_Status = 'Pending' THEN 1
                                        WHEN t.Approval_Status = 'Approved' THEN 2
                                        ELSE 3
                                    END,
                                    t.Registration_Date DESC";

                SqlDataAdapter da = new SqlDataAdapter(query, con);
                DataTable dt = new DataTable();
                da.Fill(dt);

                rptTutors.DataSource = dt;
                rptTutors.DataBind();

                if (dt.Rows.Count == 0)
                {
                    lblMessage.ForeColor = System.Drawing.Color.Red;
                    lblMessage.Text = "No tutors found.";
                }
                else
                {
                    lblMessage.ForeColor = System.Drawing.Color.Green;
                    lblMessage.Text = dt.Rows.Count + " tutor(s) found.";
                }
            }
        }

        protected void rptTutors_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            int tutorId = Convert.ToInt32(e.CommandArgument);

            if (e.CommandName == "ApproveTutor")
            {
                UpdateTutorApprovalStatus(tutorId, "Approved");

                try
                {
                    SendTutorApprovalEmail(tutorId, "Approved");
                    ShowMessage("Tutor approved successfully. Email notification sent.", true);
                }
                catch (Exception ex)
                {
                    ShowMessage("Tutor approved successfully, but email could not be sent. " + ex.Message, true);
                }
            }
            else if (e.CommandName == "DenyTutor")
            {
                UpdateTutorApprovalStatus(tutorId, "Denied");

                try
                {
                    SendTutorApprovalEmail(tutorId, "Denied");
                    ShowMessage("Tutor denied successfully. Email notification sent.", true);
                }
                catch (Exception ex)
                {
                    ShowMessage("Tutor denied successfully, but email could not be sent. " + ex.Message, true);
                }
            }

            LoadTutors();
        }

        private void UpdateTutorApprovalStatus(int tutorId, string status)
        {
            using (SqlConnection con = new SqlConnection(conStr))
            {
                string query = @"UPDATE Tutor
                                 SET Approval_Status = @Status
                                 WHERE Tutor_Id = @TutorId";

                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@Status", status);
                cmd.Parameters.AddWithValue("@TutorId", tutorId);

                con.Open();
                cmd.ExecuteNonQuery();
                con.Close();
            }
        }

        private void SendTutorApprovalEmail(int tutorId, string status)
        {
            string tutorName = "";
            string tutorEmail = "";

            using (SqlConnection con = new SqlConnection(conStr))
            {
                string query = @"SELECT Full_Name, Email
                                 FROM Tutor
                                 WHERE Tutor_Id = @TutorId";

                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@TutorId", tutorId);

                con.Open();

                SqlDataReader reader = cmd.ExecuteReader();

                if (reader.Read())
                {
                    tutorName = reader["Full_Name"].ToString();
                    tutorEmail = reader["Email"].ToString();
                }

                reader.Close();
                con.Close();
            }

            if (tutorEmail == "")
            {
                throw new Exception("Tutor email not found.");
            }

            SmtpSection smtpSection = (SmtpSection)ConfigurationManager.GetSection("system.net/mailSettings/smtp");

            using (MailMessage message = new MailMessage(smtpSection.From, tutorEmail))
            {
                SmtpClient client = new SmtpClient();

                if (status == "Approved")
                {
                    message.Subject = "MoProf Tutor Registration Approved";
                    message.IsBodyHtml = true;

                    StringBuilder body = new StringBuilder();
                    body.Append("<h2>Tutor Registration Approved</h2>");
                    body.Append("<p>Dear " + tutorName + ",</p>");
                    body.Append("<p>Your tutor registration has been approved by the administrator.</p>");
                    body.Append("<p>You can now login and start creating subjects on MoProf.</p>");
                    body.Append("<br/>");
                    body.Append("<p>Thank you for joining MoProf.</p>");

                    message.Body = body.ToString();
                }
                else
                {
                    message.Subject = "MoProf Tutor Registration Denied";
                    message.IsBodyHtml = true;

                    StringBuilder body = new StringBuilder();
                    body.Append("<h2>Tutor Registration Denied</h2>");
                    body.Append("<p>Dear " + tutorName + ",</p>");
                    body.Append("<p>Your tutor registration has been denied by the administrator.</p>");
                    body.Append("<p>Please contact MoProf support for more information.</p>");
                    body.Append("<br/>");
                    body.Append("<p>Thank you.</p>");

                    message.Body = body.ToString();
                }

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

        protected string GetStatusClass(string status)
        {
            if (status == "Approved")
            {
                return "status-approved";
            }
            else if (status == "Denied")
            {
                return "status-denied";
            }
            else
            {
                return "status-pending";
            }
        }

        private void ShowMessage(string message, bool success)
        {
            if (success)
            {
                lblMessage.ForeColor = System.Drawing.Color.Green;
            }
            else
            {
                lblMessage.ForeColor = System.Drawing.Color.Red;
            }

            lblMessage.Text = message;
        }
    }
}