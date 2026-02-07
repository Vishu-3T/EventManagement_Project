<%@ Page Title="" Language="C#" MasterPageFile="~/Organizer.Master" AutoEventWireup="true" CodeBehind="Package.aspx.cs" Inherits="EventManagement_Project.Package" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
     <style>
      
.form-container {
            position: absolute;
            top: 50%;
            left: 50%;
            transform: translate(-50%, -50%);
            width: 100%;
            max-width: 400px;  
            height: 500px;  
            padding: 20px;
            background: #fff;
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
            border-radius: 8px;
            overflow-y: auto; 
        }
        h4 {
            text-align: center;
            margin-bottom: 12px;
            font-size: 18px;
            color: #333;
        }
       .form-label {
            font-weight: bold;
            font-size: 14px;
            color: #555;
            margin-bottom: 5px;
        }

        .form-control {
            width: 100%;
            height: 30px; 
            padding: 6px; 
            border-radius: 4px;
            border: 1px solid #ccc;
            font-size: 13px;
            margin-bottom: 15px;
        }
        .form-group{
            height:40px;
        }
     
        .button-group {
            display: flex;
            justify-content: space-between;
            margin-top: 10px;
        }

   
        .btn {
            padding: 6px 12px; 
            border-radius: 4px;
            font-size: 13px;
            cursor: pointer;
            transition: 0.3s;
        }

        .btn-primary {
            background-color: #007bff;
            color: white;
        }

        .btn-primary:hover {
            background-color: #0056b3;
        }

        .btn-secondary {
            background-color: #6c757d;
            color: white;
        }

        .btn-secondary:hover {
            background-color: #5a6268;
        }

        @media (max-width: 576px) {
            .form-container {
                width: 100%;
                max-width: 350px;
            }

            .button-group {
                flex-direction: column;
                align-items: center;
            }

            .btn {
                width: 100%;
                margin-bottom: 10px;
            }
        }

    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <center>

            <h2 style="margin-top:60px;color:black;font-family:Arial;font-weight:bold;">Package Bookings</h2>
        </center>
      <asp:Button ID="Btn1" class="btn btn-primary justify-content-center " runat="server" Text="Show All Packages" OnClick="Btn1_Click"/>
        <asp:Button ID="Btn2" class="btn btn-primary  "  runat="server" Text="Show Booking Packages" OnClick="Btn2_Click"/>
        <asp:Button ID="Button3" runat="server" Text="Package Report"   class="btn btn-primary  " PostBackUrl="~/PackageReport.aspx"  />


   <div  id="container" style="margin-left:150px; margin-top:160px;" class="container d-flex justify-content-center mt-4 mb-4 p-3">
    <asp:GridView ID="gvBookings" runat="server" Visible="false" AutoGenerateColumns="false" CssClass="table table-bordered table-hover table-striped text-center" OnRowCommand="gvBookings_RowCommand">
          <HeaderStyle CssClass="table-light"/>
    <RowStyle CssClass="align-middle"/>
    <Columns>
        <asp:BoundField DataField="booking_id" HeaderText="Booking ID" />
        <asp:BoundField DataField="customer_id" HeaderText="Customer ID" />
        <asp:BoundField DataField="customer_name" HeaderText="Customer Name" />
        <asp:BoundField DataField="package_id" HeaderText="Package ID" />
        <asp:BoundField DataField="event_name" HeaderText="Event Name" />
        <asp:BoundField DataField="price" HeaderText="Price" DataFormatString="{0:C}" />
        <asp:BoundField DataField="booking_date" HeaderText="Booking Date" DataFormatString="{0:MM/dd/yyyy}" />
                        <asp:BoundField DataField="status" HeaderText="Status" />

         
       <asp:TemplateField HeaderText="Action">
            <ItemTemplate>
           
                <asp:Button ID="btnApprove" runat="server" Text="Approve" CommandName="Approve" 
                    CommandArgument='<%# Eval("booking_id") %>' CssClass="btn btn-primary btn-sm" 
                    Visible='<%# !string.IsNullOrEmpty(Convert.ToString(Eval("status"))) && Convert.ToString(Eval("status")) == "Pending" %>' />

                <asp:Button ID="btnCancel" runat="server" Text="Cancel" CommandName="Cancel" 
                    CommandArgument='<%# Eval("booking_id") %>' CssClass="btn btn-danger btn-sm" 
                    Visible='<%# !string.IsNullOrEmpty(Convert.ToString(Eval("status"))) && Convert.ToString(Eval("status")) == "Pending" %>' />
            </ItemTemplate>
        </asp:TemplateField>
    </Columns>
</asp:GridView>
       </div>


    
     <div id="container2" style="margin-left:150px; margin-top:160px;" class="container d-flex flex-column align-items-center mt-4 mb-4 p-3">
      
    <asp:GridView ID="gvEventPackages" DataKeyNames="package_id" runat="server" AutoGenerateColumns="False" 
        CssClass="table table-bordered table-hover" 
        OnRowCommand="gvEventPackages_RowCommand" 
        OnRowDeleting="gvEventPackages_RowDeleting" 
       >
        <HeaderStyle CssClass="bg-primary text-white" />
        <RowStyle CssClass="text-center align-middle" />
        <Columns>
            <asp:BoundField DataField="event_name" HeaderText="Event Name" ItemStyle-CssClass="fw-bold" />
            <asp:BoundField DataField="key_features" HeaderText="Key Features" />
            <asp:BoundField DataField="catering" HeaderText="Catering" />
            <asp:BoundField DataField="hall" HeaderText="Hall" />
            <asp:BoundField DataField="sound_system" HeaderText="Sound System" />
            <asp:TemplateField HeaderText="Price">
                <ItemTemplate>₹<%# Eval("price", "{0:N0}") %></ItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="Image">
                <ItemTemplate>
                    <img src='<%# Eval("image_url") %>' alt="Event Image" class="img-fluid rounded" style="max-height: 100px;" />
                </ItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="Actions">
                <ItemTemplate>
<asp:Button ID="btnEdit" runat="server" Text="Edit" 
    CommandName="EditPackage" 
    CommandArgument='<%# Eval("package_id") %>' 
    CssClass="btn btn-warning btn-sm me-2" />

                    <asp:Button ID="btnDelete" runat="server" Text="Delete" CommandName="Delete" CommandArgument='<%# Eval("package_id") %>' CssClass="btn btn-danger btn-sm" OnClientClick="return confirm('Are you sure you want to delete this package?');" />
                </ItemTemplate>
            </asp:TemplateField>
        </Columns>
    </asp:GridView>

  
</div>

      
    <div id="main" style="margin-left:380px;margin-top:0px;width:400px;">
        
    <div class="card shadow-lg p-4 mt-3" id="mydiv"  runat="server">
        <h4 class="text-center mb-3">Add Event Package</h4>
        <asp:HiddenField ID="hfPackageID" runat="server" />
        
        <div class="form-group">
            <label class="form-label">Event Name</label>
            <asp:TextBox ID="txtEventName" runat="server" CssClass="form-control"></asp:TextBox>
        </div>
        <div class="form-group">
            <label class="form-label">Key Features</label>
            <asp:TextBox ID="txtKeyFeatures" runat="server" CssClass="form-control"></asp:TextBox>
        </div>
        <div class="form-group">
            <label class="form-label">Catering</label>
            <asp:TextBox ID="txtCatering" runat="server" CssClass="form-control"></asp:TextBox>
        </div>
        <div class="form-group">
            <label class="form-label">Hall</label>
            <asp:TextBox ID="txtHall" runat="server" CssClass="form-control"></asp:TextBox>
        </div>
      <div class="form-group">
            <label class="form-label">Sound System</label>
            <asp:TextBox ID="txtSoundSystem" runat="server" CssClass="form-control"></asp:TextBox>
        </div>
        <div class="form-group">
            <label class="form-label">Price</label>
            <asp:TextBox ID="txtPrice" runat="server" CssClass="form-control"></asp:TextBox>
        </div>
         <div class="form-group">
            <label class="form-label">Image URL</label>
            <asp:TextBox ID="txtImageUrl" runat="server" CssClass="form-control"></asp:TextBox>
        </div>

       <div class="button-group">
            <asp:Button ID="btnSave" runat="server" Text="Save" CssClass="btn btn-primary" OnClick="btnSave_Click" />
            <asp:Button ID="btnClear" runat="server" Text="Clear" CssClass="btn btn-secondary" OnClick="btnClear_Click" />
        </div>
    </div>
  
        </div>

</asp:Content>
