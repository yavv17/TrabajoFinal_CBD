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
    public partial class Procedimiento28InsertarPlanSuscripcion : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            string nombrePlan = TextBox2.Text.Trim();
            if (string.IsNullOrEmpty(nombrePlan))
            {
                return;
            }

            if (!int.TryParse(TextBox3.Text.Trim(), out int duracionMeses))
            {
                return;
            }

            string connStr = ConfigurationManager.ConnectionStrings["ConexionTechIADB"].ConnectionString;

            using (SqlConnection conn = new SqlConnection(connStr))
            using (SqlCommand cmd = new SqlCommand("dbo.AgregarPlanSuscripcion", conn))
            {
                cmd.CommandType = CommandType.StoredProcedure;

                if (string.IsNullOrWhiteSpace(TextBox1.Text))
                {
                    cmd.Parameters.Add("@id_plan", SqlDbType.Int).Value = DBNull.Value;
                }
                else if (int.TryParse(TextBox1.Text.Trim(), out int idPlan))
                {
                    cmd.Parameters.Add("@id_plan", SqlDbType.Int).Value = idPlan;
                }
                else
                {
                    return;
                }

                cmd.Parameters.Add("@nom_plan", SqlDbType.VarChar, 60).Value = nombrePlan;
                cmd.Parameters.Add("@duracion_meses", SqlDbType.Int).Value = duracionMeses;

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