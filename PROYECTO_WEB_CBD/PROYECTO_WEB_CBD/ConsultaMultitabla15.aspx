<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="ConsultaMultitabla15.aspx.cs" Inherits="PROYECTO_WEB_CBD.ConsultaMultitabla15" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
<meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <title></title>
<link href="estilos.css" rel="stylesheet" /> </head>
</head>
<body>
    Consulta Multitabla 15<br />
    <br />
    Los mejores 3 clientes del primer semestre <br />
    <br />
    <pre class="sql-box">SELECT TOP 3 c.nom_cliente, SUM(d.cantidad * p.precio_unitario) AS total_comprado FROM DetalleVenta d INNER JOIN Producto p ON d.id_producto = p.id_producto INNER JOIN Venta v ON d.id_venta = v.id_venta INNER JOIN Cliente c ON v.id_cliente = c.id_cliente WHERE v.fecha_venta BETWEEN &#39;2026-01-01&#39; AND &#39;2026-06-30&#39; GROUP BY c.nom_cliente ORDER BY total_comprado DESC;</pre>
    <form id="form2" runat="server">
        <asp:GridView ID="GridView1" runat="server" BackColor="White" BorderColor="#999999" BorderStyle="Solid" BorderWidth="1px" CellPadding="3" ForeColor="Black" GridLines="Vertical" AutoGenerateColumns="False" DataSourceID="OriginalDatosGridViewMultitabla15">
            <AlternatingRowStyle BackColor="#CCCCCC" />
            <Columns>
                <asp:BoundField DataField="nom_cliente" HeaderText="nom_cliente" SortExpression="nom_cliente" />
                <asp:BoundField DataField="total_comprado" HeaderText="total_comprado" ReadOnly="True" SortExpression="total_comprado" />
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
        <asp:SqlDataSource ID="OriginalDatosGridViewMultitabla15" runat="server" ConnectionString="<%$ ConnectionStrings:ConexionTechIADB %>" SelectCommand="SELECT TOP 3 c.nom_cliente, SUM(d.cantidad * p.precio_unitario) AS total_comprado
FROM DetalleVenta d
INNER JOIN Producto p ON d.id_producto = p.id_producto
INNER JOIN Venta v ON d.id_venta = v.id_venta
INNER JOIN Cliente c ON v.id_cliente = c.id_cliente
WHERE v.fecha_venta BETWEEN '2026-01-01' AND '2026-06-30'
GROUP BY c.nom_cliente
ORDER BY total_comprado DESC;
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
