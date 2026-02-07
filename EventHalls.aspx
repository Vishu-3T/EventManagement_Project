<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPage.Master" AutoEventWireup="true" CodeBehind="EventHalls.aspx.cs" Inherits="EventManagement_Project.EventHalls" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
   <style>
    .hall-card img {
      height: 200px;
      object-fit: cover;
    }
  </style>
    <!-- SweetAlert2 CSS -->
    <link href="https://cdn.jsdelivr.net/npm/sweetalert2@11.6.15/dist/sweetalert2.min.css" rel="stylesheet">

    <!-- SweetAlert2 JS -->
    <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11.6.15/dist/sweetalert2.min.js"></script>
    
    <link href="Bootstrap/css/bootstrap.min.css" rel="stylesheet" />
    <script src="Bootstrap/js/bootstrap.min.js"></script>
    <script src="Bootstrap/js/jquery.min.js"></script>
    <script src="Bootstrap/js/jquery.slim.min.js"></script>
    <script src="Bootstrap/js/popper.min.js"></script>

</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
   <div class="container my-5">
    <h1 class="text-center mb-4">Explore Our Function Halls</h1>
    <div class="row">
      <!-- Hall 1 -->
      <div class="col-md-4 mb-4">
        <div class="card hall-card">
          <img src="Images/img36.jpg" class="card-img-top" alt="Hall 1">
          <div class="card-body">
            <h5 class="card-title">Grand Royal Hall</h5>
            <p class="card-text">Capacity: 500 Guests | Sound System: Yes | Hall Type: Indoor | Decorations: Premium | Chairs: 500</p>
          </div>
        </div>
      </div>

     
      <div class="col-md-4 mb-4">
        <div class="card hall-card">
          <img src="Images/img38.jpg" class="card-img-top" alt="Hall 2">
          <div class="card-body">
            <h5 class="card-title">Crystal Palace</h5>
            <p class="card-text">Capacity: 300 Guests | Sound System: Yes | Hall Type: Semi-Indoor | Decorations: Elegant | Chairs: 300</p>
          </div>
        </div>
      </div>

      <!-- Hall 3 -->
      <div class="col-md-4 mb-4">
        <div class="card hall-card">
          <img src="Images/img39.jpg" class="card-img-top" alt="Hall 3">
          <div class="card-body">
            <h5 class="card-title">Sunshine Banquet</h5>
            <p class="card-text">Capacity: 200 Guests | Sound System: No | Hall Type: Open Terrace | Decorations: Basic | Chairs: 200</p>
          </div>
        </div>
      </div>
    </div>
  </div>
     <div class="container my-5">
   
    <div class="row">
      <!-- Hall 1 -->
      <div class="col-md-4 mb-4">
        <div class="card hall-card">
          <img src="Images/img7.jpg" class="card-img-top" alt="Hall 1">
          <div class="card-body">
              <h5 class="card-title">Emerald Garden</h5>
            <p class="card-text">Capacity: 400 Guests | Sound System: Yes | Hall Type: Outdoor Garden | Decorations: Floral | Chairs: 400</p>
           </div>
        </div>
      </div>

     
      <div class="col-md-4 mb-4">
        <div class="card hall-card">
          <img src="Images/img8.jpg" class="card-img-top" alt="Hall 2">
          <div class="card-body">
          <h5 class="card-title">Diamond Convention Center</h5>
            <p class="card-text">Capacity: 600 Guests | Sound System: Yes | Hall Type: Indoor & Outdoor | Decorations: Luxury | Chairs: 600</p>
        </div>
        </div>
      </div>

      <!-- Hall 3 -->
      <div class="col-md-4 mb-4">
        <div class="card hall-card">
          <img src="Images/imgs14.jpg" class="card-img-top" alt="Hall 3">
          <div class="card-body">
        <h5 class="card-title">Blue Sapphire Hall</h5>
            <p class="card-text">Capacity: 350 Guests | Sound System: Yes | Hall Type: Indoor | Decorations: Elegant | Chairs: 350</p>
         </div>
        </div>
      </div>
    </div>
  </div>
</asp:Content>
