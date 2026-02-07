<%@ Page Title="" Language="C#" MasterPageFile="~/AdminMaster.Master" AutoEventWireup="true" CodeBehind="Organizer.aspx.cs" Inherits="EventManagement_Project.Organizer1" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
     <link href="DataTables/css/dataTables.dataTables.min.css" rel="stylesheet" />
    <script src="DataTables/js/dataTables.min.js"></script>
     <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons/font/bootstrap-icons.css" rel="stylesheet">
    <link href="FontAwesome/all.min.css" rel="stylesheet" />
    <script src="Bootstrap/js/jquery.slim.min.js"></script>
    <script src="Bootstrap/js/jquery.min.js"></script>
       <link href="https://cdn.jsdelivr.net/npm/sweetalert2@11.6.15/dist/sweetalert2.min.css" rel="stylesheet">

    <!-- SweetAlert2 JS -->
    <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11.6.15/dist/sweetalert2.min.js"></script>

    <style>
      #gvOrganizers {
    margin-top: 20px;
}

    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
     <center>
            <h2 style="margin-top:60px;color:black;font-family:Arial;font-weight:bold;">Organizers</h2>
        </center>
        <button type="button" class="btn btn-primary  justify-content-center " style="margin-left:418px;" data-toggle="modal" data-target="#staticBackdrop">
  <i class="bi bi-person"></i> +Add Organizer
</button>

        <div id="container" style="margin-left:130px;" class="container d-flex justify-content-center mt-4 mb-4 p-3">
    <asp:GridView ID="gvOrganizers"   runat="server" AutoGenerateColumns="false" CssClass="table table-bordered table-hover table-striped text-center" OnRowCommand="gvOrganizers_RowCommand"    >
        
        <HeaderStyle CssClass="table-light"/>
    <RowStyle CssClass="align-middle"/>
    <Columns>
        <asp:BoundField DataField="id" HeaderText="ID" />
        <asp:BoundField DataField="name" HeaderText="Name" />
        <asp:BoundField DataField="email" HeaderText="Email" />
        <asp:BoundField DataField="pass" HeaderText="Password" />
         <asp:TemplateField HeaderText="Action">
            <ItemTemplate>
                <asp:Button ID="btnEdit" runat="server" Text="Edit" CssClass="btn btn-primary btn-sm"
                    CommandName="Edit" CommandArgument='<%# Container.DataItemIndex %>' />
                <asp:Button ID="btnDelete" runat="server" Text="Delete" CssClass="btn btn-danger btn-sm"
                    CommandName="Delete" CommandArgument='<%# Eval("id") %>'
                    />
            </ItemTemplate>
        </asp:TemplateField>
    </Columns>
</asp:GridView>
   </div>    
    <asp:HiddenField ID="hiddenOrganizerId" runat="server" />

   
<div class="modal fade" id="staticBackdrop" data-backdrop="static" data-keyboard="false" tabindex="-1" aria-labelledby="staticBackdropLabel" aria-hidden="true">
  <div class="modal-dialog">
    <div class="modal-content">
      <div class="modal-header">
         <h2 class="text-center mb-4">Add New Organizer</h2>
        <button type="button" class="close" data-dismiss="modal" aria-label="Close">
          <span aria-hidden="true">&times;</span>
        </button>
      </div>
      <div class="modal-body">
            
       

        <!-- Form to Add Organizer -->
           <div class="mb-3">
                <label for="id" class="form-label">Id:</label>
                <asp:TextBox ID="id" runat="server" CssClass="form-control" placeholder="id" required="true" ReadOnly="true" />
            </div>
       
            <div class="mb-3">
                <label for="txtName" class="form-label">Name</label>
                <asp:TextBox ID="txtName" runat="server" CssClass="form-control" placeholder="Enter Name" required="true" />
            </div>

            <div class="mb-3">
                <label for="txtEmail" class="form-label">Email</label>
                <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control" placeholder="Enter Email" required="true" TextMode="Email" />
            </div>

            <div class="mb-3">
                <label for="txtPassword" class="form-label">Password</label>
                <asp:TextBox ID="txtPassword" runat="server" CssClass="form-control" placeholder="Enter Password" required="true" TextMode="Password" />
            </div>
            <div class="mt-4">
                <asp:Label ID="lblMessage" runat="server" CssClass="text-success"></asp:Label>
            </div>       
      <div class="modal-footer">
     
        <asp:Button ID="btnAddOrganizer" runat="server" Text="Add Organizer" CssClass="btn btn-primary w-100" OnClick="btnAddOrganizer_Click"  />
      </div>
    </div>
  </div>
</div>
    </div>
</asp:Content>
