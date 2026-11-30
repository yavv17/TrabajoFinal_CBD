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
    public partial class Procedimiento40InsertarVendedor : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            string idTexto = TextBox1.Text.Trim();
            object paramIdVendedor = DBNull.Value;

            if (!string.IsNullOrEmpty(idTexto))
            {
                if (!int.TryParse(idTexto, out int idVendedor))
                {
                    return;
                }
                paramIdVendedor = idVendedor;
            }

            string nombreVendedor = TextBox2.Text.Trim();
            if (string.IsNullOrEmpty(nombreVendedor))
            {
                return;
            }

            if (!int.TryParse(DropDownList1.SelectedValue, out int idDepartamento))
            {
                return;
            }

            if (!int.TryParse(DropDownList2.SelectedValue, out int idSucursal))
            {
                return;
            }

            string connStr = ConfigurationManager.ConnectionStrings["ConexionTechIADB"].ConnectionString;

            using (SqlConnection conn = new SqlConnection(connStr))
            using (SqlCommand cmd = new SqlCommand("dbo.AgregarVendedor", conn))
            {
                cmd.CommandType = CommandType.StoredProcedure;
                cmd.Parameters.Add("@id_vendedor", SqlDbType.Int).Value = paramIdVendedor;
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