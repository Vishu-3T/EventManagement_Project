using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.Data;
using System.Configuration;

namespace EventManagement_Project
{
    public partial class Organizer1 : System.Web.UI.Page
    {
        SqlConnection con = new SqlConnection(@"Data Source=DELL\SQLEXPRESS;Initial Catalog=Events;Integrated Security=True");
        SqlCommand  cmd,cmd1;
        SqlDataReader dr;
        int id = 0;
        private string string_id = "";

        protected void Page_Load(object sender, EventArgs e)
        {
           
                LoadData();

            if (Session["orgID"] != null)
            {
                string orgID = Session["orgID"].ToString();


                // Output session values to the browser console
                Response.Write("<script>console.log('orgID: " + orgID + "');</script>");

            }
        }

        private void LoadData()
        {
            try
            {
                con.Open(); // Open connection before executing the command

                // Display data in GridView
                string query = "SELECT * FROM Organizer order by id asc";
                SqlDataAdapter da = new SqlDataAdapter(query, con);
                DataTable dt = new DataTable();
                da.Fill(dt);

                gvOrganizers.DataSource = dt;
                gvOrganizers.DataBind();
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

        protected void btnAddOrganizer_Click(object sender, EventArgs e)
        {
            try
            {
                con.Open();

                string name = txtName.Text.Trim();
                string email = txtEmail.Text.Trim();
                string pass = txtPassword.Text.Trim();


                //cmd1 = new SqlCommand("select max(id) from Organizer ", con);
                //dr = cmd1.ExecuteReader();
                //if (dr.Read() && dr[0] != DBNull.Value)
                //{
                //    string_id = dr[0].ToString();
                //    if (string_id == "")
                //    {
                //        id = 1;
                //    }
                //    else
                //    {
                //        id = Convert.ToInt32(string_id) + 1;
                //    }
                //}
                //dr.Close();
                //cmd1.Dispose();
                cmd1 = new SqlCommand("SELECT ISNULL(MAX(id), 0) + 1 FROM Organizer", con);
                id = (int)cmd1.ExecuteScalar();

                // Insert Query
                string query = @"INSERT INTO Organizer (id,name, email, pass) 
                                 VALUES (@Id,@Name, @Email, @Pass)";

                using (SqlCommand cmd = new SqlCommand(query, con))
                {
                    cmd.Parameters.AddWithValue("@Id", id);
                    cmd.Parameters.AddWithValue("@Name", name);
                    cmd.Parameters.AddWithValue("@Email", email);
                    cmd.Parameters.AddWithValue("@Pass", pass);
                    cmd.ExecuteNonQuery();

                  
                }

                ScriptManager.RegisterStartupScript(this, this.GetType(), "alert",
                "Swal.fire('Success!', 'Organizer added successfully!', 'success').then(() => { window.location.href = '" + Request.Url.AbsoluteUri + "'; });", true);


                ClearForm(); 
                LoadData();  
            }
            catch (Exception ex)
            {
                // Error Message
                ScriptManager.RegisterStartupScript(this, this.GetType(), "alert",
                    $"Swal.fire('Error!', '{ex.Message.Replace("'", "\\'")}', 'error');", true);
            }
            finally
            {
                con.Close(); 
            }

        }

        private void ClearForm()
        {
            txtName.Text = "";
            txtEmail.Text = "";
            txtPassword.Text = "";
        }

        protected void gvOrganizers_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            Response.Write("<script>console.log('i click edit and delete: ');</script>");

          


            if (e.CommandName == "Edit")
            {
                int rowIndex = Convert.ToInt32(e.CommandArgument);
                GridViewRow row = gvOrganizers.Rows[rowIndex];
                Response.Write("<script>console.log('clicked on edit');</script>");

                Response.Write("<script>console.log('orgID: " + row + "');</script>");
                hiddenOrganizerId.Value = row.Cells[0].Text; 
                txtName.Text = row.Cells[1].Text;           
                txtEmail.Text = row.Cells[2].Text;          
                txtPassword.Text = row.Cells[3].Text;        

                // Open Bootstrap Modal
                ScriptManager.RegisterStartupScript(this, GetType(), "Popup", "$('#staticBackdrop').modal('show');", true);
            }
            else if (e.CommandName == "Delete")
            {
                Response.Write("<script>console.log('clicked on Delete');</script>");
                int id = Convert.ToInt32(e.CommandArgument);
                DeleteOrganizer(id);
            }
        }
        private void DeleteOrganizer(int id)
        {
            try
            {
                con.Open();
                string query = "DELETE FROM Organizer WHERE id = @Id";
                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@Id", id);
                cmd.ExecuteNonQuery();

                ScriptManager.RegisterStartupScript(this, GetType(), "alert", "Swal.fire('Deleted!', 'Organizer deleted successfully!', 'success');", true);
                LoadData();
            }
            catch (Exception ex)
            {
                ScriptManager.RegisterStartupScript(this, GetType(), "alert", $"Swal.fire('Error!', '{ex.Message.Replace("'", "\'")}', 'error');", true);
            }
            finally
            {
                con.Close();
            }
        }

    }
}