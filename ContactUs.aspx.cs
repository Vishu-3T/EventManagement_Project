using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.Data;

namespace EventManagement_Project
{
    public partial class ContactUs : System.Web.UI.Page
    {
        SqlConnection cos = new SqlConnection(@"Data Source=DELL\SQLEXPRESS;Initial Catalog=Events;Integrated Security=True");
        SqlCommand cmd;
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnSubmit_Click(object sender, EventArgs e)
        {
            cos.Open();
            string names = txtName.Text;
            string mail = txtEmail.Text;
            string msg = txtMessage.Text;
            cmd = new SqlCommand("INSERT INTO ContactMessages (Name, Email, Message) VALUES (@Name, @Email, @Message)", cos);
            cmd.Parameters.AddWithValue("@Name", names);
            cmd.Parameters.AddWithValue("@Email", mail);
            cmd.Parameters.AddWithValue("@Message", msg);

            cmd.ExecuteNonQuery();
            txtName.Text = "";
            txtEmail.Text = "";
            txtMessage.Text = "";

            cos.Close();

            // Success Alert
            ScriptManager.RegisterStartupScript(this, this.GetType(), "alert",
                "Swal.fire('Success!', 'Your message has been submitted successfully!', 'success');", true);



        }
    }
}