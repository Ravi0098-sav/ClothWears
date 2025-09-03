<%@ Page Title="Shopping Cart" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="Cart.aspx.cs" Inherits="ClothWear.Cart" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .cart-container { max-width: 800px; margin: 20px auto; padding: 15px; border: 1px solid #ddd; border-radius: 8px; background: #fff; }
        .cart-header { font-size: 22px; font-weight: bold; margin-bottom: 15px; }
        .cart-total { margin-top: 15px; font-weight: bold; }
        .checkout-btn { margin-top: 10px; background-color: #007bff; color: white; padding: 10px 15px; border: none; cursor: pointer; border-radius: 5px; }
        .checkout-btn:hover { background-color: #0056b3; }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="cart-container">
        <div class="cart-header">Your Shopping Cart</div>

        <asp:GridView ID="GridViewCart" runat="server" AutoGenerateColumns="False" CssClass="table"
            ShowFooter="true" OnRowDeleting="GridViewCart_RowDeleting" DataKeyNames="ProductID">
            <Columns>
                <asp:BoundField DataField="ProductID" HeaderText="Product ID" ReadOnly="true" />
                <asp:BoundField DataField="ProductName" HeaderText="Product Name" />
                <asp:BoundField DataField="Price" HeaderText="Price" DataFormatString="{0:C}" />
                <asp:BoundField DataField="Quantity" HeaderText="Quantity" />
                <asp:BoundField DataField="Total" HeaderText="Total" DataFormatString="{0:C}" />
                <asp:CommandField ShowDeleteButton="true" />
            </Columns>
        </asp:GridView>

        <asp:Label ID="lblGrandTotal" runat="server" CssClass="cart-total"></asp:Label><br />
        <asp:Button ID="btnCheckout" runat="server" Text="Proceed to Checkout" CssClass="checkout-btn" OnClick="btnCheckout_Click" />
    </div>
</asp:Content>
