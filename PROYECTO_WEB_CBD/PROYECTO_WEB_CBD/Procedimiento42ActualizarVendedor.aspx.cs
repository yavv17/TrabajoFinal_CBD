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
    public partial class Procedimiento42ActualizarVendedor : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            if (!int.TryParse(TextBox1.Text.Trim(), out int idVendedor))
            {
                return;
            }

            string nombreVendedor = TextBox2.Text.Trim();
            if (string.IsNullOrEmpty(nombreVendedor))
            {
                return;
            }

            if (!int.TryParse(DropDownList2.SelectedValue, out int idDepartamento))
            {
                return;
            }

            if (!int.TryParse(DropDownList1.SelectedValue, out int idSucursal))
            {
                return;
            }

            string connStr = ConfigurationManager.ConnectionStrings["ConexionTechIADB"].ConnectionString;

            using (SqlConnection conn = new SqlConnection(connStr))
            using (SqlCommand cmd = new SqlCommand("dbo.ActualizarVendedor", conn))
            {
                cmd.CommandType = CommandType.StoredProcedure;
                cmd.Parameters.Add("@id_vendedor", SqlDbType.Int).Value = idVendedor;
                cmd.Parameters.Add("@nom_vendedor", SqlDbType.VarChar, 60).Value = nombreVendedor;
                cmd.Parameters.Add("@id_departamento", SqlDbType.Int).Value = idDepartamento;
                cmd.Parameters.Add("@id_sucursal", SqlDbType.Int).Value = idSucursal;

                conn.Open();
                cmd.ExecuteNonQuery();
            }

            TextBox1.Text = string.Empty;
            TextBox2.Text = string.Empty;
            GridView1.DataBind();
        }
    }
}