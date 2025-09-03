<%@ Page Title="Manage Products" Language="C#" MasterPageFile="~/Site1.Master" 
    AutoEventWireup="true" CodeBehind="ManageProducts.aspx.cs" Inherits="ClothWear.ManageProducts" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="d-flex justify-content-between mb-3">
        <h3>Manage Products</h3>
        <a href="AddProduct.aspx" class="btn btn-warning">
            <i class="bi bi-plus-circle"></i> Add Product
        </a>
    </div>
    
    <asp:GridView ID="GridView1" runat="server" CssClass="table table-striped"
        AutoGenerateColumns="False" DataKeyNames="ProductID">
        <Columns>
            <asp:BoundField DataField="ProductID" HeaderText="ID" />
            <asp:BoundField DataField="ProductName" HeaderText="Name" />
            <asp:BoundField DataField="Price" HeaderText="Price" DataFormatString="{0:C}" />
            <asp:BoundField DataField="CategoryId" HeaderText="Category" />
        </Columns>
    </asp:GridView>
</asp:Content>
