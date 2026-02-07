<%@ Page Title="" Language="C#" MasterPageFile="~/AdminMaster.Master" AutoEventWireup="true" CodeBehind="EventBookings.aspx.cs" Inherits="EventManagement_Project.AddEvent" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
   <center>
            <h2 style="margin-top:60px;color:black;font-family:Arial;font-weight:bold;">Event Bookings</h2>
        </center>
         <asp:Button ID="booking" class="btn btn-primary justify-content-center " runat="server" Text="Show All Events" OnClick="booking_Click"  />
        <asp:Button ID="addEvent" class="btn btn-primary  "  runat="server" Text="Show Booking Events" OnClick="addEvent_Click"  />
         <div id="container" style="margin-left:150px; margin-top:160px;" class="container d-flex justify-content-center mt-4 mb-4 p-3">

<asp:GridView  ID="GridView1" runat="server" Visible="true" AutoGenerateColumns="False" CssClass="table table-bordered table-hover table-striped text-center"
    >
   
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
   
  >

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
         
 
    </Columns>

    <PagerStyle CssClass="pagination-ys" />
</asp:GridView>

</asp:Content>
