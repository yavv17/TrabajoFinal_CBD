
<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
<meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <title></title>
<link href="estilos.css" rel="stylesheet" /> </head>
<body>
    <form id="form1" runat="server">
        <div>
            Consultas Sencillas<br />
            <br />
            1.-
            <asp:HyperLink ID="HyperLink1" runat="server" NavigateUrl="~/ConsultaSencilla1.aspx">Catalogo completo de productos</asp:HyperLink>
            <br />
            <br />
            2.-
            <asp:HyperLink ID="HyperLink4" runat="server" NavigateUrl="~/ConsultaSencilla2.aspx">Nombre, precio y precio con IVA de los productos</asp:HyperLink>
            <br />
            <br />
            3.-
            <asp:HyperLink ID="HyperLink5" runat="server" NavigateUrl="~/ConsultaSencilla3.aspx">Productos ordenados por precio de mayor a menor</asp:HyperLink>
            <br />
            <br />
            4.-<asp:HyperLink ID="HyperLink6" runat="server" NavigateUrl="~/ConsultaSencilla4.aspx"> Productos que cuestan más de $5,000</asp:HyperLink>
            <br />
            <br />
            5.-<asp:HyperLink ID="HyperLink7" runat="server" NavigateUrl="~/ConsultaSencilla5.aspx">Productos con precio entre $2,000 y $5,000</asp:HyperLink>
            <br />
            <br />
            6.-<asp:HyperLink ID="HyperLink8" runat="server" NavigateUrl="~/ConsultaSencilla6.aspx">Productos cuyo nombre contiene la palabra &#39;IA&#39;</asp:HyperLink>
            <br />
            <br />
            7.-<asp:HyperLink ID="HyperLink9" runat="server" NavigateUrl="~/ConsultaSencilla7.aspx">Productos que empiezan con la letra A</asp:HyperLink>
            <br />
            <br />
            8.-<asp:HyperLink ID="HyperLink10" runat="server" NavigateUrl="~/ConsultaSencilla8.aspx">Los 3 productos más caros</asp:HyperLink>
            <br />
            <br />
            9.-<asp:HyperLink ID="HyperLink11" runat="server" NavigateUrl="~/ConsultaSencilla9.aspx">Producto más barato</asp:HyperLink>
            <br />
            <br />
            10.-<asp:HyperLink ID="HyperLink12" runat="server" NavigateUrl="~/ConsultaSencilla10.aspx">Precio promedio de los productos</asp:HyperLink>
            <br />
            <br />
            11.-<asp:HyperLink ID="HyperLink13" runat="server" NavigateUrl="~/ConsultaSencilla11.aspx">Cuántos productos hay por categoría</asp:HyperLink>
            <br />
            <br />
            12.-<asp:HyperLink ID="HyperLink14" runat="server" NavigateUrl="~/ConsultaSencilla12.aspx">Clientes distintos que han comprado</asp:HyperLink>
            <br />
            <br />
            13.-<asp:HyperLink ID="HyperLink15" runat="server" NavigateUrl="~/ConsultaSencilla13.aspx">Producto más caro (con subconsulta)</asp:HyperLink>
            <br />
            <br />
            14.-<asp:HyperLink ID="HyperLink16" runat="server" NavigateUrl="~/ConsultaSencilla14.aspx">Clientes cuya segunda letra del nombre es &#39;a&#39; (comodín _)</asp:HyperLink>
            <br />
            <br />
            15.-<asp:HyperLink ID="HyperLink17" runat="server" NavigateUrl="~/ConsultaSencilla15.aspx">Clientes con correo .mx</asp:HyperLink>
            <br />
            <br />
            16.-<asp:HyperLink ID="HyperLink18" runat="server" NavigateUrl="~/ConsultaSencilla16.aspx">Clientes de CDMX (lada 55) o Guadalajara (lada 33) con correo .com</asp:HyperLink>
            <br />
            <br />
            17.-<asp:HyperLink ID="HyperLink19" runat="server" NavigateUrl="~/ConsultaSencilla17.aspx">Clientes que no viven en una ciudad con sucursal</asp:HyperLink>
            <br />
            <br />
            18.-<asp:HyperLink ID="HyperLink20" runat="server" NavigateUrl="~/ConsultaSencilla18.aspx">Ventas realizadas en el primer trimestre de 2026</asp:HyperLink>
            <br />
            <br />
            19.-<asp:HyperLink ID="HyperLink21" runat="server" NavigateUrl="~/ConsultaSencilla19.aspx">Ventas pagadas con transferencia o PayPal</asp:HyperLink>
            <br />
            <br />
            20.-<asp:HyperLink ID="HyperLink22" runat="server" NavigateUrl="~/ConsultaSencilla20.aspx">Ventas fuera del primer semestre (NOT BETWEEN)</asp:HyperLink>
            <br />
            <br />
            21.-<asp:HyperLink ID="HyperLink23" runat="server" NavigateUrl="~/ConsultaSencilla21.aspx">Cuántas ventas hizo cada vendedor</asp:HyperLink>
            <br />
            <br />
            22.-<asp:HyperLink ID="HyperLink24" runat="server" NavigateUrl="~/Consultasencilla22.aspx">Clientes que han comprado más de una vez</asp:HyperLink>
            <br />
            <br />
            23.-<asp:HyperLink ID="HyperLink25" runat="server" NavigateUrl="~/ConsultaSencilla23.aspx">Total de licencias vendidas</asp:HyperLink>
            <br />
            <br />
            24.-<asp:HyperLink ID="HyperLink28" runat="server" NavigateUrl="~/ConsultaSencilla24.aspx">Renglones con más de 1 licencia que no son de Almacenamiento Cloud</asp:HyperLink>
            <br />
            <br />
            25.-<asp:HyperLink ID="HyperLink27" runat="server" NavigateUrl="~/ConsultaSencilla25.aspx">Productos que se han vendido más de 2 veces</asp:HyperLink>
            <br />
            <br />
            <asp:HyperLink ID="HyperLink3" runat="server" NavigateUrl="~/PaginaPrincipal.aspx">Regresar</asp:HyperLink>
        </div>
    </form>
</body>
</html>
