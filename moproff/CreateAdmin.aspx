<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="CreateAdmin.aspx.cs" Inherits="moproff.CreateAdmin" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Create Admin</title>
</head>
<body>
    <form id="form1" runat="server">
        <div style="font-family: Arial; margin: 50px;">
            <h2>Create Admin Account</h2>

            <asp:Button ID="btnCreateAdmin" runat="server"
                Text="Create Admin"
                OnClick="btnCreateAdmin_Click" />

            <br /><br />

            <asp:Label ID="lblMessage" runat="server"></asp:Label>
        </div>
    </form>
</body>
</html>