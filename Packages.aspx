<%@ Page Title="" Language="C#" MasterPageFile="~/AdminMaster.Master" AutoEventWireup="true" CodeBehind="Packages.aspx.cs" Inherits="EventManagement_Project.Packages" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        #Button2{
            margin-left:900px;
        }
        #Button1{
             margin-left:700px;
        }
    </style>
       <!-- Font Awesome (CDN Version) -->
<link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css" rel="stylesheet">

<!-- Bootstrap CSS -->
<link href="Bootstrap/css/bootstrap.min.css" rel="stylesheet" />
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <center>
            <h2 style="margin-top:60px;color:black;font-family:Arial;font-weight:bold;">Package Bookings</h2>
        </center>
    <asp:Button ID="Button1" class="btn btn-primary justify-content-center " runat="server" Text="Show All Packages" OnClick="Button1_Click" />
        <asp:Button ID="Button2" class="btn btn-primary  "  runat="server"  Text="Show Booking Packages" OnClick="Button2_Click" />
 
       <div  id="container" style="margin-left:180px; margin-top:160px;" class="container d-flex justify-content-center mt-4 mb-4 p-3">
              
    <asp:GridView ID="gvBookings" Visible="true" runat="server" AutoGenerateColumns="false" CssClass="table table-bordered table-hover table-striped text-center">
          <HeaderStyle CssClass="table-light"/>
    <RowStyle CssClass="align-middle"/>
    <Columns>
        <asp:BoundField DataField="booking_id" HeaderText="Booking ID" />
        <asp:BoundField DataField="customer_id" HeaderText="Customer ID" />
        <asp:BoundField DataField="customer_name" HeaderText="Customer Name" />
        <asp:BoundField DataField="package_id" HeaderText="Package ID" />
        <asp:BoundField DataField="event_name" HeaderText="Event Name" />
        <asp:BoundField DataField="price" HeaderText="Price" DataFormatString="{0:C}" />
        <asp:BoundField DataField="booking_date" HeaderText="Booking Date" DataFormatString="{0:MM/dd/yyyy}" />
       
    </Columns>
</asp:GridView>
</div>

     <div id="container2" style="margin-left:150px; margin-top:160px;" class="container d-flex flex-column align-items-center mt-4 mb-4 p-3">
      
    <asp:GridView ID="gvEventPackages" DataKeyNames="package_id" runat="server" AutoGenerateColumns="False" 
        CssClass="table table-bordered table-hover" 
        
       >
        <HeaderStyle CssClass="bg-primary text-white" />
        <RowStyle CssClass="text-center align-middle" />
        <Columns>
            <asp:BoundField DataField="event_name" HeaderText="Event Name" ItemStyle-CssClass="fw-bold" />
            <asp:BoundField DataField="key_features" HeaderText="Key Features" />
            <asp:BoundField DataField="catering" HeaderText="Catering" />
            <asp:BoundField DataField="hall" HeaderText="Hall" />
            <asp:BoundField DataField="sound_system" HeaderText="Sound System" />
             
            <asp:TemplateField HeaderText="Price">
                <ItemTemplate>₹<%# Eval("price", "{0:N0}") %></ItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="Image">
                <ItemTemplate>
                    <img src='<%# Eval("image_url") %>' alt="Event Image" class="img-fluid rounded" style="max-height: 100px;" />
                </ItemTemplate>
            </asp:TemplateField>
          
        </Columns>
    </asp:GridView>

  
</div>

</asp:Content>
