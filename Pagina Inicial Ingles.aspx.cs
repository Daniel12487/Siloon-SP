using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using MySql.Data;
using MySql.Data.MySqlClient;

namespace Siloon_SP
{
    public partial class Pagina_Inicial_Ingles : System.Web.UI.Page
    {
        int[] pedidos = new int[8];
        float[] valorPedido = new float[8];
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void BtnFazer_Click(object sender, EventArgs e)
        {
            float valorTotal = 0.0F;
            valorPedido[0] = 2.49F;
            valorPedido[1] = 1.99F;
            valorPedido[2] = 2.49F;
            valorPedido[3] = 3.49F;
            valorPedido[4] = 0.99F;
            valorPedido[5] = 1.49F;
            valorPedido[6] = 1.49F;
            valorPedido[7] = 2.99F;
            pedidos[0] = Convert.ToInt32(TextQuant1.Text);
            pedidos[1] = Convert.ToInt32(TextQuant2.Text);
            pedidos[2] = Convert.ToInt32(TextQuant3.Text);
            pedidos[3] = Convert.ToInt32(TextQuant4.Text);
            pedidos[4] = Convert.ToInt32(TextQuant5.Text);
            pedidos[5] = Convert.ToInt32(TextQuant6.Text);
            pedidos[6] = Convert.ToInt32(TextQuant7.Text);
            pedidos[7] = Convert.ToInt32(TextQuant8.Text);
            for (int i = 0; i <= 7; i++)
            {
                valorTotal = valorTotal + valorPedido[i] * pedidos[i];
            }
            BtnFazer.Enabled = false;
            BtnComfirmar.Visible = true;
            BtnComfirmar.Enabled = true;
            BtnCancelar.Visible = true;
            BtnCancelar.Enabled = true;
            LblMensagem.Text = "Are you sure you want to confirm your order? the total order amount is" + valorTotal;
        }

        protected void BtnCancelar_Click(object sender, EventArgs e)
        {
            BtnFazer.Enabled = true;
            BtnComfirmar.Visible = false;
            BtnComfirmar.Enabled = false;
            BtnCancelar.Visible = false;
            BtnCancelar.Enabled = false;
            LblMensagem.Text = "";
        }

        protected void BtnComfirmar_Click(object sender, EventArgs e)
        {
            string todosPedidos = "";
            for (int i = 0; i <= 7; i++)
            {
                if (pedidos[i] >= 0)
                {
                    todosPedidos += (i + 1) + "° Item = " + pedidos[i];
                }
            }
            MySqlConnection cnc = new MySqlConnection();
            MySqlCommand cmd = new MySqlCommand();

            cnc.ConnectionString = "server=127.0.0.1; user=root; database=siloon; password=root;";
            cmd.Connection = cnc;
            cmd.CommandText = "select cep, bairro, rua, numero_casa, pedido_feito from pedidos_feitos where cep = " + TextCep.Text + " and bairro = '" + TextBairro.Text + "' and rua = '" + TextRua.Text + "' and numero_casa = " + TextNumRes.Text + " and pedido_feito = '" + todosPedidos + "';";
            cnc.Open();
            MySqlDataReader dr = cmd.ExecuteReader();
            if (dr.HasRows)
            {
                LblMensagem.Text = "The order has already been placed for this location";
            }
            else
            {
                cnc.Close();
                cmd.CommandText = "insert into pedidos_feitos (cep, bairro, rua, numero_casa, pedido_feito) values (" + TextCep.Text + ", '" + TextBairro.Text + "', '" + TextRua.Text + "', " + TextNumRes.Text + ", '" + todosPedidos + "');";
                cnc.Open();
                cmd.ExecuteScalar();
                LblMensagem.Text = "Order placed successfully";
            }
            cnc.Close();
            cnc.Dispose();
            BtnFazer.Enabled = true;
            BtnComfirmar.Visible = false;
            BtnComfirmar.Enabled = false;
            BtnCancelar.Visible = false;
            BtnCancelar.Enabled = false;
            LblMensagem.Text = "";
            TextQuant1.Text = "";
            TextQuant2.Text = "";
            TextQuant3.Text = "";
            TextQuant4.Text = "";
            TextQuant5.Text = "";
            TextQuant6.Text = "";
            TextQuant7.Text = "";
            TextQuant8.Text = "";
            TextNumRes.Text = "";
            TextCep.Text = "";
            TextRua.Text = "";
            TextBairro.Text = "";
        }
    }
}