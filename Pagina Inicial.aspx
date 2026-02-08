<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Pagina Inicial.aspx.cs" Inherits="Siloon_SP.Pagina_Inicial" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta http-equiv="Content-Type" name="viewport" content="width=device-width, initial-scale=1.0"/>
    <link href="Estilo.css" type="text/css" rel="stylesheet" />
    <title>Siloon SP</title>
</head>
<body>
    <div class="a12 b12 c12 d12 e12" id="header">
        <h1>Bem Vindo ao Siloon SP</h1>
    </div>
    <div class="a12 b12 c12 d12 e12" id="nav">
        <a href="Pagina Inicial.aspx">Pagina Inicial</a>
        <a href="Cadastrar.aspx">Cadastrar/logar</a>
        <a href="Pagina Inicial Ingles.aspx">Traduzir para Ingles</a>
    </div>
    <div class="a12 b12 c12 d12 e12">
        <h2 id="txtSobreH2">Sobre a Siloon SP</h2><br />
        <p id="txtSobre"> A Siloon SP, é uma empresa gastronômica com objetivo de Atender e se adaptar as mudanças sociais e mercadológicas em um mundo mais conectado e tecnológico na área gastronômica, em meio ao Mundo cada vez mais Conectado.</p>
    </div>
    <form id="form1" runat="server">
        <div class="a12 b12 c12 d12 e12">
            <div class="a12 b12 c12 d12 e12">
                <h2 id="txtInformeH2">Informe Onde Entregar.</h2>
            </div>
            <div class="a6 b6 c6 d12 e12">
                <div class="a4 b5 c6 d5 e6">
                    <b id="txtRua">Rua:</b><br /><br />
                    <b id="txtBairro">Bairro:</b>
                </div>
                <div class="a8 b7 c6 d7 e6">
                    <asp:TextBox ID="TextRua" runat="server" MaxLength="40"></asp:TextBox><br />
                    <asp:RequiredFieldValidator ID="RfvRua" runat="server" ErrorMessage="Campo Não Informado" CssClass="rfv" ControlToValidate="TextRua"></asp:RequiredFieldValidator><br />
                    <asp:TextBox ID="TextBairro" runat="server" MaxLength="40"></asp:TextBox><br />
                    <asp:RequiredFieldValidator ID="RfvBairro" runat="server" ErrorMessage="Campo Não Informado" CssClass="rfv" ControlToValidate="TextBairro"></asp:RequiredFieldValidator><br />
                </div>
            </div>
            <div class="a6 b6 c6 d12 e12">
                <div class="a4 b5 c6 d5 e6">
                    <b id="txtCep">Cep:</b><br /><br />
                    <b id="txtNumCas">Numero da Casa:</b>
                </div>
                <div class="a8 b7 c6 d7 e6">
                    <asp:TextBox ID="TextCep" runat="server" MaxLength="8"></asp:TextBox><br />
                    <asp:RequiredFieldValidator ID="RfvCep" runat="server" ErrorMessage="Campo Não Informado" CssClass="rfv" ControlToValidate="TextCep"></asp:RequiredFieldValidator><br />
                    <asp:TextBox ID="TextNumRes" runat="server" MaxLength="5"></asp:TextBox><br />
                    <asp:RequiredFieldValidator ID="RfvNumRes" runat="server" ErrorMessage="Campo Não Informado" CssClass="rfv" ControlToValidate="TextNumRes"></asp:RequiredFieldValidator><br />
                </div>
            </div>
            <div class="a12 b12 c12 d12 e12">
                <h2 id="txtPedidoH2">Faça seu Pedido</h2>
            </div>
            <div class="a1 b2 c2 d3 e4" id="imagem">
                <img src="Imagens Refeiçoes Prontas/Arroz com Carne e Batata.png"/>
            </div>
            <div class="a3 b4 c4 d9 e8" id="itens">
                <b>Nome do Prato: </b><p>Arroz com Carne e Batata</p>
                <p><b>Valor: </b>R$ 2.49</p>
                <b>Quantidade: </b><asp:TextBox ID="TextQuant1" runat="server" MaxLength="2" Width="30px"></asp:TextBox><br />
                <asp:RequiredFieldValidator ID="RfvQuant1" runat="server" ErrorMessage="Campo Não Informado" CssClass="rfv" ControlToValidate="TextQuant1"></asp:RequiredFieldValidator>
            </div>
            <div class="a1 b2 c2 d3 e4" id="imagem">
                <img src="Imagens Refeiçoes Prontas/Arroz com Frango e Batata.png"/>
            </div>
            <div class="a3 b4 c4 d9 e8" id="itens">
                <b>Nome do Prato: </b><p>Arroz com Frango e Batata</p>
                <p><b>Valor: </b>R$ 1.99</p>
                <b>Quantidade: </b><asp:TextBox ID="TextQuant2" runat="server" MaxLength="2" Width="30px"></asp:TextBox><br />
                <asp:RequiredFieldValidator ID="RfvQuant2" runat="server" ErrorMessage="Campo Não Informado" CssClass="rfv" ControlToValidate="TextQuant2"></asp:RequiredFieldValidator>
            </div>
            <div class="a1 b2 c2 d3 e4" id="imagem">
                <img src="Imagens Refeiçoes Prontas/Macarronada.png"/>
            </div>
            <div class="a3 b4 c4 d9 e8" id="itens">
                <b>Nome do Prato: </b><p>Macarronada</p>
                <p><b>Valor: </b>R$ 2.49</p>
                <b>Quantidade: </b><asp:TextBox ID="TextQuant3" runat="server" MaxLength="2" Width="30px"></asp:TextBox><br />
                <asp:RequiredFieldValidator ID="RfvQuant3" runat="server" ErrorMessage="Campo Não Informado" CssClass="rfv" ControlToValidate="TextQuant3"></asp:RequiredFieldValidator>
            </div>
            <div class="a1 b2 c2 d3 e4" id="imagem">
                <img src="Imagens Refeiçoes Prontas/Feijoada.png"/>
            </div>
            <div class="a3 b4 c4 d9 e8" id="itens">
                <b>Nome do Prato: </b><p>Feijoada</p>
                <p><b>Valor: </b>R$ 3.49</p>
                <b>Quantidade: </b><asp:TextBox ID="TextQuant4" runat="server" MaxLength="2" Width="30px"></asp:TextBox><br />
                <asp:RequiredFieldValidator ID="RfvQuant4" runat="server" ErrorMessage="Campo Não Informado" CssClass="rfv" ControlToValidate="TextQuant4"></asp:RequiredFieldValidator>
            </div>
            <div class="a12 b12 c12 d12 e12">
                <h2>Sobremesas</h2>
            </div>
            <div class="a1 b2 c2 d3 e4" id="imagem">
                <img src="Imagens Refeiçoes Prontas/Bolo de Cenoura.png"/>
            </div>
            <div class="a3 b4 c4 d9 e8" id="itens">
                <b>Nome do Prato: </b><p>Bolo de Cenoura com Calda</p>
                <p><b>Valor: </b>R$ 0.99</p>
                <b>Quantidade: </b><asp:TextBox ID="TextQuant5" runat="server" MaxLength="2" Width="30px"></asp:TextBox><br />
                <asp:RequiredFieldValidator ID="RfvQuant5" runat="server" ErrorMessage="Campo Não Informado" CssClass="rfv" ControlToValidate="TextQuant5"></asp:RequiredFieldValidator>
            </div>
            <div class="a1 b2 c2 d3 e4" id="imagem">
                <img src="Imagens Refeiçoes Prontas/Bolo de Chocolate.png"/>
            </div>
            <div class="a3 b4 c4 d9 e8" id="itens">
                <b>Nome do Prato: </b><p>Bolo de Chocolate</p>
                <p><b>Valor: </b>R$ 1.49</p>
                <b>Quantidade: </b><asp:TextBox ID="TextQuant6" runat="server" MaxLength="2" Width="30px"></asp:TextBox><br />
                <asp:RequiredFieldValidator ID="RfvQuant6" runat="server" ErrorMessage="Campo Não Informado" CssClass="rfv" ControlToValidate="TextQuant6"></asp:RequiredFieldValidator>
            </div>
            <div class="a1 b2 c2 d3 e4" id="imagem">
                <img src="Imagens Refeiçoes Prontas/Bolo de Morango.png"/>
            </div>
            <div class="a3 b4 c4 d9 e8" id="itens">
                <b>Nome do Prato: </b><p>Bolo de Morango</p>
                <p><b>Valor: </b>R$ 1.49</p>
                <b>Quantidade: </b><asp:TextBox ID="TextQuant7" runat="server" MaxLength="2" Width="30px"></asp:TextBox><br />
                <asp:RequiredFieldValidator ID="RfvQuant7" runat="server" ErrorMessage="Campo Não Informado" CssClass="rfv" ControlToValidate="TextQuant7"></asp:RequiredFieldValidator>
            </div>
            <div class="a1 b2 c2 d3 e4" id="imagem">
                <img src="Imagens Refeiçoes Prontas/Salada de Frutas.png"/>
            </div>
            <div class="a3 b4 c4 d9 e8" id="itens">
                <b>Nome do Prato: </b><p>Salada de Frutas</p>
                <p><b>Valor: </b>R$ 2.99</p>
                <b>Quantidade: </b><asp:TextBox ID="TextQuant8" runat="server" MaxLength="2" Width="30px"></asp:TextBox><br />
                <asp:RequiredFieldValidator ID="RfvQuant8" runat="server" ErrorMessage="Campo Não Informado" CssClass="rfv" ControlToValidate="TextQuant8"></asp:RequiredFieldValidator>
            </div>
            <div class="a12 b12 c12 d12 e12">
                <asp:Button ID="BtnFazer" runat="server" Text="Fazer Pedido" OnClick="BtnFazer_Click" />
                <input type="reset" id="BtnDesfazer" value="Desfazer Pedido" />
            </div>
            <div class="a12 b12 c12 d12 e12" id="mensagem">
                <asp:Label ID="LblMensagem" runat="server" Text=""></asp:Label>
            </div>
            <div class="a12 b12 c12 d12 e12">
                <asp:Button ID="BtnComfirmar" runat="server" Text="Comfirmar Pedido" Visible="False" Enabled="False" OnClick="BtnComfirmar_Click" />
                <asp:Button ID="BtnCancelar" runat="server" Text="Cancelar Pedido" Visible="False" Enabled="False" OnClick="BtnCancelar_Click" />
            </div>
        </div>
    </form>
    <div class="a12 b12 c12 d12 e12" id="footer">
        <p>Todos os Direitos Reservados &copy; 2025</p>
    </div>
</body>
</html>