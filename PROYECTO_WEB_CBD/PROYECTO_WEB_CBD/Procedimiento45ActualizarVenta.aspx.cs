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
    public partial class Procedimiento45ActualizarVenta : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            if (!int.TryParse(TextBox1.Text.Trim(), out int idVenta))
            {
                return;
            }

            DateTime fechaVenta = Calendar1.SelectedDate == DateTime.MinValue ? DateTime.Today : Calendar1.SelectedDate.Date;

            if (!int.TryParse(DropDownList4.SelectedValue, out int idCliente))
            {
                return;
            }

            if (!int.TryParse(DropDownList3.SelectedValue, out int idVendedor))
            {
                return;
            }

            if (!int.TryParse(DropDownList2.SelectedValue, out int idPlan))
            {
                return;
            }

            if (!int.TryParse(DropDownList1.SelectedValue, out int idMetodo))
            {
                return;
            }

            string connStr = ConfigurationManager.ConnectionStrings["ConexionTechIADB"].ConnectionString;

            using (SqlConnection conn = new SqlConnection(connStr))
            using (SqlCommand cmd = new SqlCommand("dbo.ActualizarVenta", conn))
            {
                cmd.CommandType = CommandType.StoredProcedure;
                cmd.Parameters.Add("@id_venta", SqlDbType.Int).Value = idVenta;
                cmd.Parameters.Add("@fecha_venta", SqlDbType.Date).Value = fechaVenta;
                cmd.Parameters.Add("@id_cliente", SqlDbType.Int).Value = idCliente;
                cmd.Parameters.Add("@id_vendedor", SqlDbType.Int).Value = idVendedor;
                cmd.Parameters.Add("@id_plan", SqlDbType.Int).Value = idPlan;
                cmd.Parameters.Add("@id_metodo", SqlDbType.Int).Value = idMetodo;

                conn.Open();
                cmd.ExecuteNonQuery();
            }

            TextBox1.Text = string.Empty;
            GridView1.DataBind();
        }
    }
}