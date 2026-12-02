<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="PaginaConsultasMultitabla.aspx.cs" Inherits="PROYECTO_WEB_CBD.PaginaConsultasMultitabla" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
<meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <title></title>
<link href="estilos.css" rel="stylesheet" /> </head>
<body>
    <form id="form1" runat="server">
        <div>
            Consultas multitabla<br />
            <br />
            1.-<asp:HyperLink ID="HyperLink4" runat="server" NavigateUrl="~/ConsultaMultitabla1.aspx">Productos con el nombre de su categoría</asp:HyperLink>
            <br />
            <br />
            2.-<asp:HyperLink ID="HyperLink5" runat="server" NavigateUrl="~/ConsultaMultitabla2.aspx">Productos con su proveedor y país</asp:HyperLink>
            <br />
            <br />
            3.-<asp:HyperLink ID="HyperLink19" runat="server" NavigateUrl="~/ConsultaMultitabla3.aspx">Productos de la categoría Ciberseguridad</asp:HyperLink>
            <br />
            <br />
            4.-<asp:HyperLink ID="HyperLink3" runat="server" NavigateUrl="~/ConsultaMultitabla4.aspx">Productos de proveedores mexicanos</asp:HyperLink>
            &nbsp;<br />
            <br />
            5.-<asp:HyperLink ID="HyperLink20" runat="server" NavigateUrl="~/ConsultaMultitabla5.aspx">Clientes con su empresa y giro</asp:HyperLink>
            <br />
            <br />
            6.-<asp:HyperLink ID="HyperLink21" runat="server" NavigateUrl="~/ConsultaMultitabla6.aspx">Clientes con su ciudad y estado</asp:HyperLink>
            <br />
            <br />
            7.-<asp:HyperLink ID="HyperLink22" runat="server" NavigateUrl="~/ConsultaMultitabla7.aspx">Clientes del estado de Jalisco</asp:HyperLink>
            <br />
            <br />
            8.-<asp:HyperLink ID="HyperLink23" runat="server" NavigateUrl="~/ConsultaMultitabla8.aspx">Clientes que trabajan en la misma empresa (self join)</asp:HyperLink>
            <br />
            <br />
            9.-<asp:HyperLink ID="HyperLink24" runat="server" NavigateUrl="~/ConsultaMultitabla9.aspx">Vendedores con su departamento y sucursal</asp:HyperLink>
            <br />
            <br />
            10.-<asp:HyperLink ID="HyperLink25" runat="server" NavigateUrl="~/ConsultaMultitabla10.aspx">Sucursales con su ciudad y estado (join con WHERE)</asp:HyperLink>
            <br />
            <br />
            11.-<asp:HyperLink ID="HyperLink18" runat="server" NavigateUrl="~/ConsultaMultitabla11.aspx">Ventas con nombre de cliente y vendedor</asp:HyperLink>
            <br />
            <br />
            12.-<asp:HyperLink ID="HyperLink26" runat="server" NavigateUrl="~/ConsultaMultitabla12.aspx">Clientes que han comprado productos de Ciberseguridad (subconsulta)</asp:HyperLink>
            <br />
            <br />
            13.-<asp:HyperLink ID="HyperLink27" runat="server" NavigateUrl="~/ConsultaMultitabla13.aspx">Detalle de la venta 1001</asp:HyperLink>
            <br />
            <br />
            14.-<asp:HyperLink ID="HyperLink28" runat="server" NavigateUrl="~/ConsultaMultitabla14.aspx">Total de cada venta</asp:HyperLink>
            <br />
            <br />
            15.-<asp:HyperLink ID="HyperLink29" runat="server" NavigateUrl="~/ConsultaMultitabla15.aspx">Los 3 mejores clientes del primer semestre</asp:HyperLink>
            <br />
            <br />
            16.-<asp:HyperLink ID="HyperLink30" runat="server" NavigateUrl="~/ConsultaMultitabla16.aspx">Vendedores que han vendido más de $50,000</asp:HyperLink>
            <br />
            <br />
            17.-<asp:HyperLink ID="HyperLink31" runat="server" NavigateUrl="~/ConsultaMultitabla17.aspx"> Licencias vendidas de cada producto, incluyendo los no vendidos (RIGHT JOIN)</asp:HyperLink>
            <br />
            <br />
            18.-<asp:HyperLink ID="HyperLink32" runat="server" NavigateUrl="~/ConsultaMultitabla18.aspx">Ingresos por categoría</asp:HyperLink>
            <br />
            <br />
            19.-<asp:HyperLink ID="HyperLink33" runat="server" NavigateUrl="~/ConsultaMultitabla19.aspx">Ingresos por sucursal</asp:HyperLink>
            <br />
            <br />
            20.-<asp:HyperLink ID="HyperLink34" runat="server" NavigateUrl="~/ConsultaMultitabla20.aspx">Precio mínimo, máximo y promedio por proveedor</asp:HyperLink>
            <br />
            <br />
            21.-<asp:HyperLink ID="HyperLink35" runat="server" NavigateUrl="~/ConsultaMultitabla21.aspx">Ciudades y sucursales (FULL OUTER JOIN)</asp:HyperLink>
            <br />
            <br />
            22.-<asp:HyperLink ID="HyperLink36" runat="server" NavigateUrl="~/ConsultaMultitabla22.aspx">Combinaciones de plan con pago con tarjeta (CROSS JOIN)</asp:HyperLink>
            <br />
            <br />
            23.-<asp:HyperLink ID="HyperLink37" runat="server" NavigateUrl="~/ConsultaMultitabla23.aspx">Directorio de clientes y vendedores (UNION)</asp:HyperLink>
            <br />
            <br />
            24.-
            <asp:HyperLink ID="HyperLink38" runat="server" NavigateUrl="~/ConsultaMultitabla24.aspx">Productos que compró el cliente Carlos Pérez Gómez</asp:HyperLink>
            <br />
            <br />
            25.-<asp:HyperLink ID="HyperLink39" runat="server" NavigateUrl="~/ConsultaMultitabla25.aspx">Productos que nunca se han vendido</asp:HyperLink>
            <br />
            <br />
            <asp:HyperLink ID="HyperLink2" runat="server" NavigateUrl="~/PaginaPrincipal.aspx">Regresar</asp:HyperLink>
        </div>
    </form>
</body>
</html>
