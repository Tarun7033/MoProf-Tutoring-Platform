using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;

namespace moproff
{
    public partial class EnrolledStudents : System.Web.UI.Page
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
                LoadEnrolledStudents();
            }
        }

        private void LoadEnrolledStudents()
        {
            int tutorId = Convert.ToInt32(Session["UserId"]);

            using (SqlConnection con = new SqlConnection(conStr))
            {
                string query = @"SELECT 
                                    st.Full_Name AS StudentName,
                                    st.Email,
                                    st.Phone,
                                    st.Last_Login_Date,
                                    s.Subject_Name,
                                    d.District_Name,
                                    g.Grade_Name,
                                    r.Reservation_Date,
                                    CASE 
                                        WHEN p.Payment_Id IS NOT NULL THEN 'Paid'
                                        ELSE 'Not Paid'
                                    END AS PaymentStatus
                                FROM Reservation r
                                INNER JOIN Student st ON r.Student_Id = st.Student_Id
                                INNER JOIN Subject s ON r.Subject_Id = s.Subject_Id
                                INNER JOIN District d ON st.District_Id = d.District_Id
                                INNER JOIN Grade g ON st.Grade_Id = g.Grade_Id
                                LEFT JOIN Payment p ON r.Reservation_Id = p.Reservation_Id
                                WHERE s.Tutor_Id = @TutorId
                                AND r.Reservation_Status = 'Accepted'
                                ORDER BY r.Reservation_Date DESC";

                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@TutorId", tutorId);

                SqlDataAdapter da = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                da.Fill(dt);

                rptEnrolledStudents.DataSource = dt;
                rptEnrolledStudents.DataBind();

                if (dt.Rows.Count == 0)
                {
                    lblMessage.ForeColor = System.Drawing.Color.Red;
                    lblMessage.Text = "No enrolled students found.";
                }
                else
                {
                    lblMessage.ForeColor = System.Drawing.Color.Green;
                    lblMessage.Text = dt.Rows.Count + " enrolled student(s) found.";
                }
            }
        }

        protected string FormatLastLogin(object lastLogin)
        {
            if (lastLogin == DBNull.Value || lastLogin == null || lastLogin.ToString() == "")
            {
                return "Not logged in yet";
            }

            DateTime loginDate = Convert.ToDateTime(lastLogin);
            return loginDate.ToString("dd/MM/yyyy hh:mm tt");
        }
    }
}