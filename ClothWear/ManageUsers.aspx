<%@ Page Title="Manage Users" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="ManageUsers.aspx.cs" Inherits="ClothWear.ManageUsers" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .table-container { max-width: 1000px; margin: 20px auto; }
        .btn { padding:5px 10px; border:none; border-radius:5px; cursor:pointer; margin-right:5px; }
        .btn-edit { background:#28a745; color:#fff; }
        .btn-edit:hover { background:#218838; }
        .btn-delete { background:#dc3545; color:#fff; }
        .btn-delete:hover { background:#c82333; }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="table-container">
        <h2>Manage Users</h2>
        <asp:GridView ID="GridViewUsers" runat="server" AutoGenerateColumns="False" DataKeyNames="UserID"
            OnRowEditing="GridViewUsers_RowEditing"
            OnRowUpdating="GridViewUsers_RowUpdating"
            OnRowCancelingEdit="GridViewUsers_RowCancelingEdit"
            OnRowDeleting="GridViewUsers_RowDeleting">
            <Columns>
                <asp:BoundField DataField="UserID" HeaderText="User ID" ReadOnly="true"/>
                <asp:BoundField DataField="FullName" HeaderText="Full Name"/>
                <asp:BoundField DataField="Email" HeaderText="Email"/>
                <asp:BoundField DataField="Phone" HeaderText="Phone"/>
                <asp:BoundField DataField="CreatedAt" HeaderText="Registered On" DataFormatString="{0:dd/MM/yyyy}"/>

                <asp:CommandField ShowEditButton="true" ShowDeleteButton="true" />
            </Columns>
        </asp:GridView>
    </div>
</asp:Content>
