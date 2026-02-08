<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Pagina Inicial Ingles.aspx.cs" Inherits="Siloon_SP.Pagina_Inicial_Ingles" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta http-equiv="Content-Type" name="viewport" content="width=device-width, initial-scale=1.0"/>
    <link href="Estilo.css" type="text/css" rel="stylesheet" />
    <title>Siloon SP</title>
</head>
<body>
    <div class="a12 b12 c12 d12 e12" id="header">
        <h1>Welcome to Siloon SP</h1>
    </div>
    <div class="a12 b12 c12 d12 e12" id="nav">
        <a href="Pagina Inicial Ingles.aspx">Home</a>
        <a href="Cadastrar Ingles.aspx">Register/Log in</a>
        <a href="Pagina Inicial.aspx">Traslate to Portuguese</a>
    </div>
    <div class="a12 b12 c12 d12 e12">
        <h2 id="txtSobreH2">About Siloon SP</h2><br />
        <p id="txtSobre">Siloon SP is a gastronomic company with the objective of meeting and adapting to social and market changes in a more connected and technological world in the gastronomic area, in the midst of an increasingly Connected World.</p>
    </div>
    <form id="form1" runat="server">
        <div class="a12 b12 c12 d12 e12">
            <div class="a12 b12 c12 d12 e12">
                <h2 id="txtInformeH2">Inform where to arrive.</h2>
            </div>
            <div class="a6 b6 c6 d12 e12">
                <div class="a4 b5 c6 d5 e6">
                    <b id="txtRua">Road:</b><br /><br />
                    <b id="txtBairro">Neighborhood:</b>
                </div>
                <div class="a8 b7 c6 d7 e6">
                    <asp:TextBox ID="TextRua" runat="server" MaxLength="40"></asp:TextBox><br />
                    <asp:RequiredFieldValidator ID="RfvRua" runat="server" ErrorMessage="Unspecified Field" CssClass="rfv" ControlToValidate="TextRua"></asp:RequiredFieldValidator><br />
                    <asp:TextBox ID="TextBairro" runat="server" MaxLength="40"></asp:TextBox><br />
                    <asp:RequiredFieldValidator ID="RfvBairro" runat="server" ErrorMessage="Unspecified Field" CssClass="rfv" ControlToValidate="TextBairro"></asp:RequiredFieldValidator><br />
                </div>
            </div>
            <div class="a6 b6 c6 d12 e12">
                <div class="a4 b5 c6 d5 e6">
                    <b id="txtCep">Zip code:</b><br /><br />
                    <b id="txtNumCas">House number:</b>
                </div>
                <div class="a8 b7 c6 d7 e6">
                    <asp:TextBox ID="TextCep" runat="server" MaxLength="8"></asp:TextBox><br />
                    <asp:RequiredFieldValidator ID="RfvCep" runat="server" ErrorMessage="Unspecified Field" CssClass="rfv" ControlToValidate="TextCep"></asp:RequiredFieldValidator><br />
                    <asp:TextBox ID="TextNumRes" runat="server" MaxLength="5"></asp:TextBox><br />
                    <asp:RequiredFieldValidator ID="RfvNumRes" runat="server" ErrorMessage="Unspecified Field" CssClass="rfv" ControlToValidate="TextNumRes"></asp:RequiredFieldValidator><br />
                </div>
            </div>
            <div class="a12 b12 c12 d12 e12">
                <h2 id="txtPedidoH2">Place your order.</h2>
            </div>
            <div class="a1 b2 c2 d3 e4" id="imagem">
                <img src="Imagens Refeiçoes Prontas/Arroz com Carne e Batata.png"/>
            </div>
            <div class="a3 b4 c4 d9 e8" id="itens">
                <b>Name of the Dish: </b><p>Rice with Meat and Potatoes</p>
                <p><b>Value: </b>US$ 2.49</p>
                <b>Quantity: </b><asp:TextBox ID="TextQuant1" runat="server" MaxLength="2" Width="30px"></asp:TextBox><br />
                <asp:RequiredFieldValidator ID="RfvQuant1" runat="server" ErrorMessage="Unspecified Field" CssClass="rfv" ControlToValidate="TextQuant1"></asp:RequiredFieldValidator>
            </div>
            <div class="a1 b2 c2 d3 e4" id="imagem">
                <img src="Imagens Refeiçoes Prontas/Arroz com Frango e Batata.png"/>
            </div>
            <div class="a3 b4 c4 d9 e8" id="itens">
                <b>Name of the Dish: </b><p>Rice with Chicken and Potatoes</p>
                <p><b>Value: </b>US$ 1.99</p>
                <b>Quantity: </b><asp:TextBox ID="TextQuant2" runat="server" MaxLength="2" Width="30px"></asp:TextBox><br />
                <asp:RequiredFieldValidator ID="RfvQuant2" runat="server" ErrorMessage="Unspecified Field" CssClass="rfv" ControlToValidate="TextQuant2"></asp:RequiredFieldValidator>
            </div>
            <div class="a1 b2 c2 d3 e4" id="imagem">
                <img src="Imagens Refeiçoes Prontas/Macarronada.png"/>
            </div>
            <div class="a3 b4 c4 d9 e8" id="itens">
                <b>Name of the Dish: </b><p>Spaghetti</p>
                <p><b>Value: </b>US$ 2.49</p>
                <b>Quantity: </b><asp:TextBox ID="TextQuant3" runat="server" MaxLength="2" Width="30px"></asp:TextBox><br />
                <asp:RequiredFieldValidator ID="RfvQuant3" runat="server" ErrorMessage="Unspecified Field" CssClass="rfv" ControlToValidate="TextQuant3"></asp:RequiredFieldValidator>
            </div>
            <div class="a1 b2 c2 d3 e4" id="imagem">
                <img src="Imagens Refeiçoes Prontas/Feijoada.png"/>
            </div>
            <div class="a3 b4 c4 d9 e8" id="itens">
                <b>Name of the Dish: </b><p>Rice and Beans with Meat</p>
                <p><b>Value: </b>US$ 3.49</p>
                <b>Quantity: </b><asp:TextBox ID="TextQuant4" runat="server" MaxLength="2" Width="30px"></asp:TextBox><br />
                <asp:RequiredFieldValidator ID="RfvQuant4" runat="server" ErrorMessage="Unspecified Field" CssClass="rfv" ControlToValidate="TextQuant4"></asp:RequiredFieldValidator>
            </div>
            <div class="a12 b12 c12 d12 e12">
                <h2>Dessert</h2>
            </div>
            <div class="a1 b2 c2 d3 e4" id="imagem">
                <img src="Imagens Refeiçoes Prontas/Bolo de Cenoura.png"/>
            </div>
            <div class="a3 b4 c4 d9 e8" id="itens">
                <b>Name of the Dish: </b><p>Carrot Cake with Syrup</p>
                <p><b>Value: </b>US$ 0.99</p>
                <b>Quantity: </b><asp:TextBox ID="TextQuant5" runat="server" MaxLength="2" Width="30px"></asp:TextBox><br />
                <asp:RequiredFieldValidator ID="RfvQuant5" runat="server" ErrorMessage="Unspecified Field" CssClass="rfv" ControlToValidate="TextQuant5"></asp:RequiredFieldValidator>
            </div>
            <div class="a1 b2 c2 d3 e4" id="imagem">
                <img src="Imagens Refeiçoes Prontas/Bolo de Chocolate.png"/>
            </div>
            <div class="a3 b4 c4 d9 e8" id="itens">
                <b>Name of the Dish: </b><p>Chocolate Cake</p>
                <p><b>Value: </b>US$ 1.49</p>
                <b>Quantity: </b><asp:TextBox ID="TextQuant6" runat="server" MaxLength="2" Width="30px"></asp:TextBox><br />
                <asp:RequiredFieldValidator ID="RfvQuant6" runat="server" ErrorMessage="Unspecified Field" CssClass="rfv" ControlToValidate="TextQuant6"></asp:RequiredFieldValidator>
            </div>
            <div class="a1 b2 c2 d3 e4" id="imagem">
                <img src="Imagens Refeiçoes Prontas/Bolo de Morango.png"/>
            </div>
            <div class="a3 b4 c4 d9 e8" id="itens">
                <b>Name of the Dish: </b><p>Strawberry Cake</p>
                <p><b>Value: </b>US$ 1.49</p>
                <b>Quantity: </b><asp:TextBox ID="TextQuant7" runat="server" MaxLength="2" Width="30px"></asp:TextBox><br />
                <asp:RequiredFieldValidator ID="RfvQuant7" runat="server" ErrorMessage="Unspecified Field" CssClass="rfv" ControlToValidate="TextQuant7"></asp:RequiredFieldValidator>
            </div>
            <div class="a1 b2 c2 d3 e4" id="imagem">
                <img src="Imagens Refeiçoes Prontas/Salada de Frutas.png"/>
            </div>
            <div class="a3 b4 c4 d9 e8" id="itens">
                <b>Name of the Dish: </b><p>Fruit Salad</p>
                <p><b>Value: </b>US$ 2.99</p>
                <b>Quantity: </b><asp:TextBox ID="TextQuant8" runat="server" MaxLength="2" Width="30px"></asp:TextBox><br />
                <asp:RequiredFieldValidator ID="RfvQuant8" runat="server" ErrorMessage="Unspecified Field" CssClass="rfv" ControlToValidate="TextQuant8"></asp:RequiredFieldValidator>
            </div>
            <div class="a12 b12 c12 d12 e12">
                <asp:Button ID="BtnFazer" runat="server" Text="Place Order" OnClick="BtnFazer_Click" />
                <input type="reset" id="BtnDesfazer" value="Undo Order" />
            </div>
            <div class="a12 b12 c12 d12 e12">
                <asp:Label ID="LblMensagem" runat="server" Text=""></asp:Label>
            </div>
            <div class="a12 b12 c12 d12 e12">
                <asp:Button ID="BtnComfirmar" runat="server" Text="Comfirmar Order" Visible="False" Enabled="False" OnClick="BtnComfirmar_Click" />
                <asp:Button ID="BtnCancelar" runat="server" Text="Cancel Order" Visible="False" Enabled="False" OnClick="BtnCancelar_Click" />
            </div>
        </div>
    </form>
    <div class="a12 b12 c12 d12 e12" id="footer">
        <p>All rights reserved &copy; 2025</p>
    </div>
</body>
</html>