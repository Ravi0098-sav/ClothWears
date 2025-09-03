<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Register.aspx.cs" Inherits="Clothing.Register" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Register - ClothWear</title>
    <style>
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background-color: #f8f9fa;
            margin: 0;
            padding: 0;
        }
        .register-container {
            max-width: 400px;
            margin: 60px auto;
            background-color: white;
            padding: 30px 40px;
            border-radius: 10px;
            box-shadow: 0 4px 12px rgba(0,0,0,0.1);
        }
        .register-container h2 {
            text-align: center;
            margin-bottom: 25px;
            color: #333;
        }
        input[type="text"], input[type="email"], input[type="password"], input[type="tel"] {
            width: 100%;
            padding: 12px 15px;
            margin-bottom: 18px;
            border: 1px solid #ccc;
            border-radius: 6px;
            font-size: 16px;
            box-sizing: border-box;
            transition: border-color 0.3s ease;
        }
        input[type="text"]:focus, input[type="email"]:focus, input[type="password"]:focus, input[type="tel"]:focus {
            border-color: #ffcc00;
            outline: none;
        }
        .btn-register {
            width: 100%;
            background-color: #ffcc00;
            border: none;
            padding: 14px;
            font-size: 18px;
            font-weight: 600;
            color: black;
            border-radius: 6px;
            cursor: pointer;
            transition: background-color 0.3s ease;
        }
        .btn-register:hover {
            background-color: #e6b800;
        }
        .message {
            text-align: center;
            margin-top: 15px;
            font-weight: 600;
            color: green;
        }
        .error-message {
            color: red;
            font-weight: 600;
            margin-bottom: 15px;
            text-align: center;
        }
    </style>
    <script type="text/javascript">
        function redirectHome() {
            setTimeout(function () {
                window.location.href = 'Home.aspx';
            }, 3000); // 3 seconds delay
        }
    </script>
</head>
<body>
    <form id="form1" runat="server">
        <div class="register-container">
            <h2>Register</h2>

            <asp:Label ID="lblMessage" runat="server" CssClass="error-message"></asp:Label>

            <asp:TextBox ID="txtFullName" runat="server" placeholder="Full Name" CssClass="input-field" required></asp:TextBox>
            <asp:TextBox ID="txtEmail" runat="server" placeholder="Email" TextMode="Email" CssClass="input-field" required></asp:TextBox>
            <asp:TextBox ID="txtPassword" runat="server" TextMode="Password" placeholder="Password" CssClass="input-field" required></asp:TextBox>
            <asp:TextBox ID="txtPhone" runat="server" placeholder="Phone" CssClass="input-field"></asp:TextBox>
            <asp:TextBox ID="txtAddress" runat="server" placeholder="Address" CssClass="input-field"></asp:TextBox>
            <asp:TextBox ID="txtAdminKey" runat="server" placeholder="Admin Key (optional)" CssClass="input-field"></asp:TextBox>


            <asp:Button ID="btnRegister" runat="server" Text="Register" CssClass="btn-register" OnClick="btnRegister_Click" />

            <asp:Literal ID="litSuccessMessage" runat="server"></asp:Literal>
            <div style="text-align:center; margin-top: 15px; font-size: 14px;">
    Already registered? <a href="Login.aspx" style="color: #ffcc00; font-weight: 600; text-decoration: none;">Login here</a>
</div>

        </div>
    </form>
</body>
</html>
