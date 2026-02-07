<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPage.Master" AutoEventWireup="true" CodeBehind="ServicesPage.aspx.cs" Inherits="EventManagement_Project.ServicesPage" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <link href="Bootstrap/css/bootstrap.min.css" rel="stylesheet" />
    <script src="Bootstrap/js/jquery.min.js"></script>
    <script src="Bootstrap/js/jquery.slim.min.js"></script>
    <script src="Bootstrap/js/popper.min.js"></script>
    <script src="Bootstrap/js/jquery.validate.min.js"></script>
    <script src="Bootstrap/js/bootstrap.bundle.min.js"></script>


<!-- SweetAlert2 -->
<link href="https://cdn.jsdelivr.net/npm/sweetalert2@11.6.15/dist/sweetalert2.min.css" rel="stylesheet">
<script src="https://cdn.jsdelivr.net/npm/sweetalert2@11.6.15/dist/sweetalert2.min.js"></script>

  
    <style>
   body {
    padding-top:65px; /* Adjust if needed */
    overflow-x: hidden; /* Prevent horizontal scrolling */
    }
    .container, #ContentPlaceHolder1, #rptEvents {
    margin-top: 100px !important; /* Force spacing */
}

            .container, .row {
              margin: 0 auto;
          max-width: 100%;
          overflow: hidden;
                    }

    .card-title{
        text-transform:uppercase;
        font-size:22px;
    }
    .fff{
        margin:20px;
    }
   /* Improve Modal Appearance */
.modal-content {
    border-radius: 12px;
    box-shadow: 0px 4px 10px rgba(0, 0, 0, 0.2);
}

/* Modal Title */
.modal-header {
    background-color: #007bff;
    color: white;
    border-top-left-radius: 12px;
    border-top-right-radius: 12px;
}

/* Close Button */
.modal-header .btn-close {
    color: white;
}

/* Modal Input Fields */
.modal-body .form-control {
    border-radius: 8px;
    padding: 10px;
    font-size: 16px;
}

/* Submit Button */
.btn-warning {
    background-color: #ff9800;
    border: none;
    font-size: 18px;
    border-radius: 8px;
}

.btn-warning:hover {
    background-color: #e68900;
}

/* Close Button */
.btn-secondary {
    border-radius: 8px;
}

#rptEvents {
    margin-top: 80px;
}

    </style>

  


</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
   <asp:ScriptManager ID="ScriptManager1" runat="server" />

   <asp:Repeater ID="rptEvents" runat="server" OnItemCommand="rptEvents_ItemCommand">
    <HeaderTemplate>
        <div class="row">
    </HeaderTemplate>

    <ItemTemplate>
        <div class="col-lg-4 col-md-6 mb-4">
            <div class="card shadow-lg h-100" style="border-radius: 16px; overflow: hidden;">
                <img src='<%# Eval("ImageUrl") %>' class="card-img-top img-fluid object-fit-cover" style="height: 200px;" alt="Event Image">
                <div class="card-body">
                    <h4 class="card-title text-primary fw-bold"><%# Eval("EventName") %></h4>
                    <p class="card-text text-muted"><%# Eval("Description") %></p>
                    <p class="text-secondary"><small>Last updated: <%# Eval("LastUpdated", "{0:MMM dd, yyyy}") %></small>
                   <asp:Button ID="btnBook" runat="server" 
    Text='<%# "Book Now (₹ " + Eval("Price", "{0:N0}") + ")" %>'
    CssClass="btn btn-success w-100 mt-2"
    OnClientClick='<%# "showBookingModal(\"" + Eval("EventName") + "\", \"" + Eval("Price") + "\"); return false;" %>' />


                </div>
            </div>
        </div>
    </ItemTemplate>

    <FooterTemplate>
        </div>
    </FooterTemplate>
</asp:Repeater>
 <!-- Event Booking Modal -->
<div class="modal fade" id="exampleModal" tabindex="-1" aria-labelledby="exampleModalLabel" aria-hidden="true">
    <div class="modal-dialog modal-dialog-scrollable">
        <div class="modal-content">

            <!-- Modal Header -->
            <div class="modal-header">
                <h5 class="modal-title" id="exampleModalLabel">Event Booking</h5>
              <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>

            </div>

            <!-- Modal Body -->
            <div class="modal-body">
                <!-- Hidden Fields -->
                <asp:HiddenField ID="hfEventName" runat="server" />
                <asp:HiddenField ID="hfPrice" runat="server" />

                <!-- Event Name Input -->
                <div class="mb-3">
                    <label>Event Name:</label>
                    <asp:TextBox ID="txtEventName" runat="server" CssClass="form-control" ReadOnly="true"></asp:TextBox>
                </div>

                <!-- Price Input -->
                <div class="mb-3">
                    <label>Price:</label>
                    <asp:TextBox ID="txtPrice" runat="server" CssClass="form-control" ReadOnly="true"></asp:TextBox>
                </div>

                <!-- Event Date Input -->
                <div class="mb-3">
                    <label>Event Date:</label>
                    <asp:TextBox ID="txtEventDate" runat="server" CssClass="form-control" TextMode="Date"></asp:TextBox>
                </div>

                <!-- Number of People Input -->
                <div class="mb-3">
                    <label>Number of People:</label>
                    <asp:TextBox ID="txtPeople" TextMode="Number" runat="server" CssClass="form-control" placeholder="Enter Number of People"></asp:TextBox>
                </div>

                <!-- Address Input -->
                <div class="mb-3">
                    <label>Address:</label>
                    <asp:TextBox ID="txtAddress" TextMode="MultiLine" CssClass="form-control" placeholder="Enter Address" runat="server"></asp:TextBox>
                </div>

                <!-- Contact Input -->
                <div class="mb-3">
                    <label>Contact:</label>
                    <asp:TextBox ID="txtContact" TextMode="Phone" CssClass="form-control" placeholder="Enter Contact Number" runat="server"></asp:TextBox>
                </div>
            </div>

            <!-- Modal Footer -->
            <div class="modal-footer">
                
               <button type="button" class="btn btn-secondary" onclick="closeModal()">Close</button>


                <asp:Button CssClass="btn btn-warning fw-bold" ID="btnSubmitBooking" runat="server" Text="Submit Booking" OnClick="btnSubmitBooking_Click" />
            </div>

        </div>
    </div>
</div>

     <script type="text/javascript">
         function showBookingModal(eventName, price) {
             console.log("Function Called! Event: " + eventName + ", Price: " + price); // Debugging

             // Set ASP.NET controls inside the modal
             document.getElementById('<%= hfEventName.ClientID %>').value = eventName;
        document.getElementById('<%= hfPrice.ClientID %>').value = price;

        document.getElementById('<%= txtEventName.ClientID %>').value = eventName;
        document.getElementById('<%= txtPrice.ClientID %>').value = price;

             var modal = new bootstrap.Modal(document.getElementById("exampleModal"));
             modal.show();
         }

       
      

     </script>
  <script>
      function closeModal() {
          var modalElement = document.getElementById("exampleModal");
          var modalInstance = bootstrap.Modal.getInstance(modalElement); // Get modal instance
          if (modalInstance) {
              modalInstance.hide();
          } else {
              var newModal = new bootstrap.Modal(modalElement);
              newModal.hide();
          }
      }
  </script>



</asp:Content>
