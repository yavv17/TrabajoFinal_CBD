<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="ConsultaMultitabla12.aspx.cs" Inherits="PROYECTO_WEB_CBD.ConsultaMultitabla12" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
<meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <title></title>
<link href="estilos.css" rel="stylesheet" /> </head>
</head>
<body>
    Consulta Multitabla 12<br />
    <br />
    Clientes que han comprado productos de ciberseguridad (subconsulta)<br />
    <br />
    <pre class="sql-box">SELECT c.nom_cliente, e.nom_empresa FROM Cliente c INNER JOIN Empresa e ON c.id_empresa = e.id_empresa WHERE c.id_cliente IN (SELECT v.id_cliente FROM Venta v INNER JOIN DetalleVenta d ON v.id_venta = d.id_venta INNER JOIN Producto p ON d.id_producto = p.id_producto WHERE p.id_categoria = 7);</pre>
    <form id="form2" runat="server">
        <asp:GridView ID="GridView1" runat="server" BackColor="White" BorderColor="#999999" BorderStyle="Solid" BorderWidth="1px" CellPadding="3" ForeColor="Black" GridLines="Vertical" AutoGenerateColumns="False" DataSourceID="OriginalDatosgridViewMultitabla12">
            <AlternatingRowStyle BackColor="#CCCCCC" />
            <Columns>
                <asp:BoundField DataField="nom_cliente" HeaderText="nom_cliente" SortExpression="nom_cliente" />
                <asp:BoundField DataField="nom_empresa" HeaderText="nom_empresa" SortExpression="nom_empresa" />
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
        <asp:SqlDataSource ID="OriginalDatosgridViewMultitabla12" runat="server" ConnectionString="<%$ ConnectionStrings:ConexionTechIADB %>" SelectCommand="SELECT c.nom_cliente, e.nom_empresa
FROM Cliente c
INNER JOIN Empresa e ON c.id_empresa = e.id_empresa
WHERE c.id_cliente IN (SELECT v.id_cliente
                       FROM Venta v
                       INNER JOIN DetalleVenta d ON v.id_venta = d.id_venta
                       INNER JOIN Producto p ON d.id_producto = p.id_producto
                       WHERE p.id_categoria = 7);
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
