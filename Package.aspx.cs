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
    public partial class Package : System.Web.UI.Page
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
                SELECT TOP 1000 booking_id, customer_id, customer_name, package_id, event_name, price, booking_date , COALESCE(status, 'Pending') AS status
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

        protected void gvBookings_RowCommand(object sender, System.Web.UI.WebControls.GridViewCommandEventArgs e)
        {
            if (e.CommandName == "Approve" || e.CommandName == "Cancel")
            {
                int bookingId = Convert.ToInt32(e.CommandArgument);
                string newStatus = e.CommandName == "Approve" ? "Approved" : "Cancelled";

                using (connn)
                {
                    string query = "UPDATE package_bookings SET status = @Status WHERE booking_id = @BookingID";
                    using (SqlCommand cmd = new SqlCommand(query, connn))
                    {
                        cmd.Parameters.AddWithValue("@Status", newStatus);
                        cmd.Parameters.AddWithValue("@BookingID", bookingId);
                        connn.Open();
                        cmd.ExecuteNonQuery();
                        connn.Close();
                    }
                }

                LoadBookingData();
            }
        }



        //from here the event package code..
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


        protected void Btn1_Click(object sender, EventArgs e)
        {
            gvBookings.Visible = false;
            gvEventPackages.Visible = Visible;
            mydiv.Visible = Visible;


        }

        protected void Btn2_Click(object sender, EventArgs e)
        {
            gvBookings.Visible = Visible;
            gvEventPackages.Visible = false;
            mydiv.Visible = false;

        }

        
        protected void btnSave_Click(object sender, EventArgs e)
        {
            string connectionString = @"Data Source=DELL\SQLEXPRESS;Initial Catalog=Events;Integrated Security=True";

            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                SqlCommand cmd;
                conn.Open();

                if (string.IsNullOrEmpty(hfPackageID.Value)) 
                {
                    cmd = new SqlCommand("INSERT INTO event_packages (event_name, key_features, catering, hall, sound_system, price, image_url) VALUES (@event_name, @key_features, @catering, @hall, @sound_system, @price, @image_url)", conn);
                }
                else
                {
                    cmd = new SqlCommand("UPDATE event_packages SET event_name=@event_name, key_features=@key_features, catering=@catering, hall=@hall, sound_system=@sound_system, price=@price, image_url=@image_url WHERE package_id=@package_id", conn);
                    cmd.Parameters.AddWithValue("@package_id", hfPackageID.Value);
                }

                cmd.Parameters.AddWithValue("@event_name", txtEventName.Text);
                cmd.Parameters.AddWithValue("@key_features", txtKeyFeatures.Text);
                cmd.Parameters.AddWithValue("@catering", txtCatering.Text);
                cmd.Parameters.AddWithValue("@hall", txtHall.Text);
                cmd.Parameters.AddWithValue("@sound_system", txtSoundSystem.Text);
                cmd.Parameters.AddWithValue("@price", txtPrice.Text);
                cmd.Parameters.AddWithValue("@image_url", txtImageUrl.Text);

                cmd.ExecuteNonQuery();
            }

            ClearForm();
            BindEventPackages();
        }

        protected void btnClear_Click(object sender, EventArgs e)
        {
            ClearForm();
        }

        private void ClearForm()
        {
            hfPackageID.Value = "";
            txtEventName.Text = "";
            txtKeyFeatures.Text = "";
            txtCatering.Text = "";
            txtHall.Text = "";
            txtSoundSystem.Text = "";
            txtPrice.Text = "";
            txtImageUrl.Text = "";
        }

        protected void gvEventPackages_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "EditPackage")
            {
                int packageId = Convert.ToInt32(e.CommandArgument);
                LoadPackageForEdit(packageId);
            }
        }

        private void LoadPackageForEdit(int packageId)
        {
            string connectionString = @"Data Source=DELL\SQLEXPRESS;Initial Catalog=Events;Integrated Security=True";

            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                SqlCommand cmd = new SqlCommand("SELECT * FROM event_packages WHERE package_id=@package_id", conn);
                cmd.Parameters.AddWithValue("@package_id", packageId);
                conn.Open();
                SqlDataReader reader = cmd.ExecuteReader();

                if (reader.Read())
                {
                    hfPackageID.Value = packageId.ToString();
                    txtEventName.Text = reader["event_name"].ToString();
                    txtKeyFeatures.Text = reader["key_features"].ToString();
                    txtCatering.Text = reader["catering"].ToString();
                    txtHall.Text = reader["hall"].ToString();
                    txtSoundSystem.Text = reader["sound_system"].ToString();
                    txtPrice.Text = reader["price"].ToString();
                    txtImageUrl.Text = reader["image_url"].ToString();
                }
            }
        }

        protected void gvEventPackages_RowDeleting(object sender, GridViewDeleteEventArgs e)
        {
            string connectionString = @"Data Source=DELL\SQLEXPRESS;Initial Catalog=Events;Integrated Security=True";

            int packageId = Convert.ToInt32(gvEventPackages.DataKeys[e.RowIndex].Value);
            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                SqlCommand cmd = new SqlCommand("DELETE FROM event_packages WHERE package_id=@package_id", conn);
                cmd.Parameters.AddWithValue("@package_id", packageId);
                conn.Open();
                cmd.ExecuteNonQuery();
            }
            BindEventPackages();
        }

      
    }

}