using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;
using System.Net.Mail;


namespace EventManagement_Project
{
    public partial class Forgot : System.Web.UI.Page
    {
        SqlConnection con = new SqlConnection(@"Data Source=DELL\SQLEXPRESS;Initial Catalog=Events;Integrated Security=True");
        SqlCommand cmd;
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnReset_Click(object sender, EventArgs e)
        {
            string userEmail = txtEmail.Text.Trim();
            string newPassword = txtNewPassword.Text.Trim();
            string confirmPassword = txtConfirmPassword.Text.Trim();

            // Check if passwords match
            if (newPassword != confirmPassword)
            {
                lblMessage.Text = "Passwords do not match!";
                return;
            }

            // Ensure the password meets complexity requirements (optional)
            if (newPassword.Length < 8)
            {
                lblMessage.Text = "Password must be at least 8 characters long.";
                return;
            }

            // Database connection and update process
            using (SqlConnection con = new SqlConnection(@"Data Source=DELL\SQLEXPRESS;Initial Catalog=Events;Integrated Security=True"))
            {
                con.Open();

                // Check if the email exists
                string checkQuery = "SELECT id FROM Register WHERE email = @Email";
                using (SqlCommand checkCmd = new SqlCommand(checkQuery, con))
                {
                    checkCmd.Parameters.AddWithValue("@Email", userEmail);
                    object userId = checkCmd.ExecuteScalar();

                    if (userId == null)
                    {
                        lblMessage.Text = "Email not found!";
                        return;
                    }
                }

                string updateQuery = "UPDATE Register SET pass = @Password WHERE email = @Email";
                using (SqlCommand updateCmd = new SqlCommand(updateQuery, con))
                {
                    updateCmd.Parameters.AddWithValue("@Password", newPassword);
                    updateCmd.Parameters.AddWithValue("@Email", userEmail);
                    int rowsAffected = updateCmd.ExecuteNonQuery();

                    if (rowsAffected > 0)
                    {
                 
                        ScriptManager.RegisterStartupScript(this, this.GetType(), "alert",
                            "Swal.fire('Success!', 'Password updated successfully.', 'success');", true);
                        txtEmail.Text = "";
                        txtNewPassword.Text = "";
                        txtConfirmPassword.Text = "";
                    }
                    else
                    {
                        lblMessage.Text = "Error updating password. Please try again.";
                    }
                }
            }
            }

       

    }
}