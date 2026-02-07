<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPage.Master" AutoEventWireup="true" CodeBehind="CateringServices.aspx.cs" Inherits="EventManagement_Project.CateringServices" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
      <style>
        #container{
           
    overflow-x: hidden;  Hide horizontal scroll 

           margin-top:30px;
        }
   
 .container-bg {
      background-image: url('Images/cat1.jpg');
      background-size: cover;
      background-position: center;
      height: 100vh;
      display: flex;
      justify-content: center;
      align-items: center;
      color: white;
      text-align: center;
    }

    .overlay {
      background-color: rgba(0, 0, 0, 0.6);
      padding: 60px;
      border-radius: 20px;
      max-width: 600px;
    }

    h1 {
      font-size: 3rem;
      margin-bottom: 20px;
    }

    p {
      font-size: 1.2rem;
      margin-bottom: 30px;
    }

    .quote {
      font-style: italic;
      color: #f8c146;
    }


.modal-content {
    background: #ffffff;
    color: #8B0000; 
    border-radius: 12px;
    border: 2px solid #8B0000;
    box-shadow: 0 5px 15px rgba(139, 0, 0, 0.3);
}

.modal-header {
    background: #333; 
    color: white;
    border-bottom: 2px solid #8B0000;
    text-align: center;
    font-size: 20px;
    font-weight: bold;
}

.modal-body label {
    color: #8B0000; 
    font-weight: bold;
}

.modal-footer {
    background: #f5f5f5; 
}

.modal-body input,
.modal-body select,
.modal-body textarea {
    width: 100%;
    padding: 10px;
    margin-top: 5px;
    border: 1px solid #A52A2A;
    border-radius: 5px;
    background: rgba(255, 255, 255, 0.9);
    color: #8B0000; 
}

.container {
    display: flex;
    justify-content: center;
    flex-wrap: wrap;
    gap: 20px;
}

.card {
    width: 260px;
    padding: 15px;
    border-radius: 10px;
    text-align: center;
    border: none;
    background: linear-gradient(135deg, #8B0000, #A52A2A, #FF6347); 
    box-shadow: 0 4px 10px rgba(0, 0, 0, 0.15);
    transition: transform 0.3s ease, box-shadow 0.3s ease;
    color: white;
}

.card:hover {
    transform: translateY(-5px);
    box-shadow: 0 6px 15px rgba(0, 0, 0, 0.2);
}

.form-check {
    display: flex;
    align-items: center;
    justify-content: flex-start;
    gap: 10px;
}

.form-check input[type="checkbox"] {
    transform: scale(1.2);
    accent-color: white;
}

#vegPanel, #nonVegPanel {
    background: #222; 
    padding: 10px;
    border-radius: 8px;
    margin-top: 10px;
}

#vegPanel label, #nonVegPanel label {
    color: white;
    font-weight: bold;
}

.form-check input[type="radio"] {
    accent-color: white; 
}

.modal-footer .btn {
    background: #8B0000;
    color: white;
    border: none;
    padding: 10px 15px;
    border-radius: 5px;
    font-weight: bold;
    transition: all 0.3s ease;
}

.modal-footer .btn:hover {
    background: #A52A2A; 
    box-shadow: 0 0 10px rgba(165, 42, 42, 0.5);
}


.row {
    display: flex;
    justify-content: center;
    flex-wrap: wrap;
    gap: 15px;
}

#vegPanel, #nonVegPanel {
    background: #333; 
    padding: 10px;
    border-radius: 8px;
    margin-top: 10px;
}

#vegPanel label, #nonVegPanel label {
    color: white;
    font-weight: bold;
}

.form-check label {
    color: white;
}


.form-check input[type="radio"] {
    accent-color: #8B0000; 
}

.card {
    width: 250px; 
    padding: 15px;
    border-radius: 10px;
    text-align: center;
    border: none;
    box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
    transition: transform 0.3s ease, box-shadow 0.3s ease;
}

.card:hover {
    transform: scale(1.05);
    box-shadow: 0 0 15px rgba(0, 0, 0, 0.2);
}


.modal-footer button,
.modal-footer .btn-primary {
    background: #8B0000;
    color: white;
    border: none;
    padding: 10px 15px;
    border-radius: 5px;
    transition: all 0.3s ease;
}

.modal-footer button:hover,
.modal-footer .btn-primary:hover {
    background: #A52A2A;
    box-shadow: 0 0 10px rgba(165, 42, 42, 0.5);
}

.modal-footer .btn {
    background: #8B0000; 
    color: white;
    border: none;
    padding: 10px 15px;
    border-radius: 5px;
    font-weight: bold;
    transition: all 0.3s ease;
}

.modal-footer .btn:hover {
    background: #A52A2A;
    box-shadow: 0 0 10px rgba(165, 42, 42, 0.5);
}

.modal-header .btn-close {
    background: white;
    opacity: 1;
    border-radius: 50%;
    padding: 5px;
    box-shadow: 0 0 5px rgba(255, 255, 255, 0.4);
}

.form-check {
    display: flex;
    align-items: center;
    gap: 10px;
}

.form-check input[type="checkbox"] {
    transform: scale(1.2);
    accent-color: #8B0000; 
}

.card {
    width: 260px; 
    padding: 15px;
    border-radius: 10px;
    text-align: center;
    border: none;
    background: #fff;
    box-shadow: 0 4px 10px rgba(0, 0, 0, 0.15);
    transition: transform 0.3s ease, box-shadow 0.3s ease;
}

.card:hover {
    transform: translateY(-5px);
    box-shadow: 0 6px 15px rgba(0, 0, 0, 0.2);
}

#vegPanel, #nonVegPanel {
    background: #333;
    padding: 10px;
    border-radius: 8px;
    margin-top: 10px;
}

#vegPanel label, #nonVegPanel label {
    color: white;
    font-weight: bold;
}

.form-check input[type="radio"] {
    accent-color: #8B0000; 
}


    </style>

    
    <script type="text/javascript">
    function toggleFoodOptions() {
      
        var selectedValue = document.querySelector('input[name$="rblFood"]:checked').value;
       
        var vegPanel = document.getElementById('vegPanel');
        var nonVegPanel = document.getElementById('nonVegPanel');
      
        if (selectedValue === "Veg") {
            vegPanel.style.display = "block";
            nonVegPanel.style.display = "none";
        } else if (selectedValue === "NonVeg") {
            vegPanel.style.display = "none";
            nonVegPanel.style.display = "block";
        } else if (selectedValue === "Both") {
            vegPanel.style.display = "block";
            nonVegPanel.style.display = "block";
        }
    }

        window.onload = function () {
            toggleFoodOptions();
            var myElement = document.getElementById("<%= addr.ClientID %>");
            if (myElement) {
                console.log("Element found: " + myElement.value);
            } else {
                console.error("Element not found!");
            }
        };

        function toggleFoodOptions() {
            var selectedValue = document.querySelector('input[name$="rblFood"]:checked')?.value;

            var vegPanel = document.getElementById('vegPanel');
            var nonVegPanel = document.getElementById('nonVegPanel');

            if (!vegPanel || !nonVegPanel) return;

            vegPanel.style.display = selectedValue === "Veg" || selectedValue === "Both" ? "block" : "none";
            nonVegPanel.style.display = selectedValue === "NonVeg" || selectedValue === "Both" ? "block" : "none";
        }

    </script>
 
<link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css" rel="stylesheet">

<link href="Bootstrap/css/bootstrap.min.css" rel="stylesheet" />

<link href="<%= ResolveUrl("~/css/all.min.css") %>" rel="stylesheet" />
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css" rel="stylesheet">
  
    <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11.6.15/dist/sweetalert2.min.js"></script>

</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
   

    <div class="container-bg">
    <div class="overlay">
      <h1>Exceptional Catering for Every Occasion</h1>
      <p>Delight your guests with our exquisite menu options, crafted to perfection. From lavish weddings to intimate gatherings, we make every meal memorable.</p>
      <p class="quote">"Food is not just fuel. It’s a celebration of life!"</p>
        <button type="button" id="book" class="btn btn-warning btn-lg" data-bs-toggle="modal" data-bs-target="#exampleModal">
  Book Catering Service
</button>
    </div>
  </div>

    
   
                    

<div class="modal fade" id="exampleModal" tabindex="-1" aria-labelledby="exampleModalLabel" aria-hidden="true">
  <div class="modal-dialog">
    <div class="modal-content">
      <div class="modal-header">
        <h1 class="modal-title fs-5" id="exampleModalLabel" >Catering Booking</h1>
        <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
      </div>
      <div class="modal-body">
       
          <asp:Label ID="Label1" runat="server" Text="Full Address"></asp:Label>
          <asp:TextBox ID="addr" runat="server" CssClass="form-control"></asp:TextBox>
          <br />

           <asp:Label ID="lblEventDate" runat="server" Text="📅 Event Date:"></asp:Label>
          <asp:TextBox ID="txtEventDate" runat="server" CssClass="form-control" TextMode="Date"></asp:TextBox>
          <br />

           <asp:Label ID="lblGuestCount" runat="server" Text="👥 Number of Guests:"></asp:Label>
          <asp:TextBox ID="txtGuestCount" runat="server" CssClass="form-control" TextMode="Number"></asp:TextBox>
          <br />

           <div class="form-row">
    <div class="col">
    
        <asp:Label ID="Label8" CssClass="regLabel1" for="foodPreference" runat="server" Text="🍔Food:" ForeColor="black"></asp:Label>
        <div class="form-group">
    
            <asp:RadioButtonList ID="rblFood" runat="server" CssClass="form-check" RepeatDirection="Horizontal" onchange="toggleFoodOptions()">
                <asp:ListItem class="fff" Text="Veg" Value="Veg"></asp:ListItem>
                <asp:ListItem class="fff" Text="Non-Veg" Value="NonVeg"></asp:ListItem>
                <asp:ListItem class="fff" Text="Both" Value="Both"></asp:ListItem>
            </asp:RadioButtonList>
            
      
            <div id="vegPanel" style="display: none;">
                <asp:Label ID="lblVegItems" runat="server" Text="✔ Select Veg Items:" ForeColor="green"></asp:Label>
                <asp:CheckBoxList ID="cblVegItems" runat="server" CssClass="form-check">
                    <asp:ListItem Text="✅ Paneer Tikka" Value="PaneerTikka"></asp:ListItem>
                    <asp:ListItem Text="✅ Mixed Veg Curry" Value="MixedVeg"></asp:ListItem>
                    <asp:ListItem Text="✅ Dal Makhani" Value="DalMakhani"></asp:ListItem>
                    <asp:ListItem Text="✅ Veg Biryani" Value="VegBiryani"></asp:ListItem>
                </asp:CheckBoxList>
            </div>

            <div id="nonVegPanel" style="display: none;">
                <asp:Label ID="lblNonVegItems" runat="server" Text="🍗 Select Non-Veg Items:" ForeColor="brown"></asp:Label>
                <asp:CheckBoxList ID="cblNonVegItems" runat="server" CssClass="form-check">
                    <asp:ListItem Text="🍗 Chicken Curry" Value="ChickenCurry"></asp:ListItem>
                    <asp:ListItem Text="🍗 Mutton Biryani" Value="MuttonBiryani"></asp:ListItem>
                    <asp:ListItem Text="🍗 Fish Fry" Value="FishFry"></asp:ListItem>
                    <asp:ListItem Text="🍗 Chicken Tandoori" Value="ChickenTandoori"></asp:ListItem>
                </asp:CheckBoxList>
            </div>

        </div>
    </div>
</div>

           <asp:Label ID="lblBeverage" runat="server" Text="🥤 Beverage Preference:"></asp:Label>
          <asp:DropDownList ID="ddlBeverage" runat="server" CssClass="form-control">
              <asp:ListItem Text="Select Beverage" Value=""></asp:ListItem>
              <asp:ListItem Text="Soft Drinks" Value="Soft Drinks"></asp:ListItem>
              <asp:ListItem Text="Juices" Value="Juices"></asp:ListItem>
              <asp:ListItem Text="Mocktails" Value="Mocktails"></asp:ListItem>
              <asp:ListItem Text="Alcoholic Beverages" Value="Alcoholic Beverages"></asp:ListItem>
          </asp:DropDownList>

        <asp:Label ID="lblInstructions" runat="server" Text="✍ Special Instructions:"></asp:Label>
          <asp:TextBox ID="txtInstructions" runat="server" CssClass="form-control" TextMode="MultiLine"></asp:TextBox>  

      </div>
      <div class="modal-footer">
        <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Close</button>
        
          <asp:Button ID="catbtn" runat="server"  CssClass="btn btn-primary" Text=" Pay & Book Now" OnClick="catbtn_Click" />
      </div>
    </div>
  </div>
</div>
</asp:Content>
