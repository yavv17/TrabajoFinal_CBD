<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="PaginaConsultasMultitabla.aspx.cs" Inherits="PROYECTO_WEB_CBD.PaginaConsultasMultitabla" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Consultas Multitabla</title>
    <link href="estilos.css" rel="stylesheet" />
</head>
<body class="procedimientos">
    <form id="form1" runat="server">

        <header class="encabezado">
            <h1>Consultas multitabla</h1>
            <p>25 consultas que combinan dos o más tablas: relaciones, subconsultas, uniones y cruces.</p>
        </header>

        <main class="contenedor">
            <div class="grid">

                <section class="tarjeta">
                    <h2 class="tarjeta-titulo"><span class="numero">1</span> Productos y proveedores</h2>
                    <div class="acciones">
                        <asp:HyperLink ID="HyperLink4" runat="server" CssClass="accion" NavigateUrl="~/ConsultaMultitabla1.aspx">Productos con el nombre de su categoría</asp:HyperLink>
                        <asp:HyperLink ID="HyperLink5" runat="server" CssClass="accion" NavigateUrl="~/ConsultaMultitabla2.aspx">Productos con su proveedor y país</asp:HyperLink>
                        <asp:HyperLink ID="HyperLink19" runat="server" CssClass="accion" NavigateUrl="~/ConsultaMultitabla3.aspx">Productos de la categoría Ciberseguridad</asp:HyperLink>
                        <asp:HyperLink ID="HyperLink3" runat="server" CssClass="accion" NavigateUrl="~/ConsultaMultitabla4.aspx">Productos de proveedores mexicanos</asp:HyperLink>
                    </div>
                </section>

                <section class="tarjeta">
                    <h2 class="tarjeta-titulo"><span class="numero">2</span> Clientes y ubicación</h2>
                    <div class="acciones">
                        <asp:HyperLink ID="HyperLink20" runat="server" CssClass="accion" NavigateUrl="~/ConsultaMultitabla5.aspx">Clientes con su empresa y giro</asp:HyperLink>
                        <asp:HyperLink ID="HyperLink21" runat="server" CssClass="accion" NavigateUrl="~/ConsultaMultitabla6.aspx">Clientes con su ciudad y estado</asp:HyperLink>
                        <asp:HyperLink ID="HyperLink22" runat="server" CssClass="accion" NavigateUrl="~/ConsultaMultitabla7.aspx">Clientes del estado de Jalisco</asp:HyperLink>
                        <asp:HyperLink ID="HyperLink23" runat="server" CssClass="accion" NavigateUrl="~/ConsultaMultitabla8.aspx">Clientes que trabajan en la misma empresa (self join)</asp:HyperLink>
                    </div>
                </section>

                <section class="tarjeta">
                    <h2 class="tarjeta-titulo"><span class="numero">3</span> Vendedores y sucursales</h2>
                    <div class="acciones">
                        <asp:HyperLink ID="HyperLink24" runat="server" CssClass="accion" NavigateUrl="~/ConsultaMultitabla9.aspx">Vendedores con su departamento y sucursal</asp:HyperLink>
                        <asp:HyperLink ID="HyperLink25" runat="server" CssClass="accion" NavigateUrl="~/ConsultaMultitabla10.aspx">Sucursales con su ciudad y estado (join con WHERE)</asp:HyperLink>
                        <asp:HyperLink ID="HyperLink18" runat="server" CssClass="accion" NavigateUrl="~/ConsultaMultitabla11.aspx">Ventas con nombre de cliente y vendedor</asp:HyperLink>
                        <asp:HyperLink ID="HyperLink30" runat="server" CssClass="accion" NavigateUrl="~/ConsultaMultitabla16.aspx">Vendedores que han vendido más de $50,000</asp:HyperLink>
                    </div>
                </section>

                <section class="tarjeta">
                    <h2 class="tarjeta-titulo"><span class="numero">4</span> Ventas y totales</h2>
                    <div class="acciones">
                        <asp:HyperLink ID="HyperLink27" runat="server" CssClass="accion" NavigateUrl="~/ConsultaMultitabla13.aspx">Detalle de la venta 1001</asp:HyperLink>
                        <asp:HyperLink ID="HyperLink28" runat="server" CssClass="accion" NavigateUrl="~/ConsultaMultitabla14.aspx">Total de cada venta</asp:HyperLink>
                        <asp:HyperLink ID="HyperLink29" runat="server" CssClass="accion" NavigateUrl="~/ConsultaMultitabla15.aspx">Los 3 mejores clientes del primer semestre</asp:HyperLink>
                        <asp:HyperLink ID="HyperLink32" runat="server" CssClass="accion" NavigateUrl="~/ConsultaMultitabla18.aspx">Ingresos por categoría</asp:HyperLink>
                        <asp:HyperLink ID="HyperLink33" runat="server" CssClass="accion" NavigateUrl="~/ConsultaMultitabla19.aspx">Ingresos por sucursal</asp:HyperLink>
                        <asp:HyperLink ID="HyperLink34" runat="server" CssClass="accion" NavigateUrl="~/ConsultaMultitabla20.aspx">Precio mínimo, máximo y promedio por proveedor</asp:HyperLink>
                    </div>
                </section>

                <section class="tarjeta">
                    <h2 class="tarjeta-titulo"><span class="numero">5</span> Subconsultas y uniones</h2>
                    <div class="acciones">
                        <asp:HyperLink ID="HyperLink26" runat="server" CssClass="accion" NavigateUrl="~/ConsultaMultitabla12.aspx">Clientes que han comprado productos de Ciberseguridad (subconsulta)</asp:HyperLink>
                        <asp:HyperLink ID="HyperLink38" runat="server" CssClass="accion" NavigateUrl="~/ConsultaMultitabla24.aspx">Productos que compró el cliente Carlos Pérez Gómez</asp:HyperLink>
                        <asp:HyperLink ID="HyperLink39" runat="server" CssClass="accion" NavigateUrl="~/ConsultaMultitabla25.aspx">Productos que nunca se han vendido</asp:HyperLink>
                        <asp:HyperLink ID="HyperLink31" runat="server" CssClass="accion" NavigateUrl="~/ConsultaMultitabla17.aspx">Licencias vendidas de cada producto, incluyendo los no vendidos (RIGHT JOIN)</asp:HyperLink>
                        <asp:HyperLink ID="HyperLink35" runat="server" CssClass="accion" NavigateUrl="~/ConsultaMultitabla21.aspx">Ciudades y sucursales (FULL OUTER JOIN)</asp:HyperLink>
                        <asp:HyperLink ID="HyperLink36" runat="server" CssClass="accion" NavigateUrl="~/ConsultaMultitabla22.aspx">Combinaciones de plan con pago con tarjeta (CROSS JOIN)</asp:HyperLink>
                        <asp:HyperLink ID="HyperLink37" runat="server" CssClass="accion" NavigateUrl="~/ConsultaMultitabla23.aspx">Directorio de clientes y vendedores (UNION)</asp:HyperLink>
                    </div>
                </section>

            </div>

            <div class="pie">
                <asp:HyperLink ID="HyperLink2" runat="server" CssClass="regresar" NavigateUrl="~/PaginaPrincipal.aspx">← Regresar</asp:HyperLink>
            </div>
        </main>

    </form>
</body>
</html>