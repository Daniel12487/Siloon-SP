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
    public partial class Cadastrar_Ingles : System.Web.UI.Page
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
                LblMensagem.Text = "This account is already registered.";
            }
            else
            {
                cnc.Close();
                cmd.CommandText = "insert into clientes (email, senha) values ('" + TextEmail.Text + "', '" + TextSenha.Text + "');";
                cnc.Open();
                cmd.ExecuteScalar();
                LblMensagem.Text = "Account registered successfully";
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
                LblMensagem.Text = "Successful login";
            }
            else
            {
                LblMensagem.Text = "Invalid email or password";
            }
            cnc.Close();
            cnc.Dispose();
        }
    }
}