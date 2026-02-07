<%@ Page Title="" Language="C#" MasterPageFile="~/Organizer.Master" AutoEventWireup="true" CodeBehind="EventReport.aspx.cs" Inherits="EventManagement_Project.EventReport" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">

     <style>
       body {
            font-family: Arial, sans-serif;
            background-color: #f4f4f9;
            margin: 0;
            padding: 0;
        }

     
        .report-container {
            padding: 20px;
            background-color: #fff;
            margin: 20px;
            border-radius: 8px;
            box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
        }

        h2 {
            text-align: center;
            color: #333;
            font-size: 24px;
            margin-bottom: 20px;
        }

      
        .table {
            width: 100%;
            margin-bottom: 20px;
            border-collapse: collapse;
        }

        .table th, .table td {
            padding: 12px;
            text-align: left;
            border: 1px solid #ddd;
        }

        .table th {
            background-color: #f8f8f8;
            color: #555;
        }

        .table-striped tbody tr:nth-child(odd) {
            background-color: #f9f9f9;
        }

        .btn {
            display: inline-block;
            padding: 10px 20px;
            font-size: 16px;
            background-color: #007bff;
            color: #fff;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            text-align: center;
            text-decoration: none;
            transition: background-color 0.3s ease;
            margin-top:-50px;
        }

        .btn:hover {
            background-color: #0056b3;
        }

   
        .error-message {
            color: red;
            text-align: center;
            margin-top: 20px;
        }
        #main{
            margin-top:44px;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div id="main" style="padding: 15px;">
        <h2 align="center">Event Booking Report</h2>
        
        <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="True" CssClass="table table-bordered" 
                      AllowPaging="True" AllowSorting="True" PageSize="10"  
                      />
        
        <br />
        <!-- Button to Download PDF -->
        <asp:Button ID="btnDownloadPDF" runat="server" Text="Download as PDF"  CssClass="btn btn-primary" OnClick="btnDownloadPDF_Click"  />
                <asp:Label ID="lblMessage" runat="server" CssClass="error-message" Visible="false"></asp:Label>

    </div>
</asp:Content>
