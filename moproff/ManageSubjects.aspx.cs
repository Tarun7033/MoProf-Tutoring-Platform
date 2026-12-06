using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI.WebControls;

namespace moproff
{
    public partial class ManageSubjects : System.Web.UI.Page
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
                LoadSubjects();
            }
        }

        private void LoadSubjects()
        {
            int tutorId = Convert.ToInt32(Session["UserId"]);

            using (SqlConnection con = new SqlConnection(conStr))
            {
                string query = @"SELECT 
                                    Subject_Id,
                                    Subject_Name,
                                    Fees,
                                    Schedule,
                                    Availability,
                                    Location,
                                    Teaching_Experience
                                FROM Subject
                                WHERE Tutor_Id = @TutorId
                                ORDER BY Subject_Id DESC";

                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@TutorId", tutorId);

                SqlDataAdapter da = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                da.Fill(dt);

                rptManageSubjects.DataSource = dt;
                rptManageSubjects.DataBind();

                if (dt.Rows.Count == 0)
                {
                    lblMessage.ForeColor = System.Drawing.Color.Red;
                    lblMessage.Text = "You have not created any subjects yet.";
                }
                else
                {
                    lblMessage.ForeColor = System.Drawing.Color.Green;
                    lblMessage.Text = dt.Rows.Count + " subject(s) created by you.";
                }
            }
        }

        protected void rptManageSubjects_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            if (e.CommandName == "DeleteSubject")
            {
                int subjectId = Convert.ToInt32(e.CommandArgument);
                int tutorId = Convert.ToInt32(Session["UserId"]);

                using (SqlConnection con = new SqlConnection(conStr))
                {
                    string query = @"DELETE FROM Subject 
                                     WHERE Subject_Id = @SubjectId 
                                     AND Tutor_Id = @TutorId";

                    SqlCommand cmd = new SqlCommand(query, con);
                    cmd.Parameters.AddWithValue("@SubjectId", subjectId);
                    cmd.Parameters.AddWithValue("@TutorId", tutorId);

                    con.Open();

                    int rowsAffected = cmd.ExecuteNonQuery();

                    con.Close();

                    if (rowsAffected > 0)
                    {
                        lblMessage.ForeColor = System.Drawing.Color.Green;
                        lblMessage.Text = "Subject deleted successfully.";
                    }
                    else
                    {
                        lblMessage.ForeColor = System.Drawing.Color.Red;
                        lblMessage.Text = "You are not allowed to delete this subject.";
                    }
                }

                LoadSubjects();
            }
        }
    }
}