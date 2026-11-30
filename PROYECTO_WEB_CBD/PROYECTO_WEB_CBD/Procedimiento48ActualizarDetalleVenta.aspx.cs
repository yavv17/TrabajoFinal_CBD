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
    public partial class Procedimiento38ActualizarDetalleVenta : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            if (!int.TryParse(TextBox1.Text.Trim(), out int idDetalle))
            {
                return;
            }

            if (!int.TryParse(TextBox2.Text.Trim(), out int cantidad))
            {
                return;
            }

            if (!int.TryParse(DropDownList2.SelectedValue, out int idVenta))
            {
                return;
            }

            if (!int.TryParse(DropDownList1.SelectedValue, out int idProducto))
            {
                return;
            }

            string connStr = ConfigurationManager.ConnectionStrings["ConexionTechIADB"].ConnectionString;

            using (SqlConnection conn = new SqlConnection(connStr))
            using (SqlCommand cmd = new SqlCommand("dbo.ActualizarDetalleVenta", conn))
            {
                cmd.CommandType = CommandType.StoredProcedure;
                cmd.Parameters.Add("@id_detalle", SqlDbType.Int).Value = idDetalle;
                cmd.Parameters.Add("@id_venta", SqlDbType.Int).Value = idVenta;
                cmd.Parameters.Add("@id_producto", SqlDbType.Int).Value = idProducto;
                cmd.Parameters.Add("@cantidad", SqlDbType.Int).Value = cantidad;

                conn.Open();
                cmd.ExecuteNonQuery();
            }

            TextBox1.Text = string.Empty;
            TextBox2.Text = string.Empty;
            GridView1.DataBind();
        }
    }
}