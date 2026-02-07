using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;


namespace EventManagement_Project
{
    public partial class Profile : System.Web.UI.Page
    {
        SqlConnection con = new SqlConnection(@"Data Source=DELL\SQLEXPRESS;Initial Catalog=Events;Integrated Security=True");
        SqlCommand cmd;
      
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["UserID"] != null)
            {
                Response.Write($"<script>console.log('UserID of profile: {Session["UserID"]}');</script>");

                if (!IsPostBack)
                {
                    BindData();
                }
            }
            else
            {
                // Redirect if session is missing
                Response.Redirect("LoginPage.aspx");
            }

        }
        private void BindData()
        {

            int userId = 0;

            // Validate and retrieve the UserID from the session
            if (int.TryParse(Session["UserID"]?.ToString(), out userId))
            {
                try
                {
                    con.Open();

                    // Use parameterized query to avoid SQL injection
                    string query = "SELECT id, fName, adds, email, contact FROM Register WHERE id = @UserID";
                    SqlCommand cmd = new SqlCommand(query, con);
                    cmd.Parameters.AddWithValue("@UserID", userId);

                    SqlDataAdapter da = new SqlDataAdapter(cmd);
                    DataTable dt = new DataTable();
                    da.Fill(dt);

                    // Bind data to the repeater
                    rptUserDetails.DataSource = dt;
                    rptUserDetails.DataBind();
                }
                catch (Exception ex)
                {
                    Response.Write($"<script>console.error('Error: {ex.Message}');</script>");
                }
                finally
                {
                    con.Close();
                }
            }
        }

        protected void rptUserDetails_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            int userId = 0;

            // Validate and retrieve the UserID from the session
            if (int.TryParse(Session["UserID"]?.ToString(), out userId))
            {
                try
                {
                    con.Open();
                    Response.Write($"<script>console.log('entered into edit profile with id: {Session["UserID"]}');</script>");

                    // Retrieve user details
                    string query = "SELECT id, fName, adds, email, contact FROM Register WHERE id = @UserID";
                    SqlCommand cmd = new SqlCommand(query, con);
                    cmd.Parameters.AddWithValue("@UserID", userId);

                    SqlDataReader dr = cmd.ExecuteReader();

                    if (dr.Read())
                    {
                        id.Text = dr["id"].ToString();
                        name.Text = dr["fName"].ToString();
                        address.Text = dr["adds"].ToString();
                        email.Text = dr["email"].ToString();
                        contact.Text = dr["contact"].ToString();
                        //password.Text = dr["pass"].ToString();
                    }
                    dr.Close();
                }
                catch (Exception ex)
                {
                    Response.Write($"<script>console.error('Error: {ex.Message}');</script>");
                }
                finally
                {
                    ScriptManager.RegisterStartupScript(this, GetType(), "ShowModal", "showEditModal();", true);

                    con.Close();
                }

            }
        }

        protected void btnProfile_Click(object sender, EventArgs e)
        {

            int userId;
            if (int.TryParse(Session["UserID"]?.ToString(), out userId))
            {
                try
                {
                    // Ensure the connection is open
                    using (SqlConnection con = new SqlConnection(@"Data Source=DELL\SQLEXPRESS;Initial Catalog=Events;Integrated Security=True"))
                    {
                        con.Open();

                        // Fetch updated data from input fields
                        string names = name.Text;
                        string addr = address.Text;
                        string emails = email.Text;
                        string contacts = contact.Text;
                        //string passwords = password.Text;

                        // Use parameterized query to prevent SQL injection
                        string query = @"UPDATE Register 
                             SET fName = @Name, adds = @Address, email = @Email, contact = @Contact
                             WHERE id = @UserID";

                        SqlCommand cmds = new SqlCommand(query, con);

                        // Add parameters to query
                        cmds.Parameters.AddWithValue("@UserID", userId);
                        cmds.Parameters.AddWithValue("@Name", names);
                        cmds.Parameters.AddWithValue("@Address", addr);
                        cmds.Parameters.AddWithValue("@Email", emails);
                        cmds.Parameters.AddWithValue("@Contact", contacts);
                        //cmds.Parameters.AddWithValue("@Password", passwords);
                       

                        // Execute the update
                        int rowsAffected = cmds.ExecuteNonQuery();

                        if (rowsAffected > 0)
                        {

                            ScriptManager.RegisterStartupScript(this, this.GetType(), "alert",
                          "Swal.fire('Success!', 'Your Profile is Updated successfully!', 'success');", true);
                            BindData();
                        }
                        else
                        {
                            Response.Write("<script>alert('Update Failed');</script>");
                        }
                      

                    }
                }
                catch (Exception ex)
                {
                    Response.Write($"<script>console.error('Error: {ex.Message}');</script>");
                }
                finally
                {

                    con.Close();
                }
            }
        }

      
    }
}