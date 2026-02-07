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
    public partial class CateringServices : System.Web.UI.Page
    {
        SqlConnection con = new SqlConnection(@"Data Source=DELL\SQLEXPRESS;Initial Catalog=Events;Integrated Security=True");
        SqlCommand cmd;
        string id;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (con.State == ConnectionState.Open)
            {
                con.Close();
            }

            if (Session["UserID"] != null && Session["UserName"] != null)
            {
                string userID = Session["UserID"].ToString();
                string userName = Session["UserName"].ToString();

                Response.Write("<script>console.log('UserID: " + userID + "');</script>");
                Response.Write("<script>console.log('UserName: " + userName + "');</script>");
            }
            else
            {
                Response.Redirect("LoginPage.aspx"); 
            }

           
        }

        protected void catbtn_Click(object sender, EventArgs e)
        {

            int userId = 0;
            if (int.TryParse(Session["UserID"]?.ToString(), out userId))
            {
                string address = addr.Text;
                DateTime eventDate = DateTime.Parse(txtEventDate.Text);
                int guest = Convert.ToInt32(txtGuestCount.Text);
                string food = rblFood.Text;
                string veg = string.Join(", ", cblVegItems.Items.Cast<ListItem>().Where(i => i.Selected).Select(i => i.Text));
                string nonveg = string.Join(", ", cblNonVegItems.Items.Cast<ListItem>().Where(i => i.Selected).Select(i => i.Text));
                string drink = ddlBeverage.Text;
                string instruction = txtInstructions.Text;

                string query = "INSERT INTO CateringBook (id, addr, date, guest,foodtype,vegItems,nonVegItems,drinks,instruction) VALUES (@id, @addr, @date, @guest, @foodtype, @vegItems, @nonVegItems, @drinks,@instruction)";
                using (SqlCommand cmd = new SqlCommand(query, con))
                {
                    // Use userId as the id in the query
                    cmd.Parameters.AddWithValue("@id", userId);
                    cmd.Parameters.AddWithValue("@addr", address);
                    cmd.Parameters.AddWithValue("@date", eventDate);
                    cmd.Parameters.AddWithValue("@guest", guest);
                    cmd.Parameters.AddWithValue("@foodtype", food);
                    cmd.Parameters.AddWithValue("@vegItems", veg);
                    cmd.Parameters.AddWithValue("@nonVegItems", nonveg);
                    cmd.Parameters.AddWithValue("@drinks", drink);
                    cmd.Parameters.AddWithValue("@instruction", instruction);

                    
                    try
                    {
                        con.Open();

                        cmd.ExecuteNonQuery();
                        con.Close();

                        ScriptManager.RegisterStartupScript(this, this.GetType(), "alert",
                            "Swal.fire('Success!', 'Catering booked successfully!', 'success');", true);
                        // Clear fields after booking
                        ClearFields();
                        Response.Write("<script>console.log('booked catering');</script>");


                    }
                    catch (Exception ex)
                    {
                        Response.Write($"<script>alert('Error: {ex.Message}');</script>");
                    }

                    finally
                    {
                        if (con.State == System.Data.ConnectionState.Open)
                        {
                            con.Close();
                        }
                    }


                }

               
            }

           
        }
     private void ClearFields()
        {
            addr.Text = "";
            txtEventDate.Text = "";
            txtGuestCount.Text = "";
            rblFood.ClearSelection();
            cblVegItems.ClearSelection();
            cblNonVegItems.ClearSelection();
            ddlBeverage.ClearSelection();
            txtInstructions.Text = "";
        }
       

    }
 }
    