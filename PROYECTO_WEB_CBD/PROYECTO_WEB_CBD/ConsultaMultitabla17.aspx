<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="ConsultaMultitabla17.aspx.cs" Inherits="PROYECTO_WEB_CBD.ConsultaMultitabla17" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
<meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <title></title>
<link href="estilos.css" rel="stylesheet" /> </head>
</head>
<body>
    Consulta Multitabla 17<br />
    <br />
    Licencias vndidad de cada producto, incluyendo los no vendidos (RIGHT JOIN)<br />
    <br />
    <pre class="sql-box">SELECT p.nom_producto, SUM(d.cantidad) AS licencias FROM DetalleVenta d RIGHT JOIN Producto p ON d.id_producto = p.id_producto GROUP BY p.nom_producto ORDER BY licencias DESC;</pre>
    <form id="form2" runat="server">
        <asp:GridView ID="GridView1" runat="server" BackColor="White" BorderColor="#999999" BorderStyle="Solid" BorderWidth="1px" CellPadding="3" ForeColor="Black" GridLines="Vertical" AutoGenerateColumns="False" DataSourceID="OriginalDatosGridViewMultitabla17">
            <AlternatingRowStyle BackColor="#CCCCCC" />
            <Columns>
                <asp:BoundField DataField="nom_producto" HeaderText="nom_producto" SortExpression="nom_producto" />
                <asp:BoundField DataField="licencias" HeaderText="licencias" ReadOnly="True" SortExpression="licencias" />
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
        <asp:SqlDataSource ID="OriginalDatosGridViewMultitabla17" runat="server" ConnectionString="<%$ ConnectionStrings:ConexionTechIADB %>" SelectCommand="SELECT p.nom_producto, SUM(d.cantidad) AS licencias
FROM DetalleVenta d
RIGHT JOIN Producto p ON d.id_producto = p.id_producto
GROUP BY p.nom_producto
ORDER BY licencias DESC;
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
