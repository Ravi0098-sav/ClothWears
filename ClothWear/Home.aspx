<%@ Page Language="C#" AutoEventWireup="true" MasterPageFile="~/Site1.Master" CodeBehind="Home.aspx.cs" Inherits="ClothWear.Home" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <style>
        /* ====== PRODUCT CARDS ====== */
        .product-card {
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
            border-radius: 10px;
            transition: transform 0.3s ease;
            margin-bottom: 30px;
            background: #fff;
        }
        .product-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 10px 20px rgba(0, 0, 0, 0.15);
        }
        .product-image {
            height: 220px;
            object-fit: cover;
            border-radius: 10px 10px 0 0;
            width: 100%;
        }
        .product-body {
            padding: 15px;
            text-align: center;
        }
        .product-title {
            font-weight: 700;
            font-size: 1.25rem;
            margin-bottom: 10px;
            color: #333;
        }
        .product-desc {
            font-size: 0.95rem;
            color: #666;
            min-height: 60px;
            margin-bottom: 15px;
        }
        .product-price {
            font-weight: 700;
            font-size: 1.1rem;
            color: #ffcc00;
            margin-bottom: 15px;
        }

        /* ====== BUTTONS ====== */
        .btn-cart, .btn-buy {
            width: 48%;
            font-weight: 600;
            border-radius: 5px;
            padding: 10px 0;
            cursor: pointer;
            border: none;
        }
        .btn-cart {
            background-color: #ffcc00;
            color: #000;
            margin-right: 4%;
            transition: background-color 0.3s ease;
        }
        .btn-cart:hover {
            background-color: #e6b800;
            color: #000;
        }
        .btn-buy {
            background-color: #28a745;
            color: #fff;
            transition: background-color 0.3s ease;
        }
        .btn-buy:hover {
            background-color: #218838;
            color: #fff;
        }

        /* ====== CART PAGE ====== */
        .cart-container {
            max-width: 800px;
            margin: 30px auto;
            padding: 20px;
            border-radius: 8px;
            background-color: #fff;
            box-shadow: 0 4px 10px rgba(0, 0, 0, 0.1);
        }
        .cart-header {
            font-size: 24px;
            font-weight: bold;
            margin-bottom: 15px;
        }
    </style>

    <div class="container mt-5">
        <h1 class="mb-4 text-center">Welcome to ClothWear</h1>
        <p class="lead text-center mb-5">Discover the latest trends in clothing and add your favorites to the cart!</p>

        <div class="row">
            <asp:Repeater ID="rptProducts" runat="server">
                <ItemTemplate>
                    <div class="col-md-4 mb-4">
                        <div class="product-card">
                            <img src='<%# Eval("ImageUrl") %>' alt='<%# Eval("ProductName") %>' class="product-image" />
                            <div class="product-body">
                                <div class="product-title"><%# Eval("ProductName") %></div>
                                <div class="product-desc"><%# Eval("Description") %></div>
                                <div class="product-price">₹ <%# Eval("Price") %></div>

                                <asp:Button ID="btnAddToCart" runat="server" CssClass="btn-cart me-1" Text="Add to Cart"
                                    CommandArgument='<%# Eval("ProductID") %>' OnClick="btnAddToCart_Click" />
                                <asp:Button ID="btnBuyNow" runat="server" CssClass="btn-buy" Text="Buy Now"
                                    CommandArgument='<%# Eval("ProductID") %>' OnClick="btnBuyNow_Click" />
                            </div>
                        </div>
                    </div>
                </ItemTemplate>
            </asp:Repeater>
        </div>
    </div>

</asp:Content>
