<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPage.Master" AutoEventWireup="true" CodeBehind="LoginPage.aspx.cs" Inherits="EventManagement_Project.LoginPage" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
       Label{
            color:white;
        }
        h4{
            color:white;
        }
        img{
            background-image:url('Images/png16.png');
            height:150px;
        }
    </style>
     <link href="https://cdn.jsdelivr.net/npm/sweetalert2@11.6.15/dist/sweetalert2.min.css" rel="stylesheet">

    <!-- SweetAlert2 JS -->
    <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11.6.15/dist/sweetalert2.min.js"></script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
   <div id="container" style="margin-top:5px; background-color: #f4f6f9; height: 100vh;">
    <div id="subContainer" class="d-flex justify-content-center align-items-center" style="height: 100%;">
        <div class="card shadow-lg" style="width: 400px; border-radius: 15px;">
            <div class="card-body">
                <div class="text-center">
                    <img src="Images/png16.png"  alt="Logo" class="mb-3"/>
                    <h4 class="mb-4" style="color: #333; font-weight: bold;">Log-In</h4>
                </div>
                
                <div class="form-group mb-3">
                    <asp:Label ID="Label1" CssClass="form-label" runat="server" Text="Email:" />
                    <asp:TextBox ID="logEmail" runat="server" CssClass="form-control" TextMode="Email" placeholder="Enter your email" />
                </div>

                <div class="form-group mb-4">
                    <asp:Label ID="Label2" CssClass="form-label" runat="server" Text="Password:" />
                    <asp:TextBox ID="logPass" runat="server" CssClass="form-control" TextMode="Password" placeholder="Enter your password" />
                </div>

                <div class="d-grid gap-2 mb-3">
                    <asp:Button ID="Button1" runat="server" Text="SUBMIT" CssClass="btn btn-primary" OnClick="Button1_Click" />
                </div>

                <div class="text-center">
                    <a href="Forgot.aspx" class="text-decoration-none" style="color: #007bff;">Forgot Password?</a>
                </div>
            </div>
        </div>
    </div>
</div>

</asp:Content>
