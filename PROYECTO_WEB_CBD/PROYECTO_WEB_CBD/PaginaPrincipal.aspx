<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="PaginaPrincipal.aspx.cs" Inherits="PROYECTO_WEB_CBD.PaginaPrincipal" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Inicio | Base de Datos</title>
    <link href="estilos.css" rel="stylesheet" />
</head>
<body class="inicio">
    <form id="form1" runat="server">

        <header class="encabezado">
            <h1>Panel principal</h1>
            <p>Selecciona un módulo para consultar, ejecutar procedimientos o revisar las gráficas de ventas.</p>
        </header>

        <main class="contenedor">
            <div class="grid">

                <section class="tarjeta">
                    <h2 class="tarjeta-titulo"><span class="numero">1</span> Consultas sencillas</h2>
                    <p class="tarjeta-texto">25 consultas de una sola tabla.</p>
                    <div class="acciones">
                        <asp:HyperLink ID="HyperLink1" runat="server" CssClass="accion" NavigateUrl="~/PaginaConsultasSencillas.aspx">Abrir módulo</asp:HyperLink>
                    </div>
                </section>

                <section class="tarjeta">
                    <h2 class="tarjeta-titulo"><span class="numero">2</span> Consultas multitabla</h2>
                    <p class="tarjeta-texto">25 consultas que combinan varias tablas.</p>
                    <div class="acciones">
                        <asp:HyperLink ID="HyperLink2" runat="server" CssClass="accion" NavigateUrl="~/PaginaConsultasMultitabla.aspx">Abrir módulo</asp:HyperLink>
                    </div>
                </section>

                <section class="tarjeta">
                    <h2 class="tarjeta-titulo"><span class="numero">3</span> Procedimientos almacenados</h2>
                    <p class="tarjeta-texto">Insertar, buscar y actualizar registros de cada entidad.</p>
                    <div class="acciones">
                        <asp:HyperLink ID="HyperLink3" runat="server" CssClass="accion" NavigateUrl="~/PaginaProcedimientos.aspx">Abrir módulo</asp:HyperLink>
                    </div>
                </section>

                <section class="tarjeta">
                    <h2 class="tarjeta-titulo"><span class="numero">4</span> Gráficas</h2>
                    <p class="tarjeta-texto">Ingresos por método de pago y por país del proveedor.</p>
                    <div class="acciones">
                        <asp:HyperLink ID="HyperLink4" runat="server" CssClass="accion" NavigateUrl="~/PaginaGrafica.aspx">Abrir módulo</asp:HyperLink>
                    </div>
                </section>

            </div>
        </main>

    </form>
</body>
</html>