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
    public partial class Procedimiento16InsertarPais : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            string nombrePais = TextBox2.Text.Trim();
            if (string.IsNullOrEmpty(nombrePais))
            {
                return;
            }

            string connStr = ConfigurationManager.ConnectionStrings["ConexionTechIADB"].ConnectionString;

            using (SqlConnection conn = new SqlConnection(connStr))
            using (SqlCommand cmd = new SqlCommand("dbo.AgregarPais", conn))
            {
                cmd.CommandType = CommandType.StoredProcedure;

                if (string.IsNullOrWhiteSpace(TextBox1.Text))
                {
                    cmd.Parameters.Add("@id_pais", SqlDbType.Int).Value = DBNull.Value;
                }
                else if (int.TryParse(TextBox1.Text.Trim(), out int idPais))
                {
                    cmd.Parameters.Add("@id_pais", SqlDbType.Int).Value = idPais;
                }
                else
                {
                    return;
                }

                cmd.Parameters.Add("@nom_pais", SqlDbType.VarChar, 60).Value = nombrePais;

                conn.Open();
                cmd.ExecuteNonQuery();
            }

            TextBox1.Text = string.Empty;
            TextBox2.Text = string.Empty;
            GridView1.DataBind();
        }
    }
}