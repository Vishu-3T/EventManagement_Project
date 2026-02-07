<%@ Page Title="" Language="C#" MasterPageFile="~/Organizer.Master" AutoEventWireup="true" CodeBehind="EventBooking.aspx.cs" Inherits="EventManagement_Project.EventBooking" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .container {
    max-width: 900px;
    margin-top: 30px;
}

.card {
    border-radius: 10px;
    background-color: #f9f9f9;
    box-shadow: 0px 4px 6px rgba(0, 0, 0, 0.1);
}

.card-title {
    font-size: 1.25rem;
    color: #333;
}

.text-center {
    text-align: center;
}

.mb-3 {
    margin-bottom: 1rem;
}

.form-control {
    border-radius: 5px;
    border: 1px solid #ced4da;
    padding: 10px;
    font-size: 1rem;
    transition: border-color 0.3s;
}

.form-control:focus {
    border-color: #007bff;
    box-shadow: 0 0 5px rgba(0, 123, 255, 0.5);
}

.btn-primary {
    background-color: #007bff;
    border-color: #007bff;
    padding: 10px 20px;
    font-size: 1rem;
    border-radius: 5px;
    transition: background-color 0.3s;
}

.btn-primary:hover {
    background-color: #0056b3;
    border-color: #0056b3;
}


      .container {
        max-width: 900px;
        margin-top: 30px;
    }

    .card {
        border-radius: 10px;
        background-color: #f9f9f9;
        box-shadow: 0px 4px 6px rgba(0, 0, 0, 0.1);
    }

    .card-title {
        font-size: 1.25rem;
        color: #333;
    }

    .text-center {
        text-align: center;
    }

    .mb-3 {
        margin-bottom: 1rem;
    }

    .form-control {
        border-radius: 5px;
        border: 1px solid #ced4da;
        padding: 10px;
        font-size: 1rem;
        transition: border-color 0.3s;
    }

    .form-control:focus {
        border-color: #007bff;
        box-shadow: 0 0 5px rgba(0, 123, 255, 0.5);
    }

    .btn-primary {
        background-color: #007bff;
        border-color: #007bff;
        padding: 10px 20px;
        font-size: 1rem;
        border-radius: 5px;
        transition: background-color 0.3s;
    }

    .btn-primary:hover {
        background-color: #0056b3;
        border-color: #0056b3;
    }

   
    #GridView1 {
        float: left; 
        width: 80%; 
        margin-left: 20px;
    }

    .gridview-container {
        margin-left: 10px;
        margin-right: 10px;
    }

    .gridview-container table {
        width: 100%; 
    }
    #Button1{
        width:100px;
        height:50px;
    }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    
    <center>
            <h2 style="margin-top:60px;color:black;font-family:Arial;font-weight:bold;">Event Bookings</h2>
        </center>
         <asp:Button ID="booking" class="btn btn-primary justify-content-center " runat="server" Text="Show All Bookings" OnClick="booking_Click" />
        <asp:Button ID="addEvent" class="btn btn-primary  "  runat="server" Text="Show All Events" OnClick="addEvent_Click" />
    <asp:Button ID="Button1" runat="server" Text="Events Report" class="btn btn-primary  " PostBackUrl="~/EventReport.aspx"  />
         <div class="gridview-container">

<asp:GridView  ID="GridView1" runat="server" Visible="false" AutoGenerateColumns="False" CssClass="table table-bordered table-hover table-striped text-center"
    OnRowCommand="GridView1_RowCommand" >
   
        <HeaderStyle CssClass="table-light"/>
    <RowStyle CssClass="align-middle"/>
    <Columns>
     
                <asp:BoundField DataField="BookingID" HeaderText="BookingID" />
                <asp:BoundField DataField="CustomerID" HeaderText="CustomerID" />
                <asp:BoundField DataField="CustomerName" HeaderText="CustomerName" />
                <asp:BoundField DataField="EventName" HeaderText="EventName" />
                <asp:BoundField DataField="Address" HeaderText="Address" />
                <asp:BoundField DataField="Contact" HeaderText="Contact" />
                <asp:BoundField DataField="Price" HeaderText="Price" />
                <asp:BoundField DataField="BookingDate" HeaderText="BookingDate" />
                 <asp:BoundField DataField="People" HeaderText="People" />
                <asp:BoundField DataField="EventDate" HeaderText="EventDate" />
                            <asp:BoundField DataField="status" HeaderText="Status" />

       <asp:TemplateField HeaderText="Action">
            <ItemTemplate>
                <!-- Approve Button (Visible only if status is 'Pending') -->
                <asp:Button ID="btnApprove" runat="server" Text="Approve" CommandName="Approve" 
                    CommandArgument='<%# Eval("BookingID") %>' CssClass="btn btn-primary btn-sm" 
                    Visible='<%# Convert.ToString(Eval("status")) == "Pending" %>' />

                <!-- Cancel Button (Visible only if status is 'Pending') -->
                <asp:Button ID="btnCancel" runat="server" Text="Cancel" CommandName="Cancel" 
                    CommandArgument='<%# Eval("BookingID") %>' CssClass="btn btn-danger btn-sm" 
                    Visible='<%# Convert.ToString(Eval("status")) == "Pending" %>' />
            </ItemTemplate>
        </asp:TemplateField>
    </Columns>
      </asp:GridView>

   

</div>
 

      <asp:GridView 
    ID="gvEvents" 
    runat="server" 
          Visible="false"
    AutoGenerateColumns="False"
    CssClass="table table-bordered table-hover"
    HeaderStyle-CssClass="table-dark"
    RowStyle-CssClass="align-middle text-center"
    EmptyDataText="No events found."
    AllowPaging="True" 
    PageSize="5"
    DataKeyNames="EventId"
    OnPageIndexChanging="gvEvents_PageIndexChanging"
    OnRowEditing="gvEvents_RowEditing"
    OnRowCancelingEdit="gvEvents_RowCancelingEdit"
    OnRowUpdating="gvEvents_RowUpdating"
    OnRowDeleting="gvEvents_RowDeleting">

    <Columns>
        <asp:BoundField DataField="EventId" HeaderText="ID" ReadOnly="True" SortExpression="EventId" />
        <asp:TemplateField HeaderText="Event Name">
            <ItemTemplate>
                <asp:Label ID="lblEventName" runat="server" Text='<%# Eval("EventName") %>'></asp:Label>
            </ItemTemplate>
            <EditItemTemplate>
                <asp:TextBox ID="txtEventName" runat="server" Text='<%# Eval("EventName") %>'></asp:TextBox>
            </EditItemTemplate>
        </asp:TemplateField>

        <asp:TemplateField HeaderText="Description">
            <ItemTemplate>
                <asp:Label ID="lblDescription" runat="server" Text='<%# Eval("Description") %>'></asp:Label>
            </ItemTemplate>
            <EditItemTemplate>
                <asp:TextBox ID="txtDescription" runat="server" Text='<%# Eval("Description") %>'></asp:TextBox>
            </EditItemTemplate>
        </asp:TemplateField>

        <asp:TemplateField HeaderText="Features">
            <ItemTemplate>
                <asp:Label ID="lblFeatures" runat="server" Text='<%# Eval("Features") %>'></asp:Label>
            </ItemTemplate>
            <EditItemTemplate>
                <asp:TextBox ID="txtFeatures" runat="server" Text='<%# Eval("Features") %>'></asp:TextBox>
            </EditItemTemplate>
        </asp:TemplateField>

        <asp:TemplateField HeaderText="Price">
            <ItemTemplate>
                <asp:Label ID="lblPrice" runat="server" Text='<%# Eval("Price", "{0:N2}") %>'></asp:Label>
            </ItemTemplate>
            <EditItemTemplate>
                <asp:TextBox ID="txtPrice" runat="server" Text='<%# Eval("Price") %>'></asp:TextBox>
            </EditItemTemplate>
        </asp:TemplateField>

        <asp:TemplateField HeaderText="Image">
            <ItemTemplate>
                <asp:Image ID="imgEvent" runat="server" ImageUrl='<%# Eval("ImageUrl") %>' Width="100px" Height="100px" />
            </ItemTemplate>
            <EditItemTemplate>
                <asp:TextBox ID="txtImageUrl" runat="server" Text='<%# Eval("ImageUrl") %>'></asp:TextBox>
            </EditItemTemplate>
        </asp:TemplateField>

        <asp:TemplateField HeaderText="Last Updated">
            <ItemTemplate>
                <asp:Label ID="lblLastUpdated" runat="server" Text='<%# Eval("LastUpdated", "{0:MM/dd/yyyy}") %>'></asp:Label>
            </ItemTemplate>
            <EditItemTemplate>
                <asp:TextBox ID="txtLastUpdated" runat="server" Text='<%# Eval("LastUpdated", "{0:MM/dd/yyyy}") %>'></asp:TextBox>
            </EditItemTemplate>
        </asp:TemplateField>
         
        <asp:CommandField ShowEditButton="True" ShowDeleteButton="True" ShowCancelButton="True" ButtonType="Button" />
 
    </Columns>

    <PagerStyle CssClass="pagination-ys" />
</asp:GridView>
    <div class="container mt-4" id="mydiv" runat="server" >
    <h3 class="mb-4 text-center">Add New Event</h3>
    <div class="row justify-content-center">
        <div class="col-md-6">
            <div class="card p-4 shadow-lg border-0">
                                <h5 class="card-title text-center mb-3">Event Details</h5>

    <asp:TextBox ID="txtEventName" runat="server" CssClass="form-control" placeholder="Event Name"></asp:TextBox>
    <asp:TextBox ID="txtDescription" runat="server" CssClass="form-control" placeholder="Description"></asp:TextBox>
    <asp:TextBox ID="txtFeatures" runat="server" CssClass="form-control" placeholder="Features"></asp:TextBox>
    <asp:TextBox ID="txtPrice" runat="server" CssClass="form-control" placeholder="Price"></asp:TextBox>
    <asp:TextBox ID="txtImageUrl" runat="server" CssClass="form-control" placeholder="Image URL"></asp:TextBox>
                 <div class="text-center">
    <asp:Button ID="btnAddEvent" runat="server" CssClass="btn btn-primary mt-2" Text="Add Event" OnClick="btnAddEvent_Click"  />
                     </div>
</div>
</div>
        </div>
        </div>

</asp:Content>
