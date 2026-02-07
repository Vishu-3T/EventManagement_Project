<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPage.Master" AutoEventWireup="true" CodeBehind="OfferPackages.aspx.cs" Inherits="EventManagement_Project.OfferPackages" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
  
    <style>
/* Main container styling */
/* General Styles */
/* Main container styling */
/* Container to make items display in rows */
.repeater-container {
    margin-top:55px;
    display: flex;
    flex-wrap: wrap;
    justify-content: space-between; /* Distributes items evenly */
    gap: 20px; /* Adjust space between items */
    max-width: 1200px;
    margin: auto;
    padding: 30px;
}
body{
    padding-top:35px;
}

/* Each item (card) takes up 1/3 of the row */
.grid-item {
    width: calc(33.333% - 20px); /* 3 items per row with spacing */
    min-width: 300px; /* Prevents items from becoming too small */
}

/* Responsive Design */
@media (max-width: 992px) { /* Tablets */
    .grid-item {
        width: calc(50% - 20px); /* 2 items per row */
    }
}

@media (max-width: 768px) { /* Mobile */
    .grid-item {
        width: 100%; /* 1 item per row */
    }
}



/* Package Card */
.package-card {
    border-radius: 12px;
    overflow: hidden;
    background: #ffffff;
    box-shadow: 0 8px 16px rgba(0, 0, 0, 0.1);
    transition: transform 0.3s ease, box-shadow 0.3s ease;
    padding-bottom: 10px;
}

.package-card:hover {
    transform: translateY(-5px);
    box-shadow: 0 10px 25px rgba(0, 0, 0, 0.15);
}

/* Card Image */
.card-img {
    width: 100%;
    height: 320px;
    object-fit: cover;
    border-bottom: 3px solid #007bff;
}

/* Card Body */
.grid-item {
    width: 30%;
    max-width: 350px;
}

/* Reduce image height */
.card-img {
    height: 220px; /* Decreased from 320px */
    object-fit: cover;
}

/* Reduce padding inside the card */
.card-body {
    padding: 12px; /* Reduced from 20px */
}

.card-title {
    font-size: 1.2rem; /* Slightly smaller title */
    margin-bottom: 6px;
}

.card-text {
    font-size: 0.9rem; /* Smaller text */
    margin-bottom: 5px;
}

/* Reduce button size */
.btn-primary {
    padding: 8px;
    font-size: 0.9rem;
}

/* Adjust price text */
.text-success {
    font-size: 1.2rem; /* Decreased from 1.4rem */
}


.btn-primary:hover {
    background-color: #0056b3;
}

/* GridView Table Styling */
.table-responsive {
    border: none;
}

.table-responsive table {
    border: none;
    border-collapse: collapse;
    width: 100%;
}

.table-responsive th,
.table-responsive td {
    border: none;
    padding: 8px;
    text-align: left;
}

/* Modal Styling */
.modal-content {
    border-radius: 10px;
    box-shadow: 0 10px 30px rgba(0, 0, 0, 0.2);
}

.modal-header {
    background-color: #007bff;
    color: white;
    border-bottom: none;
    padding: 15px;
}

.modal-title {
    font-weight: 600;
    font-size: 1.3rem;
}

.modal-body {
    font-size: 1rem;
    color: #333;
    padding: 20px;
}

.modal-footer {
    border-top: none;
    padding: 15px;
}

.close {
    color: white;
    opacity: 0.8;
    font-size: 1.4rem;
}

.close:hover {
    opacity: 1;
}

/* Responsive Design */
@media (max-width: 768px) {
    .grid-item {
        width: 100%;
        padding: 10px;
    }

    .card-img {
        height: 250px;
    }

    .package-card {
        box-shadow: none;
    }

    .modal-dialog {
        max-width: 90%;
    }
}


    </style>
        <!-- jQuery (Ensure it's included first) -->
<script src="https://code.jquery.com/jquery-3.5.1.min.js"></script>
    <script src="Bootstrap/js/popper.min.js"></script>
    <script src="Bootstrap/js/jquery.min.js"></script>
    <script src="Bootstrap/js/jquery.slim.min.js"></script>

<!-- Bootstrap JS -->
<script src="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/js/bootstrap.min.js"></script>

<!-- Optional: Bootstrap CSS (for styling) -->
<link href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css" rel="stylesheet">

    <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11.6.15/dist/sweetalert2.min.js"></script>

    <link href="<%= ResolveUrl("~/css/all.min.css") %>" rel="stylesheet" />
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css" rel="stylesheet">
      
    <!-- SweetAlert2 CSS -->
    <link href="https://cdn.jsdelivr.net/npm/sweetalert2@11.6.15/dist/sweetalert2.min.css" rel="stylesheet">

    <!-- SweetAlert2 JS -->
    <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11.6.15/dist/sweetalert2.min.js"></script>
   

<script>
    function openModal(packageId, eventName) {
        // Update modal content with package info
        $('#exampleModalLabel').text('Booking: ' + eventName);
        $('#modalBody').html('<p>Package ID: ' + packageId + '</p>');

        // Open the Bootstrap modal
        $('#exampleModal').modal('show');
    }
</script>
    
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
   
<%--    <asp:GridView ID="gvPackages" runat="server" AutoGenerateColumns="false"
    CssClass="table-responsive" OnRowCommand="gvPackages_RowCommand">
    <Columns>
        <asp:TemplateField>
            <ItemTemplate>
                <div class="grid-item">
                    <div class="card package-card">
                        <img src='<%# Eval("image_url") %>' alt="Package Image" class="card-img-top card-img" />
                        <div class="card-body">
                            <h5 class="card-title"><%# Eval("event_name") %></h5>
                            <p><strong>Features:</strong> <%# Eval("key_features") %></p>
                            <p><strong>Catering:</strong> <%# Eval("catering") %></p>
                            <p><strong>Hall:</strong> <%# Eval("hall") %></p>
                            <p><strong>Sound System:</strong> <%# Eval("sound_system") %></p>
                            <p class="text-success"><strong>Price:</strong> &#8377;<%# Eval("price", "{0:N2}") %></p>
                            <asp:Label ID="lblEventName" runat="server" Text='<%# Eval("event_name") %>' Visible="false"></asp:Label>
                            <asp:Label ID="lblPrice" runat="server" Text='<%# Eval("price", "{0:N2}") %>' Visible="false"></asp:Label>
                            <!-- Book Package Button -->
                            <asp:Button ID="btnBookPackage" runat="server" Text="Book Package"
                                CssClass="btn btn-primary w-100"
                                CommandName="BookPackage"
                                CommandArgument='<%# Eval("package_id") %>' />
                        </div>
                    </div>
                </div>
            </ItemTemplate>
        </asp:TemplateField>
    </Columns>
</asp:GridView>--%>

    <div class="repeater-container">
    <asp:Repeater ID="rptPackages" runat="server" OnItemCommand="rptPackages_ItemCommand">
    <ItemTemplate>
        <div class="grid-item">
            <div class="card package-card">
                <img src='<%# Eval("image_url") %>' alt="Package Image" class="card-img-top card-img" />
                <div class="card-body">
                    <h5 class="card-title"><%# Eval("event_name") %></h5>
                    <p><strong>Features:</strong> <%# Eval("key_features") %> </p>
                    <p><strong>Catering:</strong> <%# Eval("catering") %></p>
                    <p><strong>Hall:</strong> <%# Eval("hall") %></p>
                    <p><strong>Sound System:</strong> <%# Eval("sound_system") %></p>
                    <p class="text-success"><strong>Price:</strong> &#8377;<%# Eval("price", "{0:N2}") %></p>
                    <asp:Label ID="lblEventName" runat="server" Text='<%# Eval("event_name") %>' Visible="false"></asp:Label>
                    <asp:Label ID="lblPrice" runat="server" Text='<%# Eval("price") %>' Visible="false"></asp:Label>

                    <asp:Button ID="btnBookPackage" runat="server" Text="Book Package"
                        CssClass="btn btn-primary w-100" 
                        CommandName="BookPackage"
                        CommandArgument='<%# Eval("package_id") %>' />
                </div>
            </div>
        </div>
    </ItemTemplate>
</asp:Repeater>
        </div>


    <!-- Modal -->
    <div class="modal fade" id="bookingModal" tabindex="-1" aria-labelledby="bookingModalLabel" aria-hidden="true">
        <div class="modal-dialog">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title" id="bookingModalLabel">Confirm Your Booking</h5>
                    <button type="button" class="close" data-dismiss="modal" aria-label="Close">
                        <span aria-hidden="true">&times;</span>
                    </button>
                </div>
                <div class="modal-body">
                    <p><strong>Event Name:</strong> <span id="modalEventName"></span></p>
                    <p><strong>Price:</strong> &#8377;<span id="modalPrice"></span></p>
                    <asp:HiddenField ID="hfPackageId" runat="server" />
                    <asp:HiddenField ID="hfEventName" runat="server" />
                    <asp:HiddenField ID="hfPrice" runat="server" />
                    <center>
        <img src="Images/payment.jpg" style="height:150px;width:150px;" />
                    </center>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-secondary" data-dismiss="modal">Close</button>
                  <asp:Button ID="btnConfirmBooking" runat="server" Text=" Pay & Confirm Booking" CssClass="btn btn-primary" OnClick="btnConfirmBooking_Click"
                       />
                </div>
            </div>
        </div>
    </div>

 
</asp:Content>
