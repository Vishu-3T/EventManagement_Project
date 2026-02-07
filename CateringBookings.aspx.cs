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
    public partial class CateringBookings : System.Web.UI.Page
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
                    string query = "SELECT id, addr, [date], guest, foodtype, vegItems, nonVegItems, drinks, instruction  FROM CateringBook";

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

      

    }
}