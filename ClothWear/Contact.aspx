<%@ Page Title="Contact" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Contact.aspx.cs" Inherits="ClothWear.Contact" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
    <main aria-labelledby="title">
        <h2 id="title"><%: Title %>.</h2>
        <h3>Your contact page.</h3>
        <address>
            MARWADI  UNIVERSITY<br />
            RAJKOT, 9876456122<br />
            <abbr title="Phone">P:</abbr>
            425.555.0100
        </address>

        <address>
            <strong>Support:</strong>   <a href="mailto:Support@example.com">Admin@gmail.com</a><br />
            <strong>Marketing:</strong> <a href="mailto:Marketing@example.com">HR@gmail.com.com</a>
        </address>
    </main>
</asp:Content>
