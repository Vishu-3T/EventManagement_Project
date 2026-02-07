<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPage.Master" AutoEventWireup="true" CodeBehind="ContactUs.aspx.cs" Inherits="EventManagement_Project.ContactUs" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
         <!-- SweetAlert2 CSS -->
    <link href="https://cdn.jsdelivr.net/npm/sweetalert2@11.6.15/dist/sweetalert2.min.css" rel="stylesheet">

    <!-- SweetAlert2 JS -->
    <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11.6.15/dist/sweetalert2.min.js"></script>
    <style>
        body {
      background-color: #f5f7fa;
      font-family: 'Poppins', sans-serif;
    }

    .hero-section {
      background: linear-gradient(135deg, #007bff, #00bcd4);
      color: white;
      text-align: center;
      padding: 140px 0;
    }

    .hero-section h1 {
      font-size: 3.5rem;
      font-weight: 700;
    }

    .contact-section {
      padding: 80px 0;
      background-color: white;
    }

    .contact-info h4 {
      color: #007bff;
      font-weight: 600;
    }

    .contact-form label {
      font-weight: 500;
    }

    .contact-form input, .contact-form textarea {
      border-radius: 8px;
      margin-bottom: 20px;
    }

    .contact-form button {
      background-color: #007bff;
      color: white;
      font-weight: 600;
      border-radius: 8px;
      padding: 12px 24px;
    }

    .contact-form button:hover {
      background-color: #0056b3;
    }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="hero-section">
    <h1>Contact Us</h1>
    <p>We'd love to hear from you! Reach out for inquiries, feedback, or event planning assistance.</p>
  </div>

  <div class="container contact-section">
    <div class="row">
      <div class="col-md-6 contact-info">
        <h4>Contact Information</h4>
        <p><strong>Address:</strong> Near DYP College , Kadamvadi ,Kolhapur-416003   </p>
        <p><strong>Phone:</strong> +91 7397850010        </p>
        <p><strong>Email:</strong> info@eventmanagement.com</p>
        <p><strong>Working Hours:</strong> Mon - Fri: 9:00 AM - 6:00 PM</p>
      </div>

      <div class="col-md-6">
        <h4>Send Us a Message</h4>
        <asp:Panel ID="pnlContactForm" runat="server" CssClass="contact-form">
          <label for="name">Name</label>
          <asp:TextBox ID="txtName" runat="server" CssClass="form-control" placeholder="Your Name" required="true"></asp:TextBox>

          <label for="email">Email</label>
          <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control" TextMode="Email" placeholder="Your Email" required="true"></asp:TextBox>

          <label for="message">Message</label>
          <asp:TextBox ID="txtMessage" runat="server" CssClass="form-control" TextMode="MultiLine" Rows="5" placeholder="Your Message" required="true"></asp:TextBox>

          <asp:Button ID="btnSubmit" runat="server" CssClass="btn btn-primary" Text="Send Message" OnClick="btnSubmit_Click"  />
        </asp:Panel>
      </div>
    </div>
  </div>
</asp:Content>
