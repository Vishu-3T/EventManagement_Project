<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPage.Master" AutoEventWireup="true" CodeBehind="Forgot.aspx.cs" Inherits="EventManagement_Project.Forgot" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
      
      <link href="https://cdn.jsdelivr.net/npm/sweetalert2@11.6.15/dist/sweetalert2.min.css" rel="stylesheet">
    <!-- SweetAlert2 JS -->
    <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11.6.15/dist/sweetalert2.min.js"></script>

    <style>
        
        .container {
            max-width: 450px;
            margin: 100px ;
            padding: 50px;
            margin-left:540px;
            background-color:lavenderblush;
            border-radius: 16px;
            box-shadow: 0px 8px 42px rgba(0, 0, 0, 0.2);
            text-align: center;
        }

        h2 {
            color: #333;
            font-size: 28px;
            margin-bottom: 20px;
        }

        .form-group {
            margin-bottom: 20px;
            text-align: left;
        }

        .form-group label {
            font-weight: bold;
            display: block;
            margin-bottom: 8px;
        }

        .form-control {
            width: 100%;
            padding: 12px;
            font-size: 14px;
            border: 1px solid #ccc;
            border-radius: 8px;
            box-sizing: border-box;
            transition: border 0.3s;
        }

        .form-control:focus {
            border-color: #4CAF50;
            outline: none;
        }

        .btn-reset {
            width: 100%;
            padding: 12px;
            background-color: #4CAF50;
            color: white;
            border: none;
            border-radius: 8px;
            cursor: pointer;
            font-size: 16px;
            transition: background 0.3s;
        }

        .btn-reset:hover {
            background-color: #45A049;
        }

        .error-message {
            color: red;
            margin-top: 10px;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
   
        <div class="container">
        <h2>Forgot Password</h2>  
        <asp:Label ID="lblMessage" runat="server" CssClass="error-message" ForeColor="Red"></asp:Label>

             <div class="form-group">
            <label for="txtEmail">Email Address</label>
        <asp:TextBox ID="txtEmail" CssClass="form-control" runat="server" Placeholder="Enter your email" required="true"></asp:TextBox>
     </div>

          <div class="form-group">
            <label for="txtNewPassword">New Password</label>
        <asp:TextBox ID="txtNewPassword" CssClass="form-control" runat="server" Placeholder="Enter new password" TextMode="Password" required="true"></asp:TextBox>
              </div>
        <div class="form-group">
            <label for="txtConfirmPassword">Confirm Password</label>
        <asp:TextBox ID="txtConfirmPassword" CssClass="form-control" runat="server" Placeholder="Confirm new password" TextMode="Password" required="true"></asp:TextBox>
            </div>

        <asp:Button ID="btnReset" runat="server" CssClass="btn-reset" Text="Reset Password" OnClick="btnReset_Click"  />
    </div>
   
</asp:Content>
