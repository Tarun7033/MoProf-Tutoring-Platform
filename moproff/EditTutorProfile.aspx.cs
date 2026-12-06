using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI.WebControls;

namespace moproff
{
    public partial class EditTutorProfile : System.Web.UI.Page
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
                LoadDistricts();
                LoadTutorProfile();
            }
        }

        private void LoadDistricts()
        {
            using (SqlConnection con = new SqlConnection(conStr))
            {
                string query = "SELECT District_Id, District_Name FROM District ORDER BY District_Name";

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

        private void LoadTutorProfile()
        {
            int tutorId = Convert.ToInt32(Session["UserId"]);

            using (SqlConnection con = new SqlConnection(conStr))
            {
                string query = @"SELECT 
                                    Full_Name,
                                    Email,
                                    Phone,
                                    Qualification,
                                    Skills,
                                    Experience_Years,
                                    District_Id
                                FROM Tutor
                                WHERE Tutor_Id = @TutorId";

                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@TutorId", tutorId);

                con.Open();

                SqlDataReader reader = cmd.ExecuteReader();

                if (reader.Read())
                {
                    txtFullName.Text = reader["Full_Name"].ToString();
                    txtEmail.Text = reader["Email"].ToString();
                    txtPhone.Text = reader["Phone"].ToString();
                    txtQualification.Text = reader["Qualification"].ToString();
                    txtSkills.Text = reader["Skills"].ToString();
                    txtExperienceYears.Text = reader["Experience_Years"].ToString();

                    string districtId = reader["District_Id"].ToString();

                    if (ddlDistrict.Items.FindByValue(districtId) != null)
                    {
                        ddlDistrict.SelectedValue = districtId;
                    }
                }

                reader.Close();
                con.Close();
            }
        }

        protected void btnUpdateProfile_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid)
            {
                return;
            }

            int tutorId = Convert.ToInt32(Session["UserId"]);
            string newEmail = txtEmail.Text.Trim();

            if (EmailAlreadyUsedByAnotherTutor(newEmail, tutorId))
            {
                lblMessage.ForeColor = System.Drawing.Color.Red;
                lblMessage.Text = "This email is already used by another tutor.";
                return;
            }

            using (SqlConnection con = new SqlConnection(conStr))
            {
                string query = @"UPDATE Tutor
                                 SET Full_Name = @FullName,
                                     Email = @Email,
                                     Phone = @Phone,
                                     Qualification = @Qualification,
                                     Skills = @Skills,
                                     Experience_Years = @ExperienceYears,
                                     District_Id = @DistrictId
                                 WHERE Tutor_Id = @TutorId";

                SqlCommand cmd = new SqlCommand(query, con);

                cmd.Parameters.AddWithValue("@FullName", txtFullName.Text.Trim());
                cmd.Parameters.AddWithValue("@Email", newEmail);
                cmd.Parameters.AddWithValue("@Phone", txtPhone.Text.Trim());
                cmd.Parameters.AddWithValue("@Qualification", txtQualification.Text.Trim());
                cmd.Parameters.AddWithValue("@Skills", txtSkills.Text.Trim());
                cmd.Parameters.AddWithValue("@ExperienceYears", Convert.ToInt32(txtExperienceYears.Text.Trim()));
                cmd.Parameters.AddWithValue("@DistrictId", Convert.ToInt32(ddlDistrict.SelectedValue));
                cmd.Parameters.AddWithValue("@TutorId", tutorId);

                con.Open();
                cmd.ExecuteNonQuery();
                con.Close();
            }

            Session["FullName"] = txtFullName.Text.Trim();

            lblMessage.ForeColor = System.Drawing.Color.Green;
            lblMessage.Text = "Tutor profile updated successfully. Use the updated email next time you login.";
        }

        private bool EmailAlreadyUsedByAnotherTutor(string email, int tutorId)
        {
            using (SqlConnection con = new SqlConnection(conStr))
            {
                string query = @"SELECT COUNT(*)
                                 FROM Tutor
                                 WHERE Email = @Email
                                 AND Tutor_Id <> @TutorId";

                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@Email", email);
                cmd.Parameters.AddWithValue("@TutorId", tutorId);

                con.Open();

                int count = Convert.ToInt32(cmd.ExecuteScalar());

                con.Close();

                return count > 0;
            }
        }
    }
}