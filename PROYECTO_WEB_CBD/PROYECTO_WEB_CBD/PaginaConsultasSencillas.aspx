<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="PaginaConsultasSencillas.aspx.cs" Inherits="PROYECTO_WEB_CBD.PaginaConsultasBasicas" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Consultas Sencillas</title>
    <link href="estilos.css" rel="stylesheet" />
</head>
<body class="procedimientos">
    <form id="form1" runat="server">

        <header class="encabezado">
            <h1>Consultas sencillas</h1>
            <p>25 consultas sobre una sola tabla: filtros, orden, cálculos y agrupaciones.</p>
        </header>

        <main class="contenedor">
            <div class="grid">

                <section class="tarjeta">
                    <h2 class="tarjeta-titulo"><span class="numero">1</span> Productos</h2>
                    <div class="acciones">
                        <asp:HyperLink ID="HyperLink1" runat="server" CssClass="accion" NavigateUrl="~/ConsultaSencilla1.aspx">Catálogo completo de productos</asp:HyperLink>
                        <asp:HyperLink ID="HyperLink4" runat="server" CssClass="accion" NavigateUrl="~/ConsultaSencilla2.aspx">Nombre, precio y precio con IVA de los productos</asp:HyperLink>
                        <asp:HyperLink ID="HyperLink5" runat="server" CssClass="accion" NavigateUrl="~/ConsultaSencilla3.aspx">Productos ordenados por precio de mayor a menor</asp:HyperLink>
                        <asp:HyperLink ID="HyperLink6" runat="server" CssClass="accion" NavigateUrl="~/ConsultaSencilla4.aspx">Productos que cuestan más de $5,000</asp:HyperLink>
                        <asp:HyperLink ID="HyperLink7" runat="server" CssClass="accion" NavigateUrl="~/ConsultaSencilla5.aspx">Productos con precio entre $2,000 y $5,000</asp:HyperLink>
                        <asp:HyperLink ID="HyperLink8" runat="server" CssClass="accion" NavigateUrl="~/ConsultaSencilla6.aspx">Productos cuyo nombre contiene la palabra 'IA'</asp:HyperLink>
                        <asp:HyperLink ID="HyperLink9" runat="server" CssClass="accion" NavigateUrl="~/ConsultaSencilla7.aspx">Productos que empiezan con la letra A</asp:HyperLink>
                        <asp:HyperLink ID="HyperLink10" runat="server" CssClass="accion" NavigateUrl="~/ConsultaSencilla8.aspx">Los 3 productos más caros</asp:HyperLink>
                        <asp:HyperLink ID="HyperLink11" runat="server" CssClass="accion" NavigateUrl="~/ConsultaSencilla9.aspx">Producto más barato</asp:HyperLink>
                    </div>
                </section>

                <section class="tarjeta">
                    <h2 class="tarjeta-titulo"><span class="numero">2</span> Cálculos y agrupaciones</h2>
                    <div class="acciones">
                        <asp:HyperLink ID="HyperLink12" runat="server" CssClass="accion" NavigateUrl="~/ConsultaSencilla10.aspx">Precio promedio de los productos</asp:HyperLink>
                        <asp:HyperLink ID="HyperLink13" runat="server" CssClass="accion" NavigateUrl="~/ConsultaSencilla11.aspx">Cuántos productos hay por categoría</asp:HyperLink>
                        <asp:HyperLink ID="HyperLink14" runat="server" CssClass="accion" NavigateUrl="~/ConsultaSencilla12.aspx">Clientes distintos que han comprado</asp:HyperLink>
                        <asp:HyperLink ID="HyperLink15" runat="server" CssClass="accion" NavigateUrl="~/ConsultaSencilla13.aspx">Producto más caro (con subconsulta)</asp:HyperLink>
                        <asp:HyperLink ID="HyperLink21" runat="server" CssClass="accion" NavigateUrl="~/ConsultaSencilla19.aspx">Ventas pagadas con transferencia o PayPal</asp:HyperLink>
                        <asp:HyperLink ID="HyperLink23" runat="server" CssClass="accion" NavigateUrl="~/ConsultaSencilla21.aspx">Cuántas ventas hizo cada vendedor</asp:HyperLink>
                        <asp:HyperLink ID="HyperLink25" runat="server" CssClass="accion" NavigateUrl="~/ConsultaSencilla23.aspx">Total de licencias vendidas</asp:HyperLink>
                    </div>
                </section>

                <section class="tarjeta">
                    <h2 class="tarjeta-titulo"><span class="numero">3</span> Clientes</h2>
                    <div class="acciones">
                        <asp:HyperLink ID="HyperLink14b" runat="server" CssClass="accion" NavigateUrl="~/ConsultaSencilla14.aspx">Clientes cuya segunda letra del nombre es 'a' (comodín _)</asp:HyperLink>
                        <asp:HyperLink ID="HyperLink17" runat="server" CssClass="accion" NavigateUrl="~/ConsultaSencilla15.aspx">Clientes con correo .mx</asp:HyperLink>
                        <asp:HyperLink ID="HyperLink18" runat="server" CssClass="accion" NavigateUrl="~/ConsultaSencilla16.aspx">Clientes de CDMX (lada 55) o Guadalajara (lada 33) con correo .com</asp:HyperLink>
                        <asp:HyperLink ID="HyperLink19" runat="server" CssClass="accion" NavigateUrl="~/ConsultaSencilla17.aspx">Clientes que no viven en una ciudad con sucursal</asp:HyperLink>
                        <asp:HyperLink ID="HyperLink24" runat="server" CssClass="accion" NavigateUrl="~/Consultasencilla22.aspx">Clientes que han comprado más de una vez</asp:HyperLink>
                    </div>
                </section>

                <section class="tarjeta">
                    <h2 class="tarjeta-titulo"><span class="numero">4</span> Ventas</h2>
                    <div class="acciones">
                        <asp:HyperLink ID="HyperLink20" runat="server" CssClass="accion" NavigateUrl="~/ConsultaSencilla18.aspx">Ventas realizadas en el primer trimestre de 2026</asp:HyperLink>
                        <asp:HyperLink ID="HyperLink22" runat="server" CssClass="accion" NavigateUrl="~/ConsultaSencilla20.aspx">Ventas fuera del primer semestre (NOT BETWEEN)</asp:HyperLink>
                        <asp:HyperLink ID="HyperLink28" runat="server" CssClass="accion" NavigateUrl="~/ConsultaSencilla24.aspx">Renglones con más de 1 licencia que no son de Almacenamiento Cloud</asp:HyperLink>
                        <asp:HyperLink ID="HyperLink27" runat="server" CssClass="accion" NavigateUrl="~/ConsultaSencilla25.aspx">Productos que se han vendido más de 2 veces</asp:HyperLink>
                    </div>
                </section>

            </div>

            <div class="pie">
                <asp:HyperLink ID="HyperLink3" runat="server" CssClass="regresar" NavigateUrl="~/PaginaPrincipal.aspx">← Regresar</asp:HyperLink>
            </div>
        </main>

    </form>
</body>
</html>