using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI.WebControls;

namespace moproff
{
    public partial class ViewUsers : System.Web.UI.Page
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
                LoadUsers("");
            }
        }

        private void LoadUsers(string keyword)
        {
            using (SqlConnection con = new SqlConnection(conStr))
            {
                string query = @"SELECT 
                                    s.Student_Id AS User_Id,
                                    s.Full_Name,
                                    s.Email,
                                    s.Phone,
                                    d.District_Name,
                                    s.Registration_Date,
                                    s.Is_Frozen,
                                    'Student' AS UserType
                                FROM Student s
                                INNER JOIN District d ON s.District_Id = d.District_Id
                                WHERE (@Keyword = ''
                                       OR s.Full_Name LIKE @SearchKeyword
                                       OR s.Email LIKE @SearchKeyword
                                       OR s.Phone LIKE @SearchKeyword
                                       OR d.District_Name LIKE @SearchKeyword
                                       OR 'Student' LIKE @SearchKeyword)

                                UNION ALL

                                SELECT 
                                    t.Tutor_Id AS User_Id,
                                    t.Full_Name,
                                    t.Email,
                                    t.Phone,
                                    d.District_Name,
                                    t.Registration_Date,
                                    t.Is_Frozen,
                                    'Tutor' AS UserType
                                FROM Tutor t
                                INNER JOIN District d ON t.District_Id = d.District_Id
                                WHERE (@Keyword = ''
                                       OR t.Full_Name LIKE @SearchKeyword
                                       OR t.Email LIKE @SearchKeyword
                                       OR t.Phone LIKE @SearchKeyword
                                       OR d.District_Name LIKE @SearchKeyword
                                       OR 'Tutor' LIKE @SearchKeyword)

                                ORDER BY UserType, Full_Name";

                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@Keyword", keyword);
                cmd.Parameters.AddWithValue("@SearchKeyword", "%" + keyword + "%");

                SqlDataAdapter da = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                da.Fill(dt);

                rptUsers.DataSource = dt;
                rptUsers.DataBind();

                if (dt.Rows.Count == 0)
                {
                    lblMessage.ForeColor = System.Drawing.Color.Red;

                    if (keyword == "")
                    {
                        lblMessage.Text = "No users found.";
                    }
                    else
                    {
                        lblMessage.Text = "No users found for: " + keyword;
                    }
                }
                else
                {
                    lblMessage.ForeColor = System.Drawing.Color.Green;

                    if (keyword == "")
                    {
                        lblMessage.Text = dt.Rows.Count + " user(s) found.";
                    }
                    else
                    {
                        lblMessage.Text = dt.Rows.Count + " user(s) found for: " + keyword;
                    }
                }
            }
        }

        protected void btnSearch_Click(object sender, EventArgs e)
        {
            string keyword = txtSearch.Text.Trim();
            LoadUsers(keyword);
        }

        protected void btnShowAll_Click(object sender, EventArgs e)
        {
            txtSearch.Text = "";
            LoadUsers("");
        }

        protected void rptUsers_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            string[] values = e.CommandArgument.ToString().Split('|');

            if (values.Length != 2)
            {
                ShowMessage("Invalid user selected.", false);
                return;
            }

            string userType = values[0];
            int userId = Convert.ToInt32(values[1]);

            if (e.CommandName == "FreezeUser")
            {
                UpdateFreezeStatus(userType, userId, true);
                ShowMessage(userType + " account frozen successfully.", true);
            }
            else if (e.CommandName == "UnfreezeUser")
            {
                UpdateFreezeStatus(userType, userId, false);
                ShowMessage(userType + " account unfrozen successfully.", true);
            }

            LoadUsers(txtSearch.Text.Trim());
        }

        private void UpdateFreezeStatus(string userType, int userId, bool isFrozen)
        {
            string tableName = "";
            string idColumnName = "";

            if (userType == "Student")
            {
                tableName = "Student";
                idColumnName = "Student_Id";
            }
            else if (userType == "Tutor")
            {
                tableName = "Tutor";
                idColumnName = "Tutor_Id";
            }
            else
            {
                return;
            }

            using (SqlConnection con = new SqlConnection(conStr))
            {
                string query = "UPDATE " + tableName +
                               " SET Is_Frozen = @IsFrozen" +
                               " WHERE " + idColumnName + " = @UserId";

                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@IsFrozen", isFrozen);
                cmd.Parameters.AddWithValue("@UserId", userId);

                con.Open();
                cmd.ExecuteNonQuery();
                con.Close();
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