using System;

namespace moproff
{
    public partial class moprofmaster : System.Web.UI.MasterPage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            phGuest.Visible = false;
            phStudent.Visible = false;
            phTutor.Visible = false;
            phAdmin.Visible = false;

            if (Session["Role"] == null)
            {
                phGuest.Visible = true;
            }
            else if (Session["Role"].ToString() == "Student")
            {
                phStudent.Visible = true;
            }
            else if (Session["Role"].ToString() == "Tutor")
            {
                phTutor.Visible = true;
            }
            else if (Session["Role"].ToString() == "Admin")
            {
                phAdmin.Visible = true;
            }
            else
            {
                phGuest.Visible = true;
            }
        }
    }
}