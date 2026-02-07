using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;

namespace EventManagement_Project
{
    public partial class ServicesPage : System.Web.UI.Page
    {
        SqlConnection conn = new SqlConnection(@"Data Source=DELL\SQLEXPRESS;Initial Catalog=Events;Integrated Security=True");
        SqlCommand cmd;

        protected void Page_Load(object sender, EventArgs e)
        {
            // Ensure food options toggle works on page load
           

            if (!IsPostBack)
            {
                LoadEvents();
                //if (Request.Form["eventName"] != null)
                //{
                //    txtEvent.Text = Request.Form["eventName"];
                //}
            }
            if (Session["UserID"] == null)
            {
                Response.Redirect("LoginPage.aspx");
                return;
            }
           
            Response.Write("<script>console.log('I am in service page connected');</script>");
           


        }

        private void LoadEvents()
            {

            string connectionString = @"Data Source=DELL\SQLEXPRESS;Initial Catalog=Events;Integrated Security=True;";

            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                try
                {
                    conn.Open();

                    // Use a specific column list for better performance
                    string query = "SELECT EventId, EventName, Description, Features, ImageUrl, Price, LastUpdated FROM AllEvents ORDER BY LastUpdated DESC";

                    SqlDataAdapter da = new SqlDataAdapter(query, conn);
                    DataTable dt = new DataTable();
                    da.Fill(dt);

                    // Check if data exists
                    if (dt.Rows.Count > 0)
                    {
                        rptEvents.DataSource = dt;
                        rptEvents.DataBind();
                    }
                }
                catch (Exception ex)
                {
                    // Log or display error message for better debugging
                    Response.Write("<script>alert('Error: " + ex.Message + "');</script>");
                }
            }
        }

        // Helper method to split and render features
        public string GetFeatures(string features)
        {
            string[] featureList = features.Split(',');
            string result = string.Empty;

            foreach (var feature in featureList)
            {
                result += $"<li>{feature.Trim()}</li>";
            }
            return result;
        }

        protected void ServBtn_Click(object sender, EventArgs e)
        {
          
        }

        protected void rptEvents_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            if (e.CommandName == "BookEvent")
            {
                // Split CommandArgument (EventName | Price)
                string[] args = e.CommandArgument.ToString().Split('|');
                string eventName = args[0];
                string price = args[1];

                // Store values in Hidden Fields
                hfEventName.Value = eventName;
                hfPrice.Value = price;

                // Store values in Textboxes
                txtEventName.Text = eventName;
                txtPrice.Text = price;

                // Register JavaScript to show modal
                ScriptManager.RegisterStartupScript(this, this.GetType(), "Pop",
                    "$('#exampleModal').modal('show');", true);
            }
        }

        protected void btnSubmitBooking_Click(object sender, EventArgs e)
        {
           
                if (Session["UserID"] == null)
                {
                    Response.Redirect("LoginPage.aspx");
                    return;
                }

                int userID = Convert.ToInt32(Session["UserID"]);
                string customerName = Session["UserName"].ToString(); // Assuming you store the logged-in user's name in Session
                string eventName = hfEventName.Value;
                decimal price = Convert.ToDecimal(hfPrice.Value);
                string address = txtAddress.Text;
                string contact = txtContact.Text;
                int people = Convert.ToInt32(txtPeople.Text);
                DateTime eventDate = Convert.ToDateTime(txtEventDate.Text); // Assuming you have a textbox for event date

                string connectionString = @"Data Source=DELL\SQLEXPRESS;Initial Catalog=Events;Integrated Security=True;";

                using (SqlConnection conn = new SqlConnection(connectionString))
                {
                    try
                    {
                        conn.Open();
                        string query = "INSERT INTO EventBookings (CustomerID, CustomerName, EventName, Address, Contact, Price, People, EventDate) " +
                                       "VALUES (@CustomerID, @CustomerName, @EventName, @Address, @Contact, @Price, @People, @EventDate)";

                        using (SqlCommand cmd = new SqlCommand(query, conn))
                        {
                            cmd.Parameters.AddWithValue("@CustomerID", userID);
                            cmd.Parameters.AddWithValue("@CustomerName", customerName);
                            cmd.Parameters.AddWithValue("@EventName", eventName);
                            cmd.Parameters.AddWithValue("@Address", address);
                            cmd.Parameters.AddWithValue("@Contact", contact);
                            cmd.Parameters.AddWithValue("@Price", price);
                            cmd.Parameters.AddWithValue("@People", people);
                            cmd.Parameters.AddWithValue("@EventDate", eventDate);

                            cmd.ExecuteNonQuery();
                        }
                    ClearFields();
                    // Display success message
                    ScriptManager.RegisterStartupScript(this, this.GetType(), "alert",
       "Swal.fire({ icon: 'success', title: 'Success', text: 'Event booked successfully!', confirmButtonText: 'OK' })" +
       ".then(() => { window.location='" + Request.Url.AbsoluteUri + "'; });", true);



                }
                catch (Exception ex)
                    {
                        ScriptManager.RegisterStartupScript(this, this.GetType(), "alert",
                            "alert('Error: " + ex.Message + "');", true);
                    }
               
            

        }
    }


        private void ClearFields()
        {
            txtEventName.Text = string.Empty;
            txtPrice.Text = string.Empty;
            txtEventDate.Text = string.Empty;
            txtPeople.Text = string.Empty;
            txtAddress.Text = string.Empty;
            txtContact.Text = string.Empty;

            // Reset hidden fields
            hfEventName.Value = string.Empty;
            hfPrice.Value = string.Empty;
        }

    }
}