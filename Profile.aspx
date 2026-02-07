<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPage.Master" AutoEventWireup="true" CodeBehind="Profile.aspx.cs" Inherits="EventManagement_Project.Profile" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
     <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
      <!-- SweetAlert2 CSS -->
    <link href="https://cdn.jsdelivr.net/npm/sweetalert2@11.6.15/dist/sweetalert2.min.css" rel="stylesheet">

    <!-- SweetAlert2 JS -->
    <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11.6.15/dist/sweetalert2.min.js"></script>
    <style>
        #main{
            height:600px;
          
            margin:55px;
            margin-top:70px;
            padding:50px;
            border-radius:20px;
        }
      #main  #data{
             border-radius:20px;
            height:500px;
            background-color:white;
        }

      #main {
        display: flex;
        justify-content: center;
    }

    #data {
        max-width: 900px;
        width: 100%;
    }

    .card {
        background: #ffffff;
        border: 1px solid #dee2e6;
        border-radius: 16px;
        box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
        margin-bottom: 24px;
        padding: 32px;
        transition: transform 0.3s ease;
    }

    .card:hover {
        transform: translateY(-5px);
    }
      .text-primary {
        color: #0d6efd;
        margin-bottom: 8px;
    }

    .fw-normal {
        font-weight: 400;
        color: #495057;
    }

    .btn-warning {
        background-color: #ffc107;
        color: #212529;
        padding: 10px 16px;
        border: none;
        border-radius: 8px;
        cursor: pointer;
        font-size: 16px;
        transition: background-color 0.3s;
    }

    .btn-warning:hover {
        background-color: #e0a800;
    }

    #logOut{
        margin-left:500px;
        width:1000PX;

    }
    </style>

    <script>
    function showEditModal() {
        var modal = new bootstrap.Modal(document.getElementById('exampleModal'));
        modal.show();
    }
</script>
   
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div id="main">
        <div id="data">
             <div class="card">
                                     <center>
                                         <img src="Images/png15.png"  style="height:120px;width:120px;box-shadow:2px 2px 18px black,2px -2px 19px black,-2px 2px 19px black,-2px -2px 19px black;border-radius:100%;margin:15px;"/>
                                     </center>
                              
       <asp:Repeater ID="rptUserDetails" runat="server" OnItemCommand="rptUserDetails_ItemCommand">

    <ItemTemplate>
         <div class="card">
         <h3  class="text-primary" >Id: <span class="fw-normal"> <%# Eval("id") %> </span> </h3>
        <h3  class="text-primary" >Name: <span class="fw-normal"> <%# Eval("fName") %> </span> </h3>
       <h3  class="text-primary" >address: <span class="fw-normal"> <%# Eval("adds") %> </span></h3>
        <h3 class="text-primary" >email: <span class="fw-normal"> <%# Eval("email") %> </span></h3>
        <h3 class="text-primary" >Contact:<span class="fw-normal"> <%# Eval("contact") %> </span></h3>
        <%--<h3 class="text-primary" >pass: <span class="fw-normal"> <%# Eval("pass") %> </span></h3>--%>
    
<asp:Button ID="btnEditProfile" runat="server" Text="Edit Profile"
    CommandName="EditProfile" CommandArgument='<%# Eval("id") %>'
    CssClass="btn btn-success" />
   
             </div>
    </ItemTemplate>
           
</asp:Repeater>
             
        </div>
        </div>
    </div>        




    
    <div class="modal fade"  id="exampleModal" tabindex="-1" aria-labelledby="exampleModalLabel"  aria-hidden="true">
  <div  class="modal-dialog">
    <div class="modal-content" >
      <div class="modal-header">
        <h1 class="modal-title fs-5"  id="exampleModalLabel">Edit Your Profile :</h1>
        <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
      </div>
      <div class="modal-body">
            <asp:Label ID="Label5" runat="server" Text="Id:" CssClass="form-label"></asp:Label>
                     <asp:TextBox ID="id"  runat="server" CssClass="form-control" ReadOnly="true"></asp:TextBox>
           <br />
         <asp:Label ID="Label1" runat="server" Text=" Name:" CssClass="form-label"></asp:Label>
          <asp:TextBox ID="name"  runat="server" CssClass="form-control"></asp:TextBox>
          <br />

         <asp:Label ID="Label2" runat="server" Text="Address:" CssClass="form-label"></asp:Label>
                     <asp:TextBox ID="address"  runat="server" CssClass="form-control"></asp:TextBox>
           <br />
           <asp:Label ID="Label3" runat="server" Text="Email:" CssClass="form-label"></asp:Label>
                     <asp:TextBox ID="email"  runat="server" CssClass="form-control"></asp:TextBox>
           <br />
           <asp:Label ID="Label4" runat="server" Text="Contact:" CssClass="form-label"></asp:Label>
                     <asp:TextBox ID="contact"  runat="server" CssClass="form-control"></asp:TextBox>
           <br />
          <%-- <asp:Label ID="Label6" runat="server" Text="Password:" CssClass="form-label"></asp:Label>
                     <asp:TextBox ID="password"  runat="server" CssClass="form-control"></asp:TextBox>
           <br />--%>
         
          
      </div>
      <div class="modal-footer">
        <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Close</button>
          <asp:Button ID="btnProfile" CssClass="btn btn-primary"  runat="server" Text="SUBMIT" OnClick="btnProfile_Click"  />
      </div>
    </div>
  </div>
</div>
</asp:Content>
