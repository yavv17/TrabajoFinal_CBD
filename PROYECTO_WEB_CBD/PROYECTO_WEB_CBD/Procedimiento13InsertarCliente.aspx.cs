using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace PROYECTO_WEB_CBD
{
    public partial class Procedimiento13InsertarCliente : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            string nombreCliente = TextBox1.Text.Trim();
            string correoCliente = TextBox3.Text.Trim();
            string telCliente = TextBox4.Text.Trim();

            if (string.IsNullOrEmpty(nombreCliente))
            {
                return;
            }

            if (!int.TryParse(DropDownList1.SelectedValue, out int idEmpresa))
            {
                return;
            }

            if (!int.TryParse(DropDownList2.SelectedValue, out int idCiudad))
            {
                return;
            }

            string connStr = ConfigurationManager.ConnectionStrings["ConexionTechIADB"].ConnectionString;

            using (SqlConnection conn = new SqlConnection(connStr))
            using (SqlCommand cmd = new SqlCommand("dbo.AgregarCliente", conn))
            {
                cmd.CommandType = CommandType.StoredProcedure;

                if (string.IsNullOrWhiteSpace(TextBox2.Text))
                {
                    cmd.Parameters.Add("@id_cliente", SqlDbType.Int).Value = DBNull.Value;
                }
                else if (int.TryParse(TextBox2.Text.Trim(), out int idCliente))
                {
                    cmd.Parameters.Add("@id_cliente", SqlDbType.Int).Value = idCliente;
                }
                else
                {
                    return;
                }

                cmd.Parameters.Add("@nom_cliente", SqlDbType.VarChar, 60).Value = nombreCliente;
                cmd.Parameters.Add("@correo_cliente", SqlDbType.VarChar, 60).Value = correoCliente;
                cmd.Parameters.Add("@tel_cliente", SqlDbType.VarChar, 15).Value = telCliente;
                cmd.Parameters.Add("@id_empresa", SqlDbType.Int).Value = idEmpresa;
                cmd.Parameters.Add("@id_ciudad", SqlDbType.Int).Value = idCiudad;

                conn.Open();
                cmd.ExecuteNonQuery();
            }

            TextBox1.Text = string.Empty;
            TextBox2.Text = string.Empty;
            TextBox3.Text = string.Empty;
            TextBox4.Text = string.Empty;
            GridView1.DataBind();
        }
    }
}