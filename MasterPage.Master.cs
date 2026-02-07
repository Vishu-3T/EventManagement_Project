using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace EventManagement_Project
{
    public partial class MasterPage : System.Web.UI.MasterPage
    {
        protected void Page_Load(object sender, EventArgs e)
        {

            
                if (Session["UserID"] != null)
                {
                btnLogout.Visible = Visible;
                navbarLink2.Visible = Visible;
                navbarLink3.Visible = Visible;
                navbarLink4.Visible = false;
                navbarLink5.Visible = false;
                navbarLink6.Visible = Visible;
                navbarLink7.Visible = Visible;
                navbarLink8.Visible = Visible;
                navbarLink9.Visible = Visible;

            }
            

        }

        protected void btnLogout_Click(object sender, EventArgs e)
        {
            try
            {

                Session.Clear();
                Session.Abandon();
            }
            catch (Exception ex)
            {

                Response.Write($"<script>console.error('Error: {ex.Message.Replace("'", "\\'")}');</script>");
            }
            finally
            {

                Response.Write("<script>console.log('Session destroyed');</script>");
                ScriptManager.RegisterStartupScript(this, this.GetType(), "alert",
                      "Swal.fire('Success!', 'You have logged out successfully!', 'success');", true);


                Response.Redirect("HomePage.aspx", false);
                HttpContext.Current.ApplicationInstance.CompleteRequest();
            }
        }
    }
}