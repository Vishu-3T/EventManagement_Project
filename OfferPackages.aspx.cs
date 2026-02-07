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
    public partial class OfferPackages : System.Web.UI.Page
    {
        SqlConnection con = new SqlConnection(@"Data Source=DELL\SQLEXPRESS;Initial Catalog=Events;Integrated Security=True");

        protected void Page_Load(object sender, EventArgs e)
        {
            //btnConfirmBooking.Text = "<i class='fa-solid fa-cart-shopping'></i> Pay & Confirm Booking";

            if (!IsPostBack)
            {
                LoadEventPackages();

            }
            if (con.State == ConnectionState.Open)
            {
                con.Close();
            }

            if (Session["UserID"] != null && Session["UserName"] != null)
            {
                string userID = Session["UserID"].ToString();
                string userName = Session["UserName"].ToString();

                // Output session values to the browser console
                Response.Write("<script>console.log('UserID: " + userID + "');</script>");
                Response.Write("<script>console.log('UserName: " + userName + "');</script>");
            }
            else
            {
                Response.Redirect("LoginPage.aspx"); // Redirect if session is missing
            }

        }
        //private void LoadEventPackages()
        //{
        //    string connectionString = @"Data Source=DELL\SQLEXPRESS;Initial Catalog=Events;Integrated Security=True";
        //    string query = "SELECT TOP 1000 package_id, event_name, key_features, catering, hall, sound_system, price, image_url FROM event_packages";

        //    using (SqlConnection con = new SqlConnection(connectionString))
        //    {
        //        using (SqlCommand cmd = new SqlCommand(query, con))
        //        {
        //            con.Open();
        //            SqlDataAdapter da = new SqlDataAdapter(cmd);
        //            DataTable dt = new DataTable();
        //            da.Fill(dt);
        //            gvPackages.DataSource = dt;
        //            gvPackages.DataBind();
        //        }
        //    }
        //}
        private void LoadEventPackages()
        {
            string connectionString = @"Data Source=DELL\SQLEXPRESS;Initial Catalog=Events;Integrated Security=True";
            string query = "SELECT TOP 1000 package_id, event_name, key_features, catering, hall, sound_system, price, image_url FROM event_packages";

            using (SqlConnection con = new SqlConnection(connectionString))
            {
                using (SqlCommand cmd = new SqlCommand(query, con))
                {
                    con.Open();
                    SqlDataAdapter da = new SqlDataAdapter(cmd);
                    DataTable dt = new DataTable();
                    da.Fill(dt);
                    rptPackages.DataSource = dt;
                    rptPackages.DataBind();
                }
            }
        }


        //protected void gvPackages_RowCommand(object sender, GridViewCommandEventArgs e)
        //{
        //    if (e.CommandName == "BookPackage")
        //    {
        //        try
        //        {
        //            // Retrieve package_id from CommandArgument
        //            string packageId = e.CommandArgument.ToString();
        //            System.Diagnostics.Debug.WriteLine($"Package ID: {packageId}");

        //            // Get the row where the button was clicked
        //            GridViewRow row = ((Control)e.CommandSource).NamingContainer as GridViewRow;
        //            if (row == null) return;

        //            // Retrieve event name and price from hidden labels
        //            string eventName = ((Label)row.FindControl("lblEventName"))?.Text ?? "N/A";
        //            string price = ((Label)row.FindControl("lblPrice"))?.Text ?? "0.00";

        //            System.Diagnostics.Debug.WriteLine($"RowCommand Fired - Package ID: {packageId}, Event: {eventName}, Price: {price}");

        //            // Store values in hidden fields (for later processing)
        //            hfPackageId.Value = packageId;
        //            hfEventName.Value = eventName;
        //            hfPrice.Value = price;

        //            // Pass values to modal using JavaScript
        //            string script = $@"
        //        document.getElementById('modalEventName').textContent = '{eventName}';
        //        document.getElementById('modalPrice').textContent = '{price}';
        //        $('#bookingModal').modal('show');";
        //            ScriptManager.RegisterStartupScript(this, this.GetType(), "Popup", script, true);
        //        }
        //        catch (Exception ex)
        //        {
        //            System.Diagnostics.Debug.WriteLine($"Error: {ex.Message}");
        //        }
        //    }
        //}
        protected void rptPackages_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            if (e.CommandName == "BookPackage")
            {
                try
                {
                    // Retrieve package_id from CommandArgument
                    string packageId = e.CommandArgument.ToString();
                    System.Diagnostics.Debug.WriteLine($"Package ID: {packageId}");

                    // Retrieve controls inside the Repeater item
                    string eventName = ((Label)e.Item.FindControl("lblEventName"))?.Text ?? "N/A";
                    string price = ((Label)e.Item.FindControl("lblPrice"))?.Text ?? "0.00";

                    System.Diagnostics.Debug.WriteLine($"Repeater Command Fired - Package ID: {packageId}, Event: {eventName}, Price: {price}");

                    // Store values in hidden fields
                    hfPackageId.Value = packageId;
                    hfEventName.Value = eventName;
                    hfPrice.Value = price;

                    // Pass values to modal using JavaScript
                    string script = $@"
                document.getElementById('modalEventName').textContent = '{eventName}';
                document.getElementById('modalPrice').textContent = '{price}';
                $('#bookingModal').modal('show');";
                    ScriptManager.RegisterStartupScript(this, this.GetType(), "Popup", script, true);
                }
                catch (Exception ex)
                {
                    System.Diagnostics.Debug.WriteLine($"Error: {ex.Message}");
                }
            }
        }


        protected void btnConfirmBooking_Click(object sender, EventArgs e)
        {
            //int packageId = Convert.ToInt32(hfPackageId.Value);
            //string eventName = hfEventName.Value;
            //decimal price = Convert.ToDecimal(hfPrice.Value);

            //// Retrieve Customer Info from Session
            //int customerId = Convert.ToInt32(Session["UserID"]);
            //string customerName = Session["UserName"]?.ToString();

            ////string connStr = ConfigurationManager.ConnectionStrings[@"Data Source=DELL\SQLEXPRESS;Initial Catalog=Events;Integrated Security=True"].ConnectionString;

            //using (con)
            //{
            //    SqlCommand cmd = new SqlCommand(@"
            //    INSERT INTO package_bookings (customer_id, customer_name, package_id, event_name, price, booking_date) 
            //    VALUES (@customer_id, @customer_name, @package_id, @event_name, @price, GETDATE())", con);

            //    cmd.Parameters.AddWithValue("@customer_id", customerId);
            //    cmd.Parameters.AddWithValue("@customer_name", customerName);
            //    cmd.Parameters.AddWithValue("@package_id", packageId);
            //    cmd.Parameters.AddWithValue("@event_name", eventName);
            //    cmd.Parameters.AddWithValue("@price", price);

            //    con.Open();
            //    cmd.ExecuteNonQuery();

            //    ScriptManager.RegisterStartupScript(this, this.GetType(), "alert",
            //             "Swal.fire('Success!', 'Your Package is booked successfully!', 'success');", true);
            //}

            // Close the Modal
            //ScriptManager.RegisterStartupScript(this, this.GetType(), "HideModal", "$('#bookingModal').modal('hide'); alert('Booking Confirmed!');", true);

            int packageId = Convert.ToInt32(hfPackageId.Value);
            string eventName = hfEventName.Value;
            decimal price = Convert.ToDecimal(hfPrice.Value);

            // Retrieve Customer Info from Session
            int customerId = Convert.ToInt32(Session["UserID"]);
            string customerName = Session["UserName"]?.ToString();

            using (SqlConnection con = new SqlConnection(@"Data Source=DELL\SQLEXPRESS;Initial Catalog=Events;Integrated Security=True"))
            {
                SqlCommand cmd = new SqlCommand(@"
            INSERT INTO package_bookings (customer_id, customer_name, package_id, event_name, price, booking_date) 
            VALUES (@customer_id, @customer_name, @package_id, @event_name, @price, GETDATE())", con);

                cmd.Parameters.AddWithValue("@customer_id", customerId);
                cmd.Parameters.AddWithValue("@customer_name", customerName);
                cmd.Parameters.AddWithValue("@package_id", packageId);
                cmd.Parameters.AddWithValue("@event_name", eventName);
                cmd.Parameters.AddWithValue("@price", price);

                con.Open();
                cmd.ExecuteNonQuery();

                ScriptManager.RegisterStartupScript(this, this.GetType(), "alert",
                    "Swal.fire('Success!', 'Your Package is booked successfully!', 'success');", true);
            }


        }
    }
}