using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Text.RegularExpressions;
using System.Data.SqlClient;

namespace EventManagement_Project
{
    public partial class RegisterPage : System.Web.UI.Page
    {
        SqlConnection cos = new SqlConnection(@"Data Source=DELL\SQLEXPRESS;Initial Catalog=Events;Integrated Security=True");
        SqlCommand cmd, cmd1;
        SqlDataReader dr;
        int id = 0;
        private string string_id = "";

        protected void Page_Load(object sender, EventArgs e)
        {
            ValidationSettings.UnobtrusiveValidationMode = UnobtrusiveValidationMode.None;
        }

        protected void regbtn_Click(object sender, EventArgs e)
        {
            cos.Open();
           
            string f_name = fname.Text;
            string addr = address.Text;
            string e_mail = email.Text;
            //string cont = contact.Text;
            
            string cont = contact.Text.Trim();
            string pass = password.Text;
            // Validate the phone number (only numeric characters allowed)
            if (System.Text.RegularExpressions.Regex.IsMatch(cont, @"^\d+$"))
            {
                // Store or process the phone number
                Response.Write($"Phone number is valid: {cont}");
            }
            else
            {
                // Handle invalid phone number
                Response.Write("Invalid phone number. Please enter numeric values only.");
            }

            //auto increment
            cmd1 = new SqlCommand("select max(id) from Register ", cos);
            dr = cmd1.ExecuteReader();
            if (dr.Read()  && dr[0] != DBNull.Value)
            {
                string_id = dr[0].ToString();
                if(string_id=="")
                {
                    id = 1;
                }
                else
                {
                  id=  Convert.ToInt32(string_id) + 1;
                }
            }
            dr.Close();
            cmd1.Dispose();
           

             cmd = new SqlCommand("insert into Register values( "+ id +",'" + f_name + "','" + addr + "','" + e_mail + "','" + cont + "','"+ pass+"')", cos);
           
            cmd.ExecuteNonQuery();
            
            fname.Text = "";
            address.Text = "";
            email.Text = "";
            contact.Text = "";
            password.Text = "";

            cos.Close();
            ScriptManager.RegisterStartupScript(this, this.GetType(), "alert",
                       "Swal.fire('Success!', 'Your data is saved successfully!', 'success');", true);
            Response.Redirect("LoginPage.aspx");
            
        }

      
    }
}