<%@ Page Title="Manage Orders" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="ManageOrders.aspx.cs" Inherits="ClothWear.ManageOrders" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .table-container { max-width: 1000px; margin: 20px auto; }
        .gridview th, .gridview td { padding: 10px; text-align: center; border: 1px solid #ddd; }
        .gridview { border-collapse: collapse; width: 100%; }
        .btn { padding:5px 10px; margin:2px; border:none; border-radius:5px; cursor:pointer; color:#fff; }
        .btn-update { background:#007bff; }
        .btn-processing { background:#ffc107; color:#000; }
        .btn-confirm { background:#28a745; }
        .btn-delete { background:#dc3545; }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="table-container">
        <h2>Manage Orders</h2>
        <asp:GridView ID="GridViewOrders" runat="server" AutoGenerateColumns="False" CssClass="gridview" DataKeyNames="OrderID"
    OnRowCommand="GridViewOrders_RowCommand">
    <Columns>
        <asp:BoundField DataField="OrderID" HeaderText="Order ID" ReadOnly="true"/>
        <asp:BoundField DataField="UserName" HeaderText="User"/>
        <asp:BoundField DataField="TotalAmount" HeaderText="Total"/>
        <asp:BoundField DataField="Status" HeaderText="Status"/>
        <asp:BoundField DataField="OrderDate" HeaderText="Date"/>

        <asp:TemplateField HeaderText="Actions">
            <ItemTemplate>
                <asp:Button ID="btnUpdate" runat="server" CssClass="btn btn-update" Text="Update" CommandName="UpdateStatus" CommandArgument='<%# Eval("OrderID") %>' />
                <asp:Button ID="btnProcessing" runat="server" CssClass="btn btn-processing" Text="Processing" CommandName="Processing" CommandArgument='<%# Eval("OrderID") %>' />
                <asp:Button ID="btnConfirm" runat="server" CssClass="btn btn-confirm" Text="Confirm" CommandName="Confirm" CommandArgument='<%# Eval("OrderID") %>' />
                <asp:Button ID="btnDelete" runat="server" CssClass="btn btn-delete" Text="Delete" CommandName="DeleteOrder" CommandArgument='<%# Eval("OrderID") %>' />
            </ItemTemplate>
        </asp:TemplateField>
    </Columns>
</asp:GridView>

    </div>
</asp:Content>
