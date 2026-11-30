using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Globalization;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace PROYECTO_WEB_CBD
{
    public partial class Procedimiento25InsertarProducto : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            string nombreProducto = TextBox2.Text.Trim();
            if (string.IsNullOrEmpty(nombreProducto))
            {
                return;
            }

            string precioTexto = TextBox3.Text.Trim().Replace(',', '.');
            if (!decimal.TryParse(precioTexto, NumberStyles.Any, CultureInfo.InvariantCulture, out decimal precioUnitario))
            {
                return;
            }

            if (!int.TryParse(DropDownList1.SelectedValue, out int idCategoria))
            {
                return;
            }

            if (!int.TryParse(DropDownList2.SelectedValue, out int idProveedor))
            {
                return;
            }

            string connStr = ConfigurationManager.ConnectionStrings["ConexionTechIADB"].ConnectionString;

            using (SqlConnection conn = new SqlConnection(connStr))
            using (SqlCommand cmd = new SqlCommand("dbo.AgregarProducto", conn))
            {
                cmd.CommandType = CommandType.StoredProcedure;

                if (string.IsNullOrWhiteSpace(TextBox1.Text))
                {
                    cmd.Parameters.Add("@id_producto", SqlDbType.Int).Value = DBNull.Value;
                }
                else if (int.TryParse(TextBox1.Text.Trim(), out int idProducto))
                {
                    cmd.Parameters.Add("@id_producto", SqlDbType.Int).Value = idProducto;
                }
                else
                {
                    return;
                }

                cmd.Parameters.Add("@nom_producto", SqlDbType.VarChar, 60).Value = nombreProducto;
                cmd.Parameters.Add("@precio_unitario", SqlDbType.Decimal).Value = precioUnitario;
                cmd.Parameters.Add("@id_categoria", SqlDbType.Int).Value = idCategoria;
                cmd.Parameters.Add("@id_proveedor", SqlDbType.Int).Value = idProveedor;

                conn.Open();
                cmd.ExecuteNonQuery();
            }

            TextBox1.Text = string.Empty;
            TextBox2.Text = string.Empty;
            TextBox3.Text = string.Empty;
            GridView1.DataBind();
        }
    }
}