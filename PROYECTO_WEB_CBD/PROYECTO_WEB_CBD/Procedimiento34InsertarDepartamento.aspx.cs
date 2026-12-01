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
    public partial class Procedimiento34InsertarDepartamento : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            string idTexto = TextBox1.Text.Trim();
            object paramIdDepartamento = DBNull.Value;

            if (!string.IsNullOrEmpty(idTexto))
            {
                if (!int.TryParse(idTexto, out int idDepartamento))
                {
                    return;
                }
                paramIdDepartamento = idDepartamento;
            }

            string nombreDepartamento = TextBox2.Text.Trim();
            if (string.IsNullOrEmpty(nombreDepartamento))
            {
                return;
            }

            string connStr = ConfigurationManager.ConnectionStrings["ConexionTechIADB"].ConnectionString;

            using (SqlConnection conn = new SqlConnection(connStr))
            using (SqlCommand cmd = new SqlCommand("dbo.AgregarDepartamento", conn))
            {
                cmd.CommandType = CommandType.StoredProcedure;
                cmd.Parameters.Add("@id_departamento", SqlDbType.Int).Value = paramIdDepartamento;
                cmd.Parameters.Add("@nom_departamento", SqlDbType.VarChar, 40).Value = nombreDepartamento;

                conn.Open();
                cmd.ExecuteNonQuery();
            }

            TextBox1.Text = string.Empty;
            TextBox2.Text = string.Empty;
            GridView1.DataBind();
        }
    }
}