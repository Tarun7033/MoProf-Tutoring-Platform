using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;

namespace moproff
{
    public partial class ViewTutors : System.Web.UI.Page
    {
        string conStr = ConfigurationManager.ConnectionStrings["MoProfConnectionString"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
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
                                    t.Full_Name,
                                    t.Email,
                                    t.Phone,
                                    t.Qualification,
                                    t.Skills,
                                    t.Experience_Years,
                                    d.District_Name,
                                    t.Availability_Status,
                                    t.Registration_Date
                                FROM Tutor t
                                INNER JOIN District d ON t.District_Id = d.District_Id
                                WHERE t.Availability_Status = 'Available'
                                AND t.Approval_Status = 'Approved'
                                ORDER BY t.Registration_Date DESC";

                SqlDataAdapter da = new SqlDataAdapter(query, con);
                DataTable dt = new DataTable();
                da.Fill(dt);

                rptTutors.DataSource = dt;
                rptTutors.DataBind();

                lblMessage.ForeColor = System.Drawing.Color.Green;
                lblMessage.Text = dt.Rows.Count + " tutor(s) available.";
            }
        }

        protected void btnSearchTutor_Click(object sender, EventArgs e)
        {
            Page.Validate("TutorSearch");

            if (!Page.IsValid)
            {
                return;
            }

            string keyword = txtSearchTutor.Text.Trim();

            using (SqlConnection con = new SqlConnection(conStr))
            {
                string query = @"SELECT 
                                    t.Full_Name,
                                    t.Email,
                                    t.Phone,
                                    t.Qualification,
                                    t.Skills,
                                    t.Experience_Years,
                                    d.District_Name,
                                    t.Availability_Status,
                                    t.Registration_Date
                                FROM Tutor t
                                INNER JOIN District d ON t.District_Id = d.District_Id
                                WHERE t.Availability_Status = 'Available'
                                AND t.Approval_Status = 'Approved'
                                AND t.Full_Name LIKE @Keyword
                                ORDER BY t.Registration_Date DESC";

                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@Keyword", "%" + keyword + "%");

                SqlDataAdapter da = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                da.Fill(dt);

                rptTutors.DataSource = dt;
                rptTutors.DataBind();

                if (dt.Rows.Count == 0)
                {
                    lblMessage.ForeColor = System.Drawing.Color.Red;
                    lblMessage.Text = "No tutor found for: " + keyword;
                }
                else
                {
                    lblMessage.ForeColor = System.Drawing.Color.Green;
                    lblMessage.Text = dt.Rows.Count + " tutor(s) found for: " + keyword;
                }
            }
        }

        protected void btnShowAll_Click(object sender, EventArgs e)
        {
            txtSearchTutor.Text = "";
            LoadTutors();
        }
    }
}