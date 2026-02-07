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
    public partial class CateringBooking : System.Web.UI.Page

    {
        private readonly string connectionString = @"Data Source=DELL\SQLEXPRESS;Initial Catalog=Events;Integrated Security=True";

        protected void Page_Load(object sender, EventArgs e)
        {

            if (!IsPostBack)
            {
                BindGrid();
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

                    // Use valid SQL query (escape reserved words like 'date')
                    string query = "SELECT id, addr, [date], guest, foodtype, vegItems, nonVegItems, drinks, instruction , status FROM CateringBook";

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
                int id = Convert.ToInt32(e.CommandArgument);

                try
                {
                    using (SqlConnection conn = new SqlConnection(connectionString))
                    {
                        conn.Open();
                        string status = e.CommandName == "Approve" ? "Approved" : "Cancelled";
                        string query = "UPDATE CateringBook SET status = @status WHERE id = @id";
                        Response.Write("<script>console.log('Rows fetched: " + status + "');</script>");

                        using (SqlCommand cmd = new SqlCommand(query, conn))
                        {
                            cmd.Parameters.AddWithValue("@status", status);
                            cmd.Parameters.AddWithValue("@id", id);
                            cmd.ExecuteNonQuery();
                        }
                    }

                    //ScriptManager.RegisterStartupScript(this, this.GetType(), "alert",
                    //      "Swal.fire('Success!', 'Catering {e.CommandName}d successfully!', 'success');", true);
                   ClientScript.RegisterStartupScript(this.GetType(), "alert", $"alert('Record {e.CommandName}d successfully.');", true);
                    BindGrid(); // Refresh the GridView
                }
                catch (Exception ex)
                {
                    ClientScript.RegisterStartupScript(this.GetType(), "alert", $"alert('Error: {ex.Message}');", true);
                }
            }
        }

    }

}
