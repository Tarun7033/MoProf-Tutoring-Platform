using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;

namespace moproff
{
    public partial class ViewAnnouncements : System.Web.UI.Page
    {
        string conStr = ConfigurationManager.ConnectionStrings["MoProfConnectionString"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            Response.Cache.SetCacheability(System.Web.HttpCacheability.NoCache);
            Response.Cache.SetNoStore();
            Response.Cache.SetExpires(DateTime.Now.AddSeconds(-1));

            if (Session["UserId"] == null || Session["Role"] == null)
            {
                Response.Redirect("Login.aspx");
            }

            if (Session["Role"].ToString() != "Student" && Session["Role"].ToString() != "Tutor")
            {
                Response.Redirect("Login.aspx");
            }

            if (!IsPostBack)
            {
                LoadAnnouncements();
            }
        }

        private void LoadAnnouncements()
        {
            using (SqlConnection con = new SqlConnection(conStr))
            {
                string query = @"SELECT 
                                    a.Title,
                                    a.Message,
                                    t.Full_Name,
                                    a.Posted_Date
                                FROM Announcement a
                                INNER JOIN Tutor t ON a.Tutor_Id = t.Tutor_Id
                                ORDER BY a.Posted_Date DESC";

                SqlDataAdapter da = new SqlDataAdapter(query, con);
                DataTable dt = new DataTable();
                da.Fill(dt);

                rptAnnouncements.DataSource = dt;
                rptAnnouncements.DataBind();

                if (dt.Rows.Count == 0)
                {
                    lblMessage.ForeColor = System.Drawing.Color.Red;
                    lblMessage.Text = "No announcements available.";
                }
                else
                {
                    lblMessage.ForeColor = System.Drawing.Color.Green;
                    lblMessage.Text = dt.Rows.Count + " announcement(s) available.";
                }
            }
        }
    }
}