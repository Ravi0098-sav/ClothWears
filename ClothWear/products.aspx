<%@ Page Title="Products" Language="C#" MasterPageFile="~/Site1.Master"
    AutoEventWireup="true" CodeBehind="Products.aspx.cs" Inherits="ClothWear.Products" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .product-container {
            display: flex;
            flex-wrap: wrap;
            gap: 20px;
        }
        .product-card {
            border: 1px solid #ddd;
            border-radius: 8px;
            width: 250px;
            padding: 15px;
            text-align: center;
            box-shadow: 0 2px 5px rgba(0,0,0,0.1);
            background: #fff;
        }
        .product-card img {
            width: 200px;
            height: 200px;
            object-fit: cover;
            border-radius: 5px;
        }
        .product-name {
            font-size: 18px;
            font-weight: bold;
            margin-top: 10px;
        }
        .product-price {
            font-size: 16px;
            color: green;
            margin: 5px 0;
        }
        .product-desc {
            font-size: 14px;
            color: #555;
            height: 40px;
            overflow: hidden;
        }
        .btn-add {
            background-color: blue;
            color: white;
            padding: 8px 15px;
            border: none;
            cursor: pointer;
            border-radius: 5px;
            margin-top: 10px;
        }
        .btn-add:hover {
            background-color: darkblue;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <h2>Our Products</h2>
    <asp:Repeater ID="rptProducts" runat="server" OnItemCommand="rptProducts_ItemCommand">
        <ItemTemplate>
            <div class="product-card">
                <img src='<%# Eval("ImageUrl") %>' alt="Product Image" />
                <div class="product-name"><%# Eval("ProductName") %></div>
                <div class="product-price">₹ <%# Eval("Price", "{0:N2}") %></div>
                <div class="product-desc"><%# Eval("Description") %></div>
                <asp:Button ID="btnAddToCart" runat="server" Text="Add to Cart"
                    CommandName="AddToCart" CommandArgument='<%# Eval("ProductID") %>'
                    CssClass="btn-add" />
            </div>
        </ItemTemplate>
    </asp:Repeater>
</asp:Content>
