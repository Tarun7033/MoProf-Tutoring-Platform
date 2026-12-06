using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;

namespace moproff
{
    public partial class ViewStudentResults : System.Web.UI.Page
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
                LoadStudentResults();
            }
        }

        private void LoadStudentResults()
        {
            using (SqlConnection con = new SqlConnection(conStr))
            {
                string query = @"SELECT 
                                    s.Full_Name,
                                    s.Email,
                                    s.Phone,
                                    d.District_Name,
                                    g.Grade_Name,
                                    r.Qualification,
                                    r.Year,
                                    r.ResultUpload
                                FROM Result r
                                INNER JOIN Student s ON r.Student_Id = s.Student_Id
                                INNER JOIN District d ON s.District_Id = d.District_Id
                                INNER JOIN Grade g ON s.Grade_Id = g.Grade_Id
                                ORDER BY r.Result_Id DESC";

                SqlDataAdapter da = new SqlDataAdapter(query, con);
                DataTable dt = new DataTable();
                da.Fill(dt);

                rptStudentResults.DataSource = dt;
                rptStudentResults.DataBind();

                if (dt.Rows.Count == 0)
                {
                    lblMessage.ForeColor = System.Drawing.Color.Red;
                    lblMessage.Text = "No student results found.";
                }
                else
                {
                    lblMessage.ForeColor = System.Drawing.Color.Green;
                    lblMessage.Text = dt.Rows.Count + " student result(s) found.";
                }
            }
        }
    }
}