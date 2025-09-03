<%@ Page Title="Order History & Place Order" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="Orders.aspx.cs" Inherits="ClothWear.Order" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .order-container {
            max-width: 500px;
            margin: 0 auto 30px auto;
            padding: 20px;
            border: 1px solid #ccc;
            border-radius: 8px;
            background-color: #f9f9f9;
        }
        .order-container label {
            display: block;
            margin-top: 10px;
            font-weight: bold;
        }
        .order-container input, 
        .order-container textarea, 
        .order-container select {
            width: 100%;
            padding: 8px;
            margin-top: 5px;
            box-sizing: border-box;
        }
        .order-container button {
            margin-top: 15px;
            padding: 10px 15px;
            background-color: #28a745;
            color: white;
            border: none;
            cursor: pointer;
            border-radius: 5px;
        }
        .order-container button:hover {
            background-color: #218838;
        }
        .orders-grid {
            width: 100%;
            border-collapse: collapse;
            margin-top: 20px;
        }
        .orders-grid th, .orders-grid td {
            border: 1px solid #ddd;
            padding: 8px;
            text-align: left;
        }
        .orders-grid th {
            background-color: #f2f2f2;
            font-weight: bold;
        }
        #lblNoOrders {
            text-align: center;
            color: red;
            font-weight: bold;
            margin-top: 20px;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="order-container">
        <h2>Place Your Order</h2>
        <label>Name:</label>
        <asp:TextBox ID="Boxnm" runat="server"></asp:TextBox>
        <label>Address:</label>
        <asp:TextBox ID="Boxadd" runat="server" TextMode="MultiLine" Rows="4"></asp:TextBox>
        <label>Payment Method:</label>
        <asp:DropDownList ID="ddlPayment" runat="server">
            <asp:ListItem Text="Cash on Delivery" Value="COD" />
            <asp:ListItem Text="Credit/Debit Card" Value="Card" />
            <asp:ListItem Text="UPI" Value="UPI" />
        </asp:DropDownList>
        <asp:Button ID="btnConfirmOrder" runat="server" Text="Confirm Order" OnClick="btnConfirmOrder_Click" />
    </div>

    <hr />

    <div class="order-container">
        <h2>My Orders</h2>
        <asp:Label ID="lblNoOrders" runat="server" Visible="false"></asp:Label>
        <asp:GridView ID="gvOrders" runat="server" AutoGenerateColumns="False" 
            CssClass="orders-grid" DataKeyNames="OrderID">
            <Columns>
                <asp:BoundField DataField="OrderID" HeaderText="Order ID" />
                <asp:BoundField DataField="OrderDate" HeaderText="Order Date" DataFormatString="{0:d}" />
                <asp:BoundField DataField="TotalAmount" HeaderText="Total Amount" DataFormatString="{0:c}" />
                <asp:BoundField DataField="Status" HeaderText="Status" />
            </Columns>
        </asp:GridView>
    </div>
</asp:Content>
