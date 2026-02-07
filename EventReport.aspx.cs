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
    public partial class EventReport : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
         
                BindDataToGridView();
            }
        }

        private void BindDataToGridView()
        {
            string connectionString = "Data Source=DELL\\SQLEXPRESS;Initial Catalog=Events;Integrated Security=True";

            string query = "SELECT TOP (1000) [BookingID], [CustomerID], [CustomerName], [EventName], [Address], [Contact], [Price], [BookingDate], [People], [EventDate], [status] FROM [Events].[dbo].[EventBookings]";

            DataTable dt = new DataTable();

            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                SqlDataAdapter da = new SqlDataAdapter(query, conn);

                da.Fill(dt);
            }

            GridView1.DataSource = dt;
            GridView1.DataBind();
        }

        protected void btnDownloadPDF_Click(object sender, EventArgs e)
        {
            if (GridView1.Rows.Count > 0)
            {
                try
                {
                    using (MemoryStream ms = new MemoryStream())
                    {
                        Document doc = new Document(PageSize.A4);
                        PdfWriter writer = PdfWriter.GetInstance(doc, ms);
                        doc.Open();

                        if (GridView1.HeaderRow != null && GridView1.HeaderRow.Cells.Count > 0)
                        {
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

                            doc.Close();

                            Response.ContentType = "application/pdf";
                            Response.AddHeader("Content-Disposition", "attachment;filename=EventReport.pdf");
                            Response.BinaryWrite(ms.ToArray());
                            Response.End();
                        }
                        else
                        {
                            lblMessage.Text = "GridView has no columns to generate the PDF.";
                            lblMessage.ForeColor = System.Drawing.Color.Red;
                            lblMessage.Visible = true;
                        }
                    }
                }
                catch (Exception ex)
                {
                    lblMessage.Text = "An error occurred while generating the PDF: " + ex.Message;
                    lblMessage.ForeColor = System.Drawing.Color.Red;
                    lblMessage.Visible = true;
                }
            }
            else
            {
                lblMessage.Text = "No data available to generate the PDF report.";
                lblMessage.ForeColor = System.Drawing.Color.Red;
                lblMessage.Visible = true;
            }
        }
    }
}