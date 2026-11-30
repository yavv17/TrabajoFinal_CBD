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
    public partial class Procedimiento37InsertarSucursal : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            string idTexto = TextBox1.Text.Trim();
            object paramIdSucursal = DBNull.Value;

            if (!string.IsNullOrEmpty(idTexto))
            {
                if (!int.TryParse(idTexto, out int idSucursal))
                {
                    return;
                }
                paramIdSucursal = idSucursal;
            }

            string nombreSucursal = TextBox2.Text.Trim();
            if (string.IsNullOrEmpty(nombreSucursal))
            {
                return;
            }

            if (!int.TryParse(DropDownList1.SelectedValue, out int idCiudad))
            {
                return;
            }

            string connStr = ConfigurationManager.ConnectionStrings["ConexionTechIADB"].ConnectionString;

            using (SqlConnection conn = new SqlConnection(connStr))
            using (SqlCommand cmd = new SqlCommand("dbo.AgregarSucursal", conn))
            {
                cmd.CommandType = CommandType.StoredProcedure;
                cmd.Parameters.Add("@id_sucursal", SqlDbType.Int).Value = paramIdSucursal;
                cmd.Parameters.Add("@nom_sucursal", SqlDbType.VarChar, 40).Value = nombreSucursal;
                cmd.Parameters.Add("@id_ciudad", SqlDbType.Int).Value = idCiudad;

                conn.Open();
                cmd.ExecuteNonQuery();
            }

            TextBox1.Text = string.Empty;
            TextBox2.Text = string.Empty;
            GridView1.DataBind();
        }
    }
}