using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;

namespace PROYECTO_WEB_CBD
{
    public partial class Procedimiento31InsertarMetodoPago : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                lblMensaje.Text = string.Empty;
            }
        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            lblMensaje.Text = string.Empty;
            lblMensaje.ForeColor = System.Drawing.Color.Red;

            string idTexto = TextBox1.Text.Trim();
            object paramIdMetodo = DBNull.Value;

            if (!string.IsNullOrEmpty(idTexto))
            {
                if (!int.TryParse(idTexto, out int idMetodo))
                {
                    lblMensaje.Text = "Ingresa un ID numérico válido o déjalo vacío para autogenerarlo.";
                    return;
                }
                paramIdMetodo = idMetodo;
            }

            string nombreMetodo = TextBox2.Text.Trim();
            if (string.IsNullOrEmpty(nombreMetodo))
            {
                lblMensaje.Text = "Ingresa el nombre del método de pago.";
                return;
            }

            try
            {
                string connStr = ConfigurationManager.ConnectionStrings["ConexionTechIADB"].ConnectionString;

                using (SqlConnection conn = new SqlConnection(connStr))
                using (SqlCommand cmd = new SqlCommand("dbo.AgregarMetodoPago", conn))
                {
                    cmd.CommandType = CommandType.StoredProcedure;
                    cmd.Parameters.Add("@id_metodo", SqlDbType.Int).Value = paramIdMetodo;
                    cmd.Parameters.Add("@nom_metodo", SqlDbType.VarChar, 30).Value = nombreMetodo;

                    conn.Open();
                    cmd.ExecuteNonQuery();
                }

                OrigenDatosGridViewProcedimiento31.DataBind();
                GridView1.DataBind();

                TextBox1.Text = string.Empty;
                TextBox2.Text = string.Empty;
            }
            catch (Exception ex)
            {
                lblMensaje.Text = "Error al agregar: " + ex.Message;
            }
        }
    }
}