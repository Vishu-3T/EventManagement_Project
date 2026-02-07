using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;
using System.IO;
using iTextSharp.text;
using iTextSharp.text.pdf;

namespace EventManagement_Project
{
    public partial class PackageReport : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                // Bind data to GridView on page load
                BindDataToGridView();
            }
        }
        private void BindDataToGridView()
        {
            // Connection string to the database
            string connectionString = "Data Source=DELL\\SQLEXPRESS;Initial Catalog=Events;Integrated Security=True";

            // SQL query to fetch package booking data
            string query = "SELECT TOP (1000) [booking_id], [customer_id], [customer_name], [package_id], [event_name], [price], [booking_date], [status] FROM [Events].[dbo].[package_bookings]";

            DataTable dt = new DataTable();
            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                SqlDataAdapter da = new SqlDataAdapter(query, conn);
                da.Fill(dt);
            }

            // Bind the DataTable to the GridView
            GridView1.DataSource = dt;
            GridView1.DataBind();
        }


        protected void btnDownloadPDF_Click(object sender, EventArgs e)
        {
            // Check if there are rows in the GridView
            if (GridView1.Rows.Count > 0)
            {
                try
                {
                  
                    using (MemoryStream ms = new MemoryStream())
                    {
                     
                        Document doc = new Document(PageSize.A4);
                        PdfWriter.GetInstance(doc, ms);
                        doc.Open();

                        PdfPTable table = new PdfPTable(GridView1.HeaderRow.Cells.Count);

                        foreach (TableCell headerCell in GridView1.HeaderRow.Cells)
                        {
                            table.AddCell(headerCell.Text);
                        }

                        foreach (GridViewRow row in GridView1.Rows)
                        {
                            foreach (TableCell cell in row.Cells)
                            {
                                table.AddCell(cell.Text);
                            }
                        }

                        doc.Add(table);

                        // Close the document
                        doc.Close();

                        // Send the PDF to the browser
                        Response.ContentType = "application/pdf";
                        Response.AddHeader("Content-Disposition", "attachment;filename=PackageReport.pdf");
                        Response.BinaryWrite(ms.ToArray());
                        Response.End();
                    }
                }
                catch (Exception ex)
                {
                    // Display error message in case of an exception
                    lblMessage.Text = "An error occurred while generating the PDF: " + ex.Message;
                    lblMessage.ForeColor = System.Drawing.Color.Red;
                    lblMessage.Visible = true;
                }
            }
            else
            {
                // Display message if no data is available in the GridView
                lblMessage.Text = "No data available to generate the PDF report.";
                lblMessage.ForeColor = System.Drawing.Color.Red;
                lblMessage.Visible = true;
            }
        }
    }
}