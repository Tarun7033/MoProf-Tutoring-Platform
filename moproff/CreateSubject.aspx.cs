using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;

namespace moproff
{
    public partial class CreateSubject : System.Web.UI.Page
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
                LoadCategories();
                LoadDistricts();
                LoadGrades();
            }
        }

        private void LoadCategories()
        {
            using (SqlConnection con = new SqlConnection(conStr))
            {
                string query = "SELECT Category_Id, Category_Name FROM Category";
                SqlDataAdapter da = new SqlDataAdapter(query, con);
                DataTable dt = new DataTable();
                da.Fill(dt);

                ddlCategory.DataSource = dt;
                ddlCategory.DataTextField = "Category_Name";
                ddlCategory.DataValueField = "Category_Id";
                ddlCategory.DataBind();

                ddlCategory.Items.Insert(0, "-- Select Category --");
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

                ddlDistrict.Items.Insert(0, "-- Select District --");
            }
        }

        private void LoadGrades()
        {
            using (SqlConnection con = new SqlConnection(conStr))
            {
                string query = "SELECT Grade_Id, Grade_Name FROM Grade";
                SqlDataAdapter da = new SqlDataAdapter(query, con);
                DataTable dt = new DataTable();
                da.Fill(dt);

                ddlGrade.DataSource = dt;
                ddlGrade.DataTextField = "Grade_Name";
                ddlGrade.DataValueField = "Grade_Id";
                ddlGrade.DataBind();

                ddlGrade.Items.Insert(0, "-- Select Grade --");
            }
        }

        protected void btnCreateSubject_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid)
            {
                return;
            }

            decimal fees;

            if (!decimal.TryParse(txtFees.Text.Trim(), out fees))
            {
                lblMessage.ForeColor = System.Drawing.Color.Red;
                lblMessage.Text = "Fees must be a valid number.";
                return;
            }

            int tutorId = Convert.ToInt32(Session["UserId"]);

            using (SqlConnection con = new SqlConnection(conStr))
            {
                string query = @"INSERT INTO Subject 
                (Subject_Name, Fees, Schedule, Availability, Location, Teaching_Experience, Tutor_Id, Category_Id, District_Id, Grade_Id)
                VALUES
                (@SubjectName, @Fees, @Schedule, @Availability, @Location, @TeachingExperience, @TutorId, @CategoryId, @DistrictId, @GradeId)";

                SqlCommand cmd = new SqlCommand(query, con);

                cmd.Parameters.AddWithValue("@SubjectName", txtSubjectName.Text.Trim());
                cmd.Parameters.AddWithValue("@Fees", fees);
                cmd.Parameters.AddWithValue("@Schedule", txtSchedule.Text.Trim());
                cmd.Parameters.AddWithValue("@Availability", ddlAvailability.SelectedValue);
                cmd.Parameters.AddWithValue("@Location", txtLocation.Text.Trim());
                cmd.Parameters.AddWithValue("@TeachingExperience", txtTeachingExperience.Text.Trim());
                cmd.Parameters.AddWithValue("@TutorId", tutorId);
                cmd.Parameters.AddWithValue("@CategoryId", Convert.ToInt32(ddlCategory.SelectedValue));
                cmd.Parameters.AddWithValue("@DistrictId", Convert.ToInt32(ddlDistrict.SelectedValue));
                cmd.Parameters.AddWithValue("@GradeId", Convert.ToInt32(ddlGrade.SelectedValue));

                con.Open();
                cmd.ExecuteNonQuery();
                con.Close();

                lblMessage.ForeColor = System.Drawing.Color.Green;
                lblMessage.Text = "Subject created successfully under your tutor account.";

                ClearForm();
            }
        }

        private void ClearForm()
        {
            txtSubjectName.Text = "";
            txtFees.Text = "";
            txtSchedule.Text = "";
            ddlAvailability.SelectedIndex = 0;
            txtLocation.Text = "";
            txtTeachingExperience.Text = "";
            ddlCategory.SelectedIndex = 0;
            ddlDistrict.SelectedIndex = 0;
            ddlGrade.SelectedIndex = 0;
        }
    }
}