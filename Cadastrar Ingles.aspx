<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Cadastrar Ingles.aspx.cs" Inherits="Siloon_SP.Cadastrar_Ingles" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta http-equiv="Content-Type" name="viewport" content="width=device-width, initial-scale=1.0"/>
    <link href="Estilo.css" type="text/css" rel="stylesheet" />
    <title>Siloon SP - Register</title>
</head>
<body>
    <div class="a12 b12 c12 d12 e12" id="header">
        <h1>Welcome to Siloon SP</h1>
    </div>
    <div class="a12 b12 c12 d12 e12" id="nav">
        <a href="Pagina Inicial.aspx">Home</a>
        <a href="Cadastrar.aspx">Register/Log in</a>
        <a href="Cadastrar.aspx">Traslate to Portuguese</a>
    </div>
    <form id="form1" runat="server">
        <div class="a12 b12 c12 d12 e12">
            <h2>Register or Log in</h2><br />
            <p>Enter the information below to Register or Log in.</p>
            <div class="a12 b12 c12 d12 e12">
                <b>Email: </b><asp:TextBox ID="TextEmail" runat="server"></asp:TextBox>
                <asp:RequiredFieldValidator ID="RfvEmail" runat="server" ErrorMessage="Unspecified Field" CssClass="rfv" ControlToValidate="TextEmail"></asp:RequiredFieldValidator>
            </div>
            <div class="a12 b12 c12 d12 e12">
                <b>Password: </b><asp:TextBox ID="TextSenha" runat="server"></asp:TextBox>
                <asp:RequiredFieldValidator ID="RfvSenha" runat="server" ErrorMessage="Unspecified Field" CssClass="rfv" ControlToValidate="TextSenha"></asp:RequiredFieldValidator>
            </div>
            <div class="a12 b12 c12 d12 e12">
                <asp:Label ID="LblMensagem" runat="server" Text=""></asp:Label>
            </div>
            <div class="a12 b12 c12 d12 e12">
                <asp:Button ID="ButtonCadastro" runat="server" Text="Register" OnClick="ButtonCadastro_Click" />
                <asp:Button ID="ButtonLogin" runat="server" Text="Log in" OnClick="ButtonLogin_Click" />
            </div>
        </div>
    </form>
    <div class="a12 b12 c12 d12 e12" id="footer">
        <p>All rights reserved &copy; 2025</p>
    </div>
</body>
</html>