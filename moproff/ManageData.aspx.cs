using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI.WebControls;

namespace moproff
{
    public partial class ManageData : System.Web.UI.Page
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
                LoadCategories();
                LoadGrades();
                LoadDistricts();
            }
        }

        private void LoadCategories()
        {
            using (SqlConnection con = new SqlConnection(conStr))
            {
                string query = "SELECT Category_Id, Category_Name FROM Category ORDER BY Category_Name";

                SqlDataAdapter da = new SqlDataAdapter(query, con);
                DataTable dt = new DataTable();
                da.Fill(dt);

                ddlCategory.DataSource = dt;
                ddlCategory.DataTextField = "Category_Name";
                ddlCategory.DataValueField = "Category_Id";
                ddlCategory.DataBind();

                ddlCategory.Items.Insert(0, new ListItem("-- Select Category --", "0"));
            }
        }

        private void LoadGrades()
        {
            using (SqlConnection con = new SqlConnection(conStr))
            {
                string query = "SELECT Grade_Id, Grade_Name FROM Grade ORDER BY Grade_Name";

                SqlDataAdapter da = new SqlDataAdapter(query, con);
                DataTable dt = new DataTable();
                da.Fill(dt);

                ddlGrade.DataSource = dt;
                ddlGrade.DataTextField = "Grade_Name";
                ddlGrade.DataValueField = "Grade_Id";
                ddlGrade.DataBind();

                ddlGrade.Items.Insert(0, new ListItem("-- Select Grade --", "0"));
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

        protected void ddlCategory_SelectedIndexChanged(object sender, EventArgs e)
        {
            if (ddlCategory.SelectedValue != "0")
            {
                txtUpdateCategory.Text = ddlCategory.SelectedItem.Text;
            }
            else
            {
                txtUpdateCategory.Text = "";
            }
        }

        protected void ddlGrade_SelectedIndexChanged(object sender, EventArgs e)
        {
            if (ddlGrade.SelectedValue != "0")
            {
                txtUpdateGrade.Text = ddlGrade.SelectedItem.Text;
            }
            else
            {
                txtUpdateGrade.Text = "";
            }
        }

        protected void ddlDistrict_SelectedIndexChanged(object sender, EventArgs e)
        {
            if (ddlDistrict.SelectedValue != "0")
            {
                txtUpdateDistrict.Text = ddlDistrict.SelectedItem.Text;
            }
            else
            {
                txtUpdateDistrict.Text = "";
            }
        }

        protected void btnAddCategory_Click(object sender, EventArgs e)
        {
            Page.Validate("AddCategory");

            if (!Page.IsValid)
            {
                return;
            }

            string categoryName = txtNewCategory.Text.Trim();

            if (NameExists("Category", "Category_Name", categoryName))
            {
                ShowMessage("Category already exists.", false);
                return;
            }

            AddRecord("Category", "Category_Name", categoryName);

            txtNewCategory.Text = "";
            LoadCategories();

            ShowMessage("Category added successfully.", true);
        }

        protected void btnUpdateCategory_Click(object sender, EventArgs e)
        {
            Page.Validate("UpdateCategory");

            if (!Page.IsValid)
            {
                return;
            }

            if (ddlCategory.SelectedValue == "0")
            {
                ShowMessage("Please select a category to update.", false);
                return;
            }

            string categoryName = txtUpdateCategory.Text.Trim();
            int categoryId = Convert.ToInt32(ddlCategory.SelectedValue);

            if (NameExistsForAnotherId("Category", "Category_Id", "Category_Name", categoryName, categoryId))
            {
                ShowMessage("Another category already has this name.", false);
                return;
            }

            UpdateRecord("Category", "Category_Id", "Category_Name", categoryId, categoryName);

            txtUpdateCategory.Text = "";
            LoadCategories();

            ShowMessage("Category updated successfully.", true);
        }

        protected void btnAddGrade_Click(object sender, EventArgs e)
        {
            Page.Validate("AddGrade");

            if (!Page.IsValid)
            {
                return;
            }

            string gradeName = txtNewGrade.Text.Trim();

            if (NameExists("Grade", "Grade_Name", gradeName))
            {
                ShowMessage("Grade already exists.", false);
                return;
            }

            AddRecord("Grade", "Grade_Name", gradeName);

            txtNewGrade.Text = "";
            LoadGrades();

            ShowMessage("Grade added successfully.", true);
        }

        protected void btnUpdateGrade_Click(object sender, EventArgs e)
        {
            Page.Validate("UpdateGrade");

            if (!Page.IsValid)
            {
                return;
            }

            if (ddlGrade.SelectedValue == "0")
            {
                ShowMessage("Please select a grade to update.", false);
                return;
            }

            string gradeName = txtUpdateGrade.Text.Trim();
            int gradeId = Convert.ToInt32(ddlGrade.SelectedValue);

            if (NameExistsForAnotherId("Grade", "Grade_Id", "Grade_Name", gradeName, gradeId))
            {
                ShowMessage("Another grade already has this name.", false);
                return;
            }

            UpdateRecord("Grade", "Grade_Id", "Grade_Name", gradeId, gradeName);

            txtUpdateGrade.Text = "";
            LoadGrades();

            ShowMessage("Grade updated successfully.", true);
        }

        protected void btnAddDistrict_Click(object sender, EventArgs e)
        {
            Page.Validate("AddDistrict");

            if (!Page.IsValid)
            {
                return;
            }

            string districtName = txtNewDistrict.Text.Trim();

            if (NameExists("District", "District_Name", districtName))
            {
                ShowMessage("District already exists.", false);
                return;
            }

            AddRecord("District", "District_Name", districtName);

            txtNewDistrict.Text = "";
            LoadDistricts();

            ShowMessage("District added successfully.", true);
        }

        protected void btnUpdateDistrict_Click(object sender, EventArgs e)
        {
            Page.Validate("UpdateDistrict");

            if (!Page.IsValid)
            {
                return;
            }

            if (ddlDistrict.SelectedValue == "0")
            {
                ShowMessage("Please select a district to update.", false);
                return;
            }

            string districtName = txtUpdateDistrict.Text.Trim();
            int districtId = Convert.ToInt32(ddlDistrict.SelectedValue);

            if (NameExistsForAnotherId("District", "District_Id", "District_Name", districtName, districtId))
            {
                ShowMessage("Another district already has this name.", false);
                return;
            }

            UpdateRecord("District", "District_Id", "District_Name", districtId, districtName);

            txtUpdateDistrict.Text = "";
            LoadDistricts();

            ShowMessage("District updated successfully.", true);
        }

        protected void btnDeleteCategory_Click(object sender, EventArgs e)
        {
            if (ddlCategory.SelectedValue == "0")
            {
                ShowMessage("Please select a category to delete.", false);
                return;
            }

            int categoryId = Convert.ToInt32(ddlCategory.SelectedValue);

            if (RecordIsUsed("Subject", "Category_Id", categoryId))
            {
                ShowMessage("This category cannot be deleted because it is already used by subjects.", false);
                return;
            }

            DeleteRecord("Category", "Category_Id", categoryId);

            txtUpdateCategory.Text = "";
            LoadCategories();

            ShowMessage("Category deleted successfully.", true);
        }

        protected void btnDeleteGrade_Click(object sender, EventArgs e)
        {
            if (ddlGrade.SelectedValue == "0")
            {
                ShowMessage("Please select a grade to delete.", false);
                return;
            }

            int gradeId = Convert.ToInt32(ddlGrade.SelectedValue);

            if (RecordIsUsed("Subject", "Grade_Id", gradeId))
            {
                ShowMessage("This grade cannot be deleted because it is already used by subjects.", false);
                return;
            }

            if (RecordIsUsed("Student", "Grade_Id", gradeId))
            {
                ShowMessage("This grade cannot be deleted because it is already used by students.", false);
                return;
            }

            DeleteRecord("Grade", "Grade_Id", gradeId);

            txtUpdateGrade.Text = "";
            LoadGrades();

            ShowMessage("Grade deleted successfully.", true);
        }

        protected void btnDeleteDistrict_Click(object sender, EventArgs e)
        {
            if (ddlDistrict.SelectedValue == "0")
            {
                ShowMessage("Please select a district to delete.", false);
                return;
            }

            int districtId = Convert.ToInt32(ddlDistrict.SelectedValue);

            if (RecordIsUsed("Subject", "District_Id", districtId))
            {
                ShowMessage("This district cannot be deleted because it is already used by subjects.", false);
                return;
            }

            if (RecordIsUsed("Student", "District_Id", districtId))
            {
                ShowMessage("This district cannot be deleted because it is already used by students.", false);
                return;
            }

            if (RecordIsUsed("Tutor", "District_Id", districtId))
            {
                ShowMessage("This district cannot be deleted because it is already used by tutors.", false);
                return;
            }

            DeleteRecord("District", "District_Id", districtId);

            txtUpdateDistrict.Text = "";
            LoadDistricts();

            ShowMessage("District deleted successfully.", true);
        }

        private bool NameExists(string tableName, string columnName, string value)
        {
            using (SqlConnection con = new SqlConnection(conStr))
            {
                string query = "SELECT COUNT(*) FROM " + tableName + " WHERE " + columnName + " = @Value";

                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@Value", value);

                con.Open();

                int count = Convert.ToInt32(cmd.ExecuteScalar());

                con.Close();

                return count > 0;
            }
        }

        private bool NameExistsForAnotherId(string tableName, string idColumnName, string nameColumnName, string value, int id)
        {
            using (SqlConnection con = new SqlConnection(conStr))
            {
                string query = "SELECT COUNT(*) FROM " + tableName +
                               " WHERE " + nameColumnName + " = @Value" +
                               " AND " + idColumnName + " <> @Id";

                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@Value", value);
                cmd.Parameters.AddWithValue("@Id", id);

                con.Open();

                int count = Convert.ToInt32(cmd.ExecuteScalar());

                con.Close();

                return count > 0;
            }
        }

        private bool RecordIsUsed(string tableName, string columnName, int id)
        {
            using (SqlConnection con = new SqlConnection(conStr))
            {
                string query = "SELECT COUNT(*) FROM " + tableName + " WHERE " + columnName + " = @Id";

                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@Id", id);

                con.Open();

                int count = Convert.ToInt32(cmd.ExecuteScalar());

                con.Close();

                return count > 0;
            }
        }

        private void AddRecord(string tableName, string columnName, string value)
        {
            using (SqlConnection con = new SqlConnection(conStr))
            {
                string query = "INSERT INTO " + tableName + " (" + columnName + ") VALUES (@Value)";

                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@Value", value);

                con.Open();
                cmd.ExecuteNonQuery();
                con.Close();
            }
        }

        private void UpdateRecord(string tableName, string idColumnName, string columnName, int id, string value)
        {
            using (SqlConnection con = new SqlConnection(conStr))
            {
                string query = "UPDATE " + tableName +
                               " SET " + columnName + " = @Value" +
                               " WHERE " + idColumnName + " = @Id";

                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@Value", value);
                cmd.Parameters.AddWithValue("@Id", id);

                con.Open();
                cmd.ExecuteNonQuery();
                con.Close();
            }
        }

        private void DeleteRecord(string tableName, string idColumnName, int id)
        {
            using (SqlConnection con = new SqlConnection(conStr))
            {
                string query = "DELETE FROM " + tableName + " WHERE " + idColumnName + " = @Id";

                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@Id", id);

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