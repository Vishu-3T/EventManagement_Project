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
    public partial class Packages : System.Web.UI.Page
    {

        SqlConnection connn = new SqlConnection(@"Data Source=DELL\SQLEXPRESS;Initial Catalog=Events;Integrated Security=True");

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadBookingData();
                BindEventPackages();
            }
        }
        private void LoadBookingData()
        {
            try
            {
                // Inline connection string (replace with your actual details)
                string connStr = @"Data Source=DELL\SQLEXPRESS;Initial Catalog=Events;Integrated Security=True";

                using (SqlConnection con = new SqlConnection(connStr))
                {
                    string query = @"
                SELECT TOP 1000 booking_id, customer_id, customer_name, package_id, event_name, price, booking_date
                FROM package_bookings
                ORDER BY booking_id DESC";

                    SqlDataAdapter da = new SqlDataAdapter(query, con);
                    DataTable dt = new DataTable();
                    da.Fill(dt);

                    // Bind data to GridView
                    gvBookings.DataSource = dt;
                    gvBookings.DataBind();
                }
            }
            catch (Exception ex)
            {
                System.Diagnostics.Debug.WriteLine($"Error: {ex.Message}");
            }
        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            gvBookings.Visible = false;
            gvEventPackages.Visible = Visible;

        }

        protected void Button2_Click(object sender, EventArgs e)
        {
            gvBookings.Visible = Visible;
            gvEventPackages.Visible = false;

        }
        private void BindEventPackages()
        {
            string connectionString = @"Data Source=DELL\SQLEXPRESS;Initial Catalog=Events;Integrated Security=True";

            string query = "SELECT package_id, event_name, key_features, catering, hall, sound_system, price, image_url FROM event_packages";

            using (SqlConnection con = new SqlConnection(connectionString))
            {
                using (SqlCommand cmd = new SqlCommand(query, con))
                {
                    con.Open();
                    SqlDataAdapter da = new SqlDataAdapter(cmd);
                    DataTable dt = new DataTable();
                    da.Fill(dt);
                    gvEventPackages.DataSource = dt;
                    gvEventPackages.DataBind();
                }
            }
        }


    }
}