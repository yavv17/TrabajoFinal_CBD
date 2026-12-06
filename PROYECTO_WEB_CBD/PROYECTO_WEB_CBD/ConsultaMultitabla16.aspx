<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="ConsultaMultitabla16.aspx.cs" Inherits="PROYECTO_WEB_CBD.ConsultaMultitabla16" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
<meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <title></title>
<link href="estilos.css" rel="stylesheet" /> </head>
</head>
<body>
    Consulta Multitabla 16<br />
    <br />
    Vendedores que han vendido mas de $50,000<br />
    <br />
    <pre class="sql-box">SELECT ve.nom_vendedor, SUM(d.cantidad * p.precio_unitario) AS total_vendido FROM DetalleVenta d INNER JOIN Producto p ON d.id_producto = p.id_producto INNER JOIN Venta v ON d.id_venta = v.id_venta INNER JOIN Vendedor ve ON v.id_vendedor = ve.id_vendedor GROUP BY ve.nom_vendedor HAVING SUM(d.cantidad * p.precio_unitario) &gt; 50000 ORDER BY total_vendido DESC;</pre>
    <form id="form2" runat="server">
        <asp:GridView ID="GridView1" runat="server" BackColor="White" BorderColor="#999999" BorderStyle="Solid" BorderWidth="1px" CellPadding="3" ForeColor="Black" GridLines="Vertical" AutoGenerateColumns="False" DataSourceID="OriginalDatosGridViewMultitabla16">
            <AlternatingRowStyle BackColor="#CCCCCC" />
            <Columns>
                <asp:BoundField DataField="nom_vendedor" HeaderText="nom_vendedor" SortExpression="nom_vendedor" />
                <asp:BoundField DataField="total_vendido" HeaderText="total_vendido" ReadOnly="True" SortExpression="total_vendido" />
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
        <asp:SqlDataSource ID="OriginalDatosGridViewMultitabla16" runat="server" ConnectionString="<%$ ConnectionStrings:ConexionTechIADB %>" SelectCommand="SELECT ve.nom_vendedor, SUM(d.cantidad * p.precio_unitario) AS total_vendido
FROM DetalleVenta d
INNER JOIN Producto p ON d.id_producto = p.id_producto
INNER JOIN Venta v ON d.id_venta = v.id_venta
INNER JOIN Vendedor ve ON v.id_vendedor = ve.id_vendedor
GROUP BY ve.nom_vendedor
HAVING SUM(d.cantidad * p.precio_unitario) &gt; 50000
ORDER BY total_vendido DESC;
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
