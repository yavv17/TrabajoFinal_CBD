<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="ConsultaMultitabla19.aspx.cs" Inherits="PROYECTO_WEB_CBD.ConsultaMultitabla19" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
<meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <title></title>
<link href="estilos.css" rel="stylesheet" /> </head>
</head>
<body>
    Consulta Multitabla 19<br />
    <br />
    Ingresos por sucursal <br />
    <br />
    <pre class="sql-box">SELECT s.nom_sucursal, SUM(d.cantidad * p.precio_unitario) AS ingresos FROM DetalleVenta d INNER JOIN Producto p ON d.id_producto = p.id_producto INNER JOIN Venta v ON d.id_venta = v.id_venta INNER JOIN Vendedor ve ON v.id_vendedor = ve.id_vendedor INNER JOIN Sucursal s ON ve.id_sucursal = s.id_sucursal GROUP BY s.nom_sucursal;</pre>
    <form id="form2" runat="server">
        <asp:GridView ID="GridView1" runat="server" BackColor="White" BorderColor="#999999" BorderStyle="Solid" BorderWidth="1px" CellPadding="3" ForeColor="Black" GridLines="Vertical" AutoGenerateColumns="False" DataSourceID="OriginaldatosGridViewMultitabla19">
            <AlternatingRowStyle BackColor="#CCCCCC" />
            <Columns>
                <asp:BoundField DataField="nom_sucursal" HeaderText="nom_sucursal" SortExpression="nom_sucursal" />
                <asp:BoundField DataField="ingresos" HeaderText="ingresos" ReadOnly="True" SortExpression="ingresos" />
            </Columns>
            <FooterStyle BackColor="#CCCCCC" />
            <HeaderStyle BackColor="Black" Font-Bold="True" ForeColor="White" />
            <PagerStyle BackColor="#999999" ForeColor="Black" HorizontalAlign="Center" />
            <SelectedRowStyle BackColor="#000099" Font-Bold="True" ForeColor="White" />
            <SortedAscendingCellStyle BackColor="#F1F1F1" />
            <SortedAscendingHeaderStyle BackColor="#808080" />
            <SortedDescendingCellStyle BackColor="#CAC9C9" />
            <SortedDescendingHeaderStyle BackColor="#383838" />
        </asp:GridView>
        <asp:SqlDataSource ID="OriginaldatosGridViewMultitabla19" runat="server" ConnectionString="<%$ ConnectionStrings:ConexionTechIADB %>" SelectCommand="SELECT s.nom_sucursal, SUM(d.cantidad * p.precio_unitario) AS ingresos
FROM DetalleVenta d
INNER JOIN Producto p ON d.id_producto = p.id_producto
INNER JOIN Venta v ON d.id_venta = v.id_venta
INNER JOIN Vendedor ve ON v.id_vendedor = ve.id_vendedor
INNER JOIN Sucursal s ON ve.id_sucursal = s.id_sucursal
GROUP BY s.nom_sucursal;
"></asp:SqlDataSource>
        <div>
            <br />
            <br />
            <asp:HyperLink ID="HyperLink1" runat="server" NavigateUrl="~/PaginaPrincipal.aspx">Regresar inicio </asp:HyperLink>
            <br />
            <asp:HyperLink ID="HyperLink2" runat="server" NavigateUrl="~/PaginaConsultasMultitabla.aspx">Regresar consultas multitabla</asp:HyperLink>
        </div>
    </form>
    
</body>
</html>
