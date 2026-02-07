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
    public partial class AddEvent : System.Web.UI.Page
    {
        private readonly string connectionString = @"Data Source=DELL\SQLEXPRESS;Initial Catalog=Events;Integrated Security=True";

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                BindGrid();
                BindGridSecond();

            }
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
                    string query = "SELECT BookingID, CustomerID, CustomerName, EventName, Address, Contact, Price, BookingDate, People, EventDate FROM EventBookings ORDER BY BookingDate DESC";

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


        protected void GridView1_RowCommand(object sender, GridViewCommandEventArgs e)
        {
          
        }

        protected void booking_Click(object sender, EventArgs e)
        {
            GridView1.Visible = false;
            gvEvents.Visible = true;
        }

        protected void addEvent_Click(object sender, EventArgs e)
        {
            GridView1.Visible = true;
            gvEvents.Visible = false;

        }
    }
}