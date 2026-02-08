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
    public partial class Cadastrar : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void ButtonCadastro_Click(object sender, EventArgs e)
        {
            MySqlConnection cnc = new MySqlConnection();
            MySqlCommand cmd = new MySqlCommand();
            cnc.ConnectionString = "server=127.0.0.1; user=root; database=siloon; password=root;";
            cmd.Connection = cnc;
            cmd.CommandText = "select email, senha from clientes where email = '" + TextEmail.Text + "' and senha = '" + TextSenha.Text + "';";
            cnc.Open();
            MySqlDataReader dr = cmd.ExecuteReader();
            if (dr.HasRows)
            {
                LblMensagem.Text = "Essa Conta já esta Cadastrada.";
            }
            else
            {
                cnc.Close();
                cmd.CommandText = "insert into clientes (email, senha) values ('" + TextEmail.Text + "', '" + TextSenha.Text + "');";
                cnc.Open();
                cmd.ExecuteScalar();
                LblMensagem.Text = "Conta Cadastrada com Sucesso";
                cnc.Close();
                cnc.Dispose();
            }
        }

        protected void ButtonLogin_Click(object sender, EventArgs e)
        {
            MySqlConnection cnc = new MySqlConnection();
            MySqlCommand cmd = new MySqlCommand();
            cnc.ConnectionString = "server=127.0.0.1; user=root; database=siloon; password=root;";
            cmd.Connection = cnc;
            cmd.CommandText = "select email, senha from clientes where email = '" + TextEmail.Text + "' and senha = '" + TextSenha.Text + "';";
            cnc.Open();
            MySqlDataReader dr = cmd.ExecuteReader();
            if (dr.HasRows)
            {
                LblMensagem.Text = "Login feito com Sucesso";
            }
            else
            {
                LblMensagem.Text = "Email ou Senha são invalidos";
            }
            cnc.Close();
            cnc.Dispose();
        }
    }
}