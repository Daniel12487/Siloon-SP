<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Cadastrar.aspx.cs" Inherits="Siloon_SP.Cadastrar" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta http-equiv="Content-Type" name="viewport" content="width=device-width, initial-scale=1.0"/>
    <link href="Estilo.css" type="text/css" rel="stylesheet" />
    <title>Siloon SP - Cadastro</title>
</head>
<body>
    <div class="a12 b12 c12 d12 e12" id="header">
        <h1>Bem Vindo ao Siloon SP</h1>
    </div>
    <div class="a12 b12 c12 d12 e12" id="nav">
        <a href="Pagina Inicial Ingles.aspx">Pagina Inicial</a>
        <a href="Cadastrar Ingles.aspx">Cadastrar/logar</a>
        <a href="Cadastrar Ingles.aspx">Traduzir para Ingles</a>
    </div>
    <form id="form1" runat="server">
        <div class="a12 b12 c12 d12 e12">
            <h2>Cadastrar ou Logar</h2><br />
            <p>insira as Informações abaixo para Cadastrar ou Logar</p>
            <div class="a12 b12 c12 d12 e12">
                <b>Email: </b><asp:TextBox ID="TextEmail" runat="server"></asp:TextBox>
                <asp:RequiredFieldValidator ID="RfvEmail" runat="server" ErrorMessage="Campo Não Informado" CssClass="rfv" ControlToValidate="TextEmail"></asp:RequiredFieldValidator>
            </div>
            <div class="a12 b12 c12 d12 e12">
                <b>Senha: </b><asp:TextBox ID="TextSenha" runat="server"></asp:TextBox>
                <asp:RequiredFieldValidator ID="RfvSenha" runat="server" ErrorMessage="Campo Não Informado" CssClass="rfv" ControlToValidate="TextSenha"></asp:RequiredFieldValidator>
            </div>
            <div class="a12 b12 c12 d12 e12">
                <asp:Label ID="LblMensagem" runat="server" Text=""></asp:Label>
            </div>
            <div class="a12 b12 c12 d12 e12">
                <asp:Button ID="ButtonCadastro" runat="server" Text="Cadastro" OnClick="ButtonCadastro_Click" />
                <asp:Button ID="ButtonLogin" runat="server" Text="Login" OnClick="ButtonLogin_Click" />
            </div>
        </div>
    </form>
    <div class="a12 b12 c12 d12 e12" id="footer">
        <p>Todos os Direitos Reservados &copy; 2025</p>
    </div>
</body>
</html>