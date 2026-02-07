<%@ Page Title="" Language="C#" MasterPageFile="~/AdminMaster.Master" AutoEventWireup="true" CodeBehind="AllCustomers.aspx.cs" Inherits="EventManagement_Project.AllCustomers" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
      <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
       <center>
            <h2 style="margin-top:60px;color:black;font-family:Arial;font-weight:bold;">Customers</h2>
        </center>
      
    
<div id="container" style="margin-left:150px; margin-top:160px;" class="container d-flex justify-content-center mt-4 mb-4 p-3">

<asp:GridView  ID="GridView1" runat="server" 
    AutoGenerateColumns="False"
    CssClass="table table-bordered table-hover table-striped text-center"
     OnRowDeleting="GridView1_RowDeleting"
    DataKeyNames="id"
    >
   <HeaderStyle CssClass="table-light"/>
    <RowStyle CssClass="align-middle"/>
    <Columns>
        <asp:BoundField DataField="id" HeaderText="User ID" />
        <asp:BoundField DataField="fName" HeaderText="Full Name" />
        <asp:BoundField DataField="adds" HeaderText="User Address" />
        <asp:BoundField DataField="email" HeaderText="Email" />
        <asp:BoundField DataField="contact" HeaderText="Contact" />
        <asp:BoundField DataField="pass" HeaderText="Password" />
       
        <asp:TemplateField HeaderText="Action">
            <ItemTemplate>
                <!-- Add the CommandArgument to pass the row ID for deletion -->
                <asp:Button ID="btnDelete" runat="server" Text="Delete" CssClass="btn btn-danger btn-sm" 
                    CommandName="Delete" CommandArgument='<%# Eval("id") %>' />
            </ItemTemplate>
        </asp:TemplateField>
    </Columns>
      

</asp:GridView>

   

</div>
</asp:Content>
