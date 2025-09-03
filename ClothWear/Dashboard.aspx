<%@ Page Title="Admin Dashboard" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="Dashboard.aspx.cs" Inherits="ClothWear.AdminDashboard" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .dashboard-container {
            display: flex;
            justify-content: space-around;
            margin-top: 30px;
        }
        .card {
            width: 250px;
            height: 150px;
            background: #f8f9fa;
            border-radius: 12px;
            box-shadow: 0 4px 6px rgba(0,0,0,0.1);
            text-align: center;
            padding: 20px;
        }
        .card h2 {
            font-size: 28px;
            margin: 15px 0 5px 0;
        }
        .card p {
            font-size: 16px;
            color: #555;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <h1>Admin Dashboard</h1>
    <div class="dashboard-container">
        <div class="card">
            <p>Total Products</p>
            <h2><asp:Label ID="lblProducts" runat="server" Text="0"></asp:Label></h2>
        </div>
        <div class="card">
            <p>Total Orders</p>
            <h2><asp:Label ID="lblOrders" runat="server" Text="0"></asp:Label></h2>
        </div>
        <div class="card">
            <p>Total Users</p>
            <h2><asp:Label ID="lblUsers" runat="server" Text="0"></asp:Label></h2>
        </div>
    </div>
</asp:Content>
