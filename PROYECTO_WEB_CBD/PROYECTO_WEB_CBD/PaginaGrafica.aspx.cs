using System;
using System.Drawing;
using System.Web.UI.DataVisualization.Charting;

namespace PROYECTO_WEB_CBD
{
    public partial class PaginaGrafica : System.Web.UI.Page
    {
        // Paleta morada del proyecto, de oscuro a claro
        private static readonly Color[] PaletaMorada =
        {
            ColorTranslator.FromHtml("#2e1065"),
            ColorTranslator.FromHtml("#5b21b6"),
            ColorTranslator.FromHtml("#7c3aed"),
            ColorTranslator.FromHtml("#8b5cf6"),
            ColorTranslator.FromHtml("#a78bfa"),
            ColorTranslator.FromHtml("#c4b5fd"),
            ColorTranslator.FromHtml("#6d28d9"),
            ColorTranslator.FromHtml("#ddd6fe")
        };

        private static readonly Color TextoPrincipal = ColorTranslator.FromHtml("#2e1065");
        private static readonly Color TextoSecundario = ColorTranslator.FromHtml("#3b3555");
        private static readonly Color LineaGuia = ColorTranslator.FromHtml("#8b5cf6");

        protected void Page_Load(object sender, EventArgs e)
        {
        }

        protected void Chart1_Load(object sender, EventArgs e)
        {
            // Pastel en 3D con inclinación suave
            AplicarBase(Chart1);

            ChartArea area = Chart1.ChartAreas[0];
            area.Area3DStyle.Enable3D = true;
            area.Area3DStyle.Inclination = 35;
            area.Area3DStyle.Rotation = 25;
            area.Area3DStyle.PointDepth = 80;
            area.Area3DStyle.LightStyle = LightStyle.Realistic;

            foreach (Series serie in Chart1.Series)
            {
                EstiloEtiquetas(serie);
            }
        }

        protected void Chart2_Load(object sender, EventArgs e)
        {
            // Dona en 2D con anillo más delgado
            AplicarBase(Chart2);

            foreach (Series serie in Chart2.Series)
            {
                serie["DoughnutRadius"] = "65";
                serie["CollectedThreshold"] = "0";
                EstiloEtiquetas(serie);
            }
        }

        private void AplicarBase(Chart grafica)
        {
            grafica.Palette = ChartColorPalette.None;
            grafica.PaletteCustomColors = PaletaMorada;
            grafica.BackColor = Color.White;
            grafica.AntiAliasing = AntiAliasingStyles.All;
            grafica.TextAntiAliasingQuality = TextAntiAliasingQuality.High;

            // Sin leyenda: las etiquetas ya muestran el nombre y el porcentaje
            grafica.Legends.Clear();

            ChartArea area = grafica.ChartAreas[0];
            area.BackColor = Color.White;
            area.BorderWidth = 0;
        }

        private void EstiloEtiquetas(Series serie)
        {
            // Bordes finos: separan los sectores sin cargar la imagen
            serie.BorderColor = Color.White;
            serie.BorderWidth = 1;

            // Etiquetas afuera, con línea guía discreta
            serie["PieLabelStyle"] = "Outside";
            serie["PieLineColor"] = "#c4b5fd";
            serie.LabelForeColor = TextoSecundario;
            serie.Font = new Font("Segoe UI", 9f, FontStyle.Regular);
        }
    }
}