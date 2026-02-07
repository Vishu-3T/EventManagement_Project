<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPage.Master" AutoEventWireup="true" CodeBehind="RegisterPage.aspx.cs" Inherits="EventManagement_Project.RegisterPage" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
      <!-- SweetAlert2 CSS -->
    <link href="https://cdn.jsdelivr.net/npm/sweetalert2@11.6.15/dist/sweetalert2.min.css" rel="stylesheet">

    <!-- SweetAlert2 JS -->
    <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11.6.15/dist/sweetalert2.min.js"></script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="mainContainer" style="width:1518px;background-color:gray;margin-top:55px; margin:0px ;background-image:url(Images/imgs22.jpg);background-size:cover">
    <div class="container"  style="width:1500px;margin-top:55px;"> 
                <div class="row" style="margin-left:30px;"  >
                 <div class="col-md-6 mx-auto" style="margin-bottom:10px;margin-top:10px;"  >
                     <div class="card" style="background: rgba(0,0,0,0.5);">
                         <div class="card-body" >
                             <div class="row">
                                 <div class="col">
                                     <center>
                                         <img src="Images/png10.png"  style="height:100px;width:100px;"/>
                                     </center>
                                 </div>
                             </div>
                             <div class="row">
                                 <div class="col">
                                     <center>
                                       <h4 style="color:white">Register</h4>
                                     </center>
                                 </div>
                             </div>
                             <div class="row">
                                 <div class="col">
                                    <div class="form-group">
                                        <asp:Label ID="Label1" CssClass="regLabel1" for="fullName" runat="server" Text="Name:" ForeColor="White"></asp:Label>    
                                 <asp:TextBox style="margin:0px" ID="fname" CssClass="form-control" name="fullName" placeholder="Full Name" runat="server"></asp:TextBox>
                                   
                                    </div>
                                 </div>
                             </div>
                             <div class="row">
                                 <div class="col">
                                     &nbsp;&nbsp;&nbsp;&nbsp;
                                     <asp:RequiredFieldValidator ForeColor="red"  ID="name" runat="server" ControlToValidate="fname" ErrorMessage="*Please enter your full name here.."  Height="20px"></asp:RequiredFieldValidator>
                                     <br />
                                     <asp:Label ID="Label2" CssClass="regLabel2" for="address" runat="server" Text="Address:" ForeColor="White"></asp:Label> 
                                    &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 
                                    <div class="form-group">
                                           
                                 <asp:TextBox ID="address"  TextMode="MultiLine" CssClass="form-control" name="address" placeholder="Address" runat="server"></asp:TextBox>
                                   
                                    </div>
                                 </div>
                             </div>
                               <div class="row">
                                 <div class="col">
                                     <asp:RequiredFieldValidator ForeColor="red" ID="addrs" runat="server" ControlToValidate="address" ErrorMessage="*Please,Enter your address here.."></asp:RequiredFieldValidator>
                                     <br />
                                     <asp:Label CssClass="regLabel" ID="Label3" for="email" runat="server" Text="Email:" ForeColor="White"></asp:Label> 
                                    <div class="form-group">
                                           
                                 <asp:TextBox ID="email" TextMode="Email" CssClass="form-control" name="email" placeholder="email" runat="server"></asp:TextBox>
                                   
                                    </div>
                                 </div>
                             </div>
                               <div class="row">
                                 <div class="col">
                                     <asp:RequiredFieldValidator ForeColor="red" ID="emls" runat="server" ControlToValidate="email" ErrorMessage="*Please,Enter your email here.."></asp:RequiredFieldValidator>
                                     <br />
                                     <asp:Label ID="Label4" CssClass="regLabel" for="contact" runat="server" Text="Contact:" ForeColor="White"></asp:Label> 
                                    <div class="form-group">
                                           
                                 <asp:TextBox ID="contact" TextMode="Phone" CssClass="form-control" name="contact" placeholder="contact" runat="server" ></asp:TextBox>
                                   
                                    </div>
                                 </div>
                             </div>
                              <div class="row">
                                 <div class="col">
                                     <asp:RequiredFieldValidator ForeColor="red" ID="num" runat="server" ControlToValidate="contact" ErrorMessage="*Please,Enter your contact number.."></asp:RequiredFieldValidator>
                                     <br />
                                     <asp:Label ID="Label5" CssClass="regLabel" for="password" runat="server" Text="Password:" ForeColor="White"></asp:Label> 
                                    <div class="form-group">
                                           
                                 <asp:TextBox ID="password" TextMode="Password" CssClass="form-control" name="password" placeholder="password" runat="server"></asp:TextBox>
                                   
                                    </div>
                                 </div>
                             </div>
                             <div class="row">
                                 <div class="col">
                                     <asp:RequiredFieldValidator ForeColor="red" ID="pass" runat="server" ControlToValidate="password" ErrorMessage="*Please ,Enter your password.."></asp:RequiredFieldValidator>
                                     <br />
                                     <asp:Button style="margin-left:200px ;font-weight:bold" class="btn btn-warning" ID="regbtn" runat="server" Text="SUBMIT" OnClick="regbtn_Click" />
                                 </div>
                             </div>
                         </div>
                     </div>
                 </div>


             </div>

    </div>
        </div>
</asp:Content>
