using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;

namespace PROYECTO_WEB_CBD
{
    public partial class Procedimiento1InsertarEstado : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            string nombre = TextBox2.Text.Trim();
            if (string.IsNullOrEmpty(nombre))
            {
                return;
            }

            string connStr = ConfigurationManager.ConnectionStrings["ConexionTechIADB"].ConnectionString;

            using (SqlConnection conn = new SqlConnection(connStr))
            using (SqlCommand cmd = new SqlCommand("dbo.AgregarEstado", conn))
            {
                cmd.CommandType = CommandType.StoredProcedure;

                if (string.IsNullOrWhiteSpace(TextBox1.Text))
                {
                    cmd.Parameters.Add("@id_estado", SqlDbType.Int).Value = DBNull.Value;
                }
                else if (int.TryParse(TextBox1.Text.Trim(), out int idEstado))
                {
                    cmd.Parameters.Add("@id_estado", SqlDbType.Int).Value = idEstado;
                }
                else
                {
                    return;
                }

                cmd.Parameters.Add("@nom_estado", SqlDbType.VarChar, 40).Value = nombre;

                conn.Open();
                cmd.ExecuteNonQuery();
            }

            TextBox1.Text = string.Empty;
            TextBox2.Text = string.Empty;
            GridView1.DataBind();
        }
    }
}