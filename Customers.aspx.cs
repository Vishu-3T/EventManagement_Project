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
    public partial class Customers : System.Web.UI.Page
    {
        SqlConnection con = new SqlConnection(@"Data Source=DELL\SQLEXPRESS;Initial Catalog=Events;Integrated Security=True");

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadData();
            }
        }
        private void LoadData()
        {
            try
            {
                con.Open(); // Open connection before executing the command

                // Display data in GridView
                string query = "SELECT * FROM Register order by id asc";
                SqlDataAdapter da = new SqlDataAdapter(query, con);
                DataTable dt = new DataTable();
                da.Fill(dt);

                GridView1.DataSource = dt;
                GridView1.DataBind();
            }
            catch (Exception ex)
            {
                Response.Write("<script>alert('Error: " + ex.Message + "');</script>");
            }
            finally
            {
                con.Close(); // Always close the connection
            }
        }


        protected void GridView1_RowDeleting(object sender, GridViewDeleteEventArgs e)
        {
            try
            {
                int userId = Convert.ToInt32(GridView1.DataKeys[e.RowIndex].Value);

                DeleteCustomerById(userId);

                LoadData();
            }
            catch (Exception ex)
            {
                // Handle any errors
                ScriptManager.RegisterStartupScript(this, GetType(), "alert", $"Swal.fire('Error!', '{ex.Message.Replace("'", "\\'")}', 'error');", true);
            }
        }

        private void DeleteCustomerById(int userId)
        {
            string connectionString = @"Data Source=DELL\SQLEXPRESS;Initial Catalog=Events;Integrated Security=True";
            using (SqlConnection con = new SqlConnection(connectionString))
            {
                try
                {
                    con.Open();  // Open connection
                    string query = "DELETE FROM Register WHERE id = @Id";
                    SqlCommand cmd = new SqlCommand(query, con);
                    cmd.Parameters.AddWithValue("@Id", userId);
                    cmd.ExecuteNonQuery();  // Execute the delete query
                }
                catch (Exception ex)
                {
                    throw new Exception("Error while deleting record: " + ex.Message);
                }
            }
        }




    }
}