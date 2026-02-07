<%@ Page Title="" Language="C#" MasterPageFile="~/AdminMaster.Master" AutoEventWireup="true" CodeBehind="CateringBookings.aspx.cs" Inherits="EventManagement_Project.CateringBookings" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
     <link href="DataTables/css/dataTables.dataTables.min.css" rel="stylesheet" />
    <script src="DataTables/js/dataTables.min.js"></script>
     <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
     <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css" rel="stylesheet">
    <!-- SweetAlert2 JS -->
    <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11.6.15/dist/sweetalert2.min.js"></script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
     <center>
            <h2 style="margin-top:60px;color:black;font-family:Arial;font-weight:bold;">Catering Bookings</h2>
        </center>
         <div id="container" style="margin-left:150px; margin-top:160px;" class="container d-flex justify-content-center mt-4 mb-4 p-3">

<asp:GridView  ID="GridView1" runat="server" AutoGenerateColumns="False" CssClass="table table-bordered table-hover table-striped text-center"
    >
   
        <HeaderStyle CssClass="table-light"/>
    <RowStyle CssClass="align-middle"/>
    <Columns>
      <asp:BoundField DataField="id" HeaderText="User ID" />
                <asp:BoundField DataField="addr" HeaderText="Address" />
                <asp:BoundField DataField="date" HeaderText="Event Date" />
                <asp:BoundField DataField="guest" HeaderText="Guests" />
                <asp:BoundField DataField="foodtype" HeaderText="Food Type" />
                <asp:BoundField DataField="vegItems" HeaderText="Veg" />
                <asp:BoundField DataField="nonVegItems" HeaderText="Non Veg" />
                <asp:BoundField DataField="drinks" HeaderText="Drinks" />
                <asp:BoundField DataField="instruction" HeaderText="Instructions" />
  </Columns>
</asp:GridView>

</div>
</asp:Content>
