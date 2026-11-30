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
    public partial class ProcedimientoAlmacenado1_Insertar_ : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            string nombreCiudad = TextBox2.Text.Trim();
            if (string.IsNullOrEmpty(nombreCiudad))
            {
                return;
            }

            if (!int.TryParse(DropDownList1.SelectedValue, out int idEstado))
            {
                return;
            }

            string connStr = ConfigurationManager.ConnectionStrings["ConexionTechIADB"].ConnectionString;

            using (SqlConnection conn = new SqlConnection(connStr))
            using (SqlCommand cmd = new SqlCommand("dbo.AgregarCiudad", conn))
            {
                cmd.CommandType = CommandType.StoredProcedure;

                if (string.IsNullOrWhiteSpace(TextBox1.Text))
                {
                    cmd.Parameters.Add("@id_ciudad", SqlDbType.Int).Value = DBNull.Value;
                }
                else if (int.TryParse(TextBox1.Text.Trim(), out int idCiudad))
                {
                    cmd.Parameters.Add("@id_ciudad", SqlDbType.Int).Value = idCiudad;
                }
                else
                {
                    return;
                }

                cmd.Parameters.Add("@nom_ciudad", SqlDbType.VarChar, 40).Value = nombreCiudad;
                cmd.Parameters.Add("@id_estado", SqlDbType.Int).Value = idEstado;

                conn.Open();
                cmd.ExecuteNonQuery();
            }

            TextBox1.Text = string.Empty;
            TextBox2.Text = string.Empty;
            GridView1.DataBind();
        }
    }
}