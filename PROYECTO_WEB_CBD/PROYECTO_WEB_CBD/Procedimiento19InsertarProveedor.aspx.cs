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
    public partial class Procedimiento19InsertarProveedor : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            string nombreProveedor = TextBox2.Text.Trim();
            if (string.IsNullOrEmpty(nombreProveedor))
            {
                return;
            }

            if (!int.TryParse(DropDownList1.SelectedValue, out int idPais))
            {
                return;
            }

            string connStr = ConfigurationManager.ConnectionStrings["ConexionTechIADB"].ConnectionString;

            using (SqlConnection conn = new SqlConnection(connStr))
            using (SqlCommand cmd = new SqlCommand("dbo.AgregarProveedor", conn))
            {
                cmd.CommandType = CommandType.StoredProcedure;

                if (string.IsNullOrWhiteSpace(TextBox1.Text))
                {
                    cmd.Parameters.Add("@id_proveedor", SqlDbType.Int).Value = DBNull.Value;
                }
                else if (int.TryParse(TextBox1.Text.Trim(), out int idProveedor))
                {
                    cmd.Parameters.Add("@id_proveedor", SqlDbType.Int).Value = idProveedor;
                }
                else
                {
                    return;
                }

                cmd.Parameters.Add("@nom_proveedor", SqlDbType.VarChar, 60).Value = nombreProveedor;
                cmd.Parameters.Add("@id_pais", SqlDbType.Int).Value = idPais;

                conn.Open();
                cmd.ExecuteNonQuery();
            }

            TextBox1.Text = string.Empty;
            TextBox2.Text = string.Empty;
            GridView1.DataBind();
        }
    }
}