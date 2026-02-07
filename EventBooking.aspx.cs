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
    public partial class EventBooking : System.Web.UI.Page
    {
        private readonly string connectionString = @"Data Source=DELL\SQLEXPRESS;Initial Catalog=Events;Integrated Security=True";

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                BindGrid();
                
               BindGridSecond();
                
            }

            mydiv.Visible = false;
            //if (!IsPostBack)
            //{

            //    BindGridSecond();
            //}
        }

        private void BindGrid()
        {
            try
            {
                using (SqlConnection conn = new SqlConnection(connectionString))
                {
                    conn.Open(); // Ensure connection is open
                    Response.Write("<script>console.log('Database connected');</script>");

                    // Fetch correct column names from EventBookings
                    string query = "SELECT BookingID, CustomerID, CustomerName, EventName, Address, Contact, Price, BookingDate, People, EventDate,COALESCE(status, 'Pending') AS status FROM EventBookings ORDER BY BookingDate DESC";

                    SqlDataAdapter da = new SqlDataAdapter(query, conn);
                    DataTable dt = new DataTable();
                    da.Fill(dt);

                    // Debug log
                    Response.Write("<script>console.log('Rows fetched: " + dt.Rows.Count + "');</script>");

                    GridView1.DataSource = dt;
                    GridView1.DataBind();

                    if (dt.Rows.Count == 0)
                    {
                        ClientScript.RegisterStartupScript(this.GetType(), "alert", "alert('No records found!');", true);
                    }
                }
            }
            catch (Exception ex)
            {
                ClientScript.RegisterStartupScript(this.GetType(), "alert", $"alert('Error: {ex.Message}');", true);
            }

        }

        protected void GridView1_RowCommand(object sender, GridViewCommandEventArgs e)
        {
          
                if (e.CommandName == "Approve" || e.CommandName == "Cancel")
                {
                    int bookingId = Convert.ToInt32(e.CommandArgument);
                    string newStatus = e.CommandName == "Approve" ? "Approved" : "Cancelled";

                    using (SqlConnection conn = new SqlConnection(connectionString))
                    {
                        string query = "UPDATE EventBookings SET status = @Status WHERE BookingID = @BookingID";
                        using (SqlCommand cmd = new SqlCommand(query, conn))
                        {
                            cmd.Parameters.AddWithValue("@Status", newStatus);
                            cmd.Parameters.AddWithValue("@BookingID", bookingId);
                            conn.Open();
                            cmd.ExecuteNonQuery();
                            conn.Close();
                        }
                    }

                BindGrid();
                }
          
        }

        protected void booking_Click(object sender, EventArgs e)
        {
            GridView1.Visible = true;
            gvEvents.Visible = false;
            mydiv.Visible = false;
        }

        protected void addEvent_Click(object sender, EventArgs e)
        {
            GridView1.Visible = false;
            gvEvents.Visible = true;
            mydiv.Visible = true;
        }

        private void BindGridSecond()
        {
           
            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                string query = "SELECT TOP (1000) [EventId], [EventName], [Description], [Features], [ImageUrl], [Price], [LastUpdated] FROM [Events].[dbo].[AllEvents]";
                SqlDataAdapter adapter = new SqlDataAdapter(query, conn);
                DataTable dt = new DataTable();
                adapter.Fill(dt);
                gvEvents.DataSource = dt;
                gvEvents.DataBind();
            }
        }
        protected void gvEvents_RowEditing(object sender, GridViewEditEventArgs e)
        {
            gvEvents.EditIndex = e.NewEditIndex;
            BindGridSecond();
        }

        protected void gvEvents_RowCancelingEdit(object sender, GridViewCancelEditEventArgs e)
        {
            gvEvents.EditIndex = -1;
            BindGridSecond();
        }


        protected void gvEvents_RowUpdating(object sender, GridViewUpdateEventArgs e)
        {
           
            string eventId = gvEvents.DataKeys[e.RowIndex].Value.ToString();
            string eventName = ((TextBox)gvEvents.Rows[e.RowIndex].FindControl("txtEventName")).Text;
            string description = ((TextBox)gvEvents.Rows[e.RowIndex].FindControl("txtDescription")).Text;
            string features = ((TextBox)gvEvents.Rows[e.RowIndex].FindControl("txtFeatures")).Text;
            decimal price = Convert.ToDecimal(((TextBox)gvEvents.Rows[e.RowIndex].FindControl("txtPrice")).Text);
            string imageUrl = ((TextBox)gvEvents.Rows[e.RowIndex].FindControl("txtImageUrl")).Text;
            string lastUpdated = ((TextBox)gvEvents.Rows[e.RowIndex].FindControl("txtLastUpdated")).Text;

            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                string query = "UPDATE AllEvents SET EventName = @EventName, Description = @Description, Features = @Features, Price = @Price, ImageUrl = @ImageUrl, LastUpdated = @LastUpdated WHERE EventId = @EventId";
                SqlCommand cmd = new SqlCommand(query, conn);
                cmd.Parameters.AddWithValue("@EventId", eventId);
                cmd.Parameters.AddWithValue("@EventName", eventName);
                cmd.Parameters.AddWithValue("@Description", description);
                cmd.Parameters.AddWithValue("@Features", features);
                cmd.Parameters.AddWithValue("@Price", price);
                cmd.Parameters.AddWithValue("@ImageUrl", imageUrl);
                cmd.Parameters.AddWithValue("@LastUpdated", lastUpdated);

                conn.Open();
                cmd.ExecuteNonQuery();
                conn.Close();
            }

            gvEvents.EditIndex = -1;
            BindGridSecond();
        }

        protected void gvEvents_RowDeleting(object sender, GridViewDeleteEventArgs e)
        {
            string eventId = gvEvents.DataKeys[e.RowIndex].Value.ToString();
           
            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                string query = "DELETE FROM AllEvents WHERE EventId = @EventId";
                SqlCommand cmd = new SqlCommand(query, conn);
                cmd.Parameters.AddWithValue("@EventId", eventId);

                conn.Open();
                cmd.ExecuteNonQuery();
                conn.Close();
            }

            BindGridSecond();
        }
        protected void gvEvents_PageIndexChanging(object sender, GridViewPageEventArgs e)
        {
            gvEvents.PageIndex = e.NewPageIndex;
            BindGridSecond();
        }

        protected void btnAddEvent_Click(object sender, EventArgs e)
        {
            string eventName = txtEventName.Text;
            string description = txtDescription.Text;
            string features = txtFeatures.Text;
            decimal price = Convert.ToDecimal(txtPrice.Text);
            string imageUrl = txtImageUrl.Text;

            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                string query = "INSERT INTO [Events].[dbo].[AllEvents] (EventName, Description, Features, Price, ImageUrl, LastUpdated) VALUES (@EventName, @Description, @Features, @Price, @ImageUrl, @LastUpdated)";
                SqlCommand cmd = new SqlCommand(query, conn);
                cmd.Parameters.AddWithValue("@EventName", eventName);
                cmd.Parameters.AddWithValue("@Description", description);
                cmd.Parameters.AddWithValue("@Features", features);
                cmd.Parameters.AddWithValue("@Price", price);
                cmd.Parameters.AddWithValue("@ImageUrl", imageUrl);
                cmd.Parameters.AddWithValue("@LastUpdated", DateTime.Now);

                conn.Open();
                cmd.ExecuteNonQuery();
                conn.Close();
            }

            // Reset fields and refresh grid
            txtEventName.Text = "";
            txtDescription.Text = "";
            txtFeatures.Text = "";
            txtPrice.Text = "";
            txtImageUrl.Text = "";
            BindGridSecond();
        }
    }
}