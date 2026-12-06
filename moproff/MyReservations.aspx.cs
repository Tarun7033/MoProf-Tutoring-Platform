using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;

namespace moproff
{
    public partial class MyReservations : System.Web.UI.Page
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
                LoadMyReservations();
            }
        }

        private void LoadMyReservations()
        {
            int studentId = Convert.ToInt32(Session["UserId"]);

            using (SqlConnection con = new SqlConnection(conStr))
            {
                string query = @"SELECT 
                                    r.Reservation_Id,
                                    r.Reservation_Status,
                                    r.Reservation_Date,
                                    s.Subject_Name,
                                    s.Fees,
                                    s.Schedule,
                                    t.Full_Name AS TutorName,
                                    c.Category_Name,
                                    d.District_Name,
                                    g.Grade_Name
                                FROM Reservation r
                                INNER JOIN Subject s ON r.Subject_Id = s.Subject_Id
                                INNER JOIN Tutor t ON s.Tutor_Id = t.Tutor_Id
                                INNER JOIN Category c ON s.Category_Id = c.Category_Id
                                INNER JOIN District d ON s.District_Id = d.District_Id
                                INNER JOIN Grade g ON s.Grade_Id = g.Grade_Id
                                WHERE r.Student_Id = @StudentId
                                ORDER BY r.Reservation_Date DESC";

                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@StudentId", studentId);

                SqlDataAdapter da = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                da.Fill(dt);

                rptMyReservations.DataSource = dt;
                rptMyReservations.DataBind();

                if (dt.Rows.Count == 0)
                {
                    lblMessage.ForeColor = System.Drawing.Color.Red;
                    lblMessage.Text = "You have not made any reservations yet.";
                }
                else
                {
                    lblMessage.ForeColor = System.Drawing.Color.Green;
                    lblMessage.Text = dt.Rows.Count + " reservation(s) found.";
                }
            }
        }

        protected string GetStatusClass(string status)
        {
            if (status == "Accepted")
            {
                return "status-accepted";
            }
            else if (status == "Rejected")
            {
                return "status-rejected";
            }
            else
            {
                return "status-pending";
            }
        }
    }
}