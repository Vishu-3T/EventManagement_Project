<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPage.Master" AutoEventWireup="true" CodeBehind="AboutPage.aspx.cs" Inherits="EventManagement_Project.AboutPage" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
     body {
      background-color: #eaeaea;
      font-family: 'Poppins', sans-serif;
      color: #333;
    }

    .hero-section {
      background: linear-gradient(135deg, #007bff, #00bcd4);
      color: white;
      text-align: center;
      padding: 140px 0;
      clip-path: polygon(0% 0%, 100% 0%, 100% 85%, 0% 100%);
    }

    .hero-section h1 {
      font-size: 3.8rem;
      font-weight: 700;
      margin-bottom: 20px;
    }

    .content-section {
      padding: 80px 20px;
    }

    .content-section h2 {
      color: #007bff;
      font-size: 2.8rem;
      margin-bottom: 30px;
    }

    .content-section p {
      font-size: 1.1rem;
      color: #555;
      line-height: 1.8;
    }

    .mission-section {
      background-color: #f8f9fa;
      padding: 80px 20px;
    }

    .team-section {
      background-color: white;
      padding: 80px 20px;
    }

    .team-member {
      text-align: center;
    }

    .team-member img {
      width: 140px;
      height: 140px;
      border-radius: 50%;
      object-fit: cover;
      margin-bottom: 15px;
    }

    .team-member h5 {
      font-size: 1.5rem;
      color: #007bff;
    }

    .team-member p {
      font-size: 1.1rem;
      color: #777;
    }
  </style>

</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    
  
  <div class="hero-section">
    <h1>Welcome to Our Event Management System</h1>
    <p>Turning your dreams into memorable events with elegance and perfection.</p>
  </div>

 
  <div class="container content-section">
    <h2>About Us</h2>
    <p>We are a passionate team of event planners dedicated to making every occasion unforgettable. Whether it’s a wedding, corporate event, birthday party, or an anniversary celebration, we offer tailored solutions to meet your needs. From concept to execution, we ensure every detail is managed with precision.</p>
  </div>

  <div class="mission-section">
    <div class="container">
      <h2>Our Mission</h2>
      <p>Our mission is to create extraordinary experiences that leave lasting impressions. We strive to bring your vision to life through innovative planning, creativity, and impeccable execution.</p>
    </div>
  </div>

  <div class="team-section">
    <div class="container">
      <h2>Meet Our Team</h2>
      <div class="row">
        <div class="col-md-4 team-member">
          <img src="Images/suraj.jpg" alt="Founder" />
          <h5>Suraj Hundare</h5>
          <p>Founder & CEO</p>
        </div>
        <div class="col-md-4 team-member">
          <img src="Images/Vishwa2.jpg" alt="Event Planner" />
          <h5>Vishwanath Tambat</h5>
          <p>Founder & Partner</p>
        </div>
      
      </div>
    </div>
  </div>

</asp:Content>
