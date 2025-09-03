<%@ Page Title="Add Product" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="AddProducts.aspx.cs" Inherits="ClothWear.AddProduct" %>


<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .form-control { width: 300px; margin-bottom: 10px; }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <h3>Add Product</h3>

    <!-- Category Dropdown -->
    <asp:DropDownList ID="ddlCategory" runat="server" CssClass="form-control">
    </asp:DropDownList>

    <!-- Product Name -->
    <asp:TextBox ID="txtName" runat="server" CssClass="form-control" Placeholder="Product Name"></asp:TextBox>

    <!-- Description -->
    <asp:TextBox ID="txtDescription" runat="server" CssClass="form-control" Placeholder="Description" TextMode="MultiLine" Rows="3"></asp:TextBox>

    <!-- Price -->
    <asp:TextBox ID="txtPrice" runat="server" CssClass="form-control" Placeholder="Price"></asp:TextBox>

    <!-- Stock Quantity -->
    <asp:TextBox ID="txtStock" runat="server" CssClass="form-control" Placeholder="Stock Quantity"></asp:TextBox>

    <!-- File Upload for Image -->
    <asp:FileUpload ID="fuImage" runat="server" CssClass="form-control" />

    <!-- Add Product Button -->
    <asp:Button ID="btnAdd" runat="server" Text="Add Product" CssClass="btn btn-success" OnClick="btnAdd_Click" />
</asp:Content>
