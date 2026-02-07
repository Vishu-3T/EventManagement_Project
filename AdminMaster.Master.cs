using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace EventManagement_Project
{
    public partial class AdminMaster : System.Web.UI.MasterPage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["Email"] != null)
            {
                string mail = Session["Email"].ToString();
                Response.Write("<script>console.log('Admin Email: " + mail + "');</script>");
                btnLogout.Visible = Visible;

            }
        }

        protected void btnLogout_Click(object sender, EventArgs e)
        {
            try
            {

                Session.Clear();
                Session.Abandon();
                Response.Write("<script>console.log('Session destroyed');</script>");
                ScriptManager.RegisterStartupScript(this, this.GetType(), "alert",
                      "Swal.fire('Success!', 'You have logged out successfully!', 'success');", true);
            }
            catch (Exception ex)
            {

                Response.Write($"<script>console.error('Error: {ex.Message.Replace("'", "\\'")}');</script>");
            }
            finally
            {


                Response.Write("<script>console.log('session clear here');</script>");


                Response.Redirect("HomePage.aspx", false);
                HttpContext.Current.ApplicationInstance.CompleteRequest();
            }
        }
    }
}