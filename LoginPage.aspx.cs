using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;

namespace EventManagement_Project
{
    public partial class LoginPage : System.Web.UI.Page
    {
        SqlConnection log = new SqlConnection(@"Data Source=DELL\SQLEXPRESS;Initial Catalog=Events;Integrated Security=True");
        SqlDataReader dr,dr1,dr2;
        SqlCommand cmd,cmd1,cmd2;
        protected void Page_Load(object sender, EventArgs e)
        {
            
        }
       

        protected void Button1_Click(object sender, EventArgs e)
        {
            
            log.Open();

            string mail = logEmail.Text.Trim();
            string passs = logPass.Text.Trim();

         cmd = new SqlCommand("select * from AdminInfo where email='"+mail+"' and pass='"+passs+"'",log);
            dr = cmd.ExecuteReader();
            if (dr.Read())
            {
               Session["Email"] = dr["email"].ToString();

             
                ScriptManager.RegisterStartupScript(this, this.GetType(), "alert",
                         "Swal.fire({ title: 'Login Successful', text: 'Welcome! Admin', icon: 'success', confirmButtonText: 'OK' }).then((result) => { if (result.isConfirmed) { window.location.href = 'AllCustomers.aspx'; } });", true);                    //redirect admin home

            }
            else 
            {
                dr.Close();
                cmd.Dispose();
                cmd1 = new SqlCommand("select * from Register where email='" + mail + "' and pass='" + passs + "'", log);
                dr1 = cmd1.ExecuteReader();
                if (dr1.Read())
                {
                    Session["UserID"] = dr1["id"].ToString(); // Storing User ID
                    Session["UserName"] = dr1["fName"].ToString();
                    string Username = dr1["fName"].ToString();
                    ScriptManager.RegisterStartupScript(this, this.GetType(), "alert",
          $"Swal.fire({{ title: 'Login Successful', text: 'Welcome, {Username}!', icon: 'success', confirmButtonText: 'OK' }}).then((result) => {{ if (result.isConfirmed) {{ window.location.href = 'Profile.aspx'; }} }});", true);
                }
                else
                {
                    dr1.Close();
                    cmd1.Dispose();
                    cmd2 = new SqlCommand("select * from Organizer where Email='" + mail + "' and Pass='" + passs + "'", log);
                    dr2=cmd2.ExecuteReader();

                    if (dr2.Read())
                    {
                        Session["orgID"] = dr2["id"].ToString(); // Storing org ID
                        string organizerName = dr2["Name"].ToString();
                        ScriptManager.RegisterStartupScript(this, this.GetType(), "alert",
          $"Swal.fire({{ title: 'Login Successful', text: 'Welcome, {organizerName}!', icon: 'success', confirmButtonText: 'OK' }}).then((result) => {{ if (result.isConfirmed) {{ window.location.href = 'Customers.aspx'; }} }});", true);
                    }
                    else
                    {
                        ScriptManager.RegisterStartupScript(this, this.GetType(), "alert",
                                "Swal.fire('Error!', 'Login Failed. Please try again!', 'error');", true);
                    }

                    dr2.Close();
                    cmd2.Dispose();
                }
            }
            dr.Close();
            log.Close();

        }
    }
}