<%@ Page Language="C#" AutoEventWireup="true" MasterPageFile="~/Site1.Master" CodeBehind="Profile.aspx.cs" Inherits="Clothing.Profile" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .profile-container {
            max-width: 600px;
            margin: 50px auto;
            background: white;
            padding: 30px 40px;
            border-radius: 10px;
            box-shadow: 0 4px 15px rgba(0,0,0,0.1);
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            text-align: center;
        }
        .profile-item {
            margin-bottom: 15px;
            font-size: 18px;
            max-width: 400px;
            margin-left: auto;
            margin-right: auto;
            text-align: left;
        }
        .profile-label {
            font-weight: 600;
            color: #555;
            display: block;
            margin-bottom: 5px;
        }
        .password-verification {
            margin-bottom: 25px;
        }
        .btn-verify, .btn-save {
            background-color: #ffcc00;
            border: none;
            padding: 10px 18px;
            font-weight: 600;
            border-radius: 6px;
            cursor: pointer;
            color: black;
            margin-left: 10px;
            margin-top: 15px;
        }
        .btn-verify:hover, .btn-save:hover {
            background-color: #e6b800;
        }
        .error-message {
            color: red;
            font-weight: 600;
            margin-bottom: 15px;
        }
        .success-message {
            color: green;
            font-weight: 600;
            margin-bottom: 15px;
        }
        input[type="text"], input[type="email"] {
            width: 100%;
            padding: 8px 10px;
            font-size: 16px;
            border-radius: 5px;
            border: 1px solid #ccc;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="profile-container">
        <h2>Your Profile</h2>

        <asp:Label ID="lblMessage" runat="server" CssClass="error-message"></asp:Label>
        <asp:Label ID="lblSuccess" runat="server" CssClass="success-message"></asp:Label>

        <asp:Panel ID="pnlPasswordVerification" runat="server" CssClass="password-verification" Visible="true">
            <asp:Label runat="server" Text="Please enter your password to view your profile details:" AssociatedControlID="txtPasswordVerify"></asp:Label><br />
            <asp:TextBox ID="txtPasswordVerify" runat="server" TextMode="Password" placeholder="Password"></asp:TextBox>
            <asp:Button ID="btnVerifyPassword" runat="server" Text="Verify" CssClass="btn-verify" OnClick="btnVerifyPassword_Click" />
        </asp:Panel>

        <asp:Panel ID="pnlProfileDetails" runat="server" Visible="false">
            <div class="profile-item">
                <label class="profile-label" for="txtFullName">Full Name:</label>
                <asp:TextBox ID="txtFullName" runat="server"></asp:TextBox>
            </div>

            <div class="profile-item">
                <label class="profile-label" for="txtEmail">Email:</label>
                <asp:TextBox ID="txtEmail" runat="server" ReadOnly="true"></asp:TextBox>
            </div>

            <div class="profile-item">
                <label class="profile-label" for="txtPhone">Phone:</label>
                <asp:TextBox ID="txtPhone" runat="server"></asp:TextBox>
            </div>

            <div class="profile-item">
                <label class="profile-label" for="txtAddress">Address:</label>
                <asp:TextBox ID="txtAddress" runat="server"></asp:TextBox>
            </div>

            <asp:Button ID="btnSave" runat="server" Text="Save Changes" CssClass="btn-save" OnClick="btnSave_Click" />
        </asp:Panel>
    </div>
</asp:Content>
