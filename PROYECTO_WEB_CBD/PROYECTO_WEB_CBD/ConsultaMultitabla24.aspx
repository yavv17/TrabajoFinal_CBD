<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="ConsultaMultitabla24.aspx.cs" Inherits="PROYECTO_WEB_CBD.ConsultaMultitabla24" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
<meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <title></title>
<link href="estilos.css" rel="stylesheet" /> </head>
</head>
<body>
    Consulta Multitabla 24<br />
    <br />
    Productos que compro el cliente Carlos Pérez Gómez<br />
    <br />
    <pre class="sql-box">SELECT v.id_venta, v.fecha_venta, p.nom_producto, d.cantidad FROM Cliente c INNER JOIN Venta v ON c.id_cliente = v.id_cliente INNER JOIN DetalleVenta d ON v.id_venta = d.id_venta INNER JOIN Producto p ON d.id_producto = p.id_producto WHERE c.nom_cliente = &#39;Carlos Pérez Gómez&#39;;</pre>
    <form id="form2" runat="server">
        <asp:GridView ID="GridView1" runat="server" BackColor="White" BorderColor="#999999" BorderStyle="Solid" BorderWidth="1px" CellPadding="3" ForeColor="Black" GridLines="Vertical" AutoGenerateColumns="False" DataKeyNames="id_venta" DataSourceID="OrigenDatosGridViewMultitabla24">
            <AlternatingRowStyle BackColor="#CCCCCC" />
            <Columns>
                <asp:BoundField DataField="id_venta" HeaderText="id_venta" InsertVisible="False" ReadOnly="True" SortExpression="id_venta" />
                <asp:BoundField DataField="fecha_venta" HeaderText="fecha_venta" SortExpression="fecha_venta" />
                <asp:BoundField DataField="nom_producto" HeaderText="nom_producto" SortExpression="nom_producto" />
                <asp:BoundField DataField="cantidad" HeaderText="cantidad" SortExpression="cantidad" />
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
        <asp:SqlDataSource ID="OrigenDatosGridViewMultitabla24" runat="server" ConnectionString="<%$ ConnectionStrings:ConexionTechIADB %>" SelectCommand="SELECT v.id_venta, v.fecha_venta, p.nom_producto, d.cantidad
FROM Cliente c
INNER JOIN Venta v ON c.id_cliente = v.id_cliente
INNER JOIN DetalleVenta d ON v.id_venta = d.id_venta
INNER JOIN Producto p ON d.id_producto = p.id_producto
WHERE c.nom_cliente = 'Carlos Pérez Gómez';
"></asp:SqlDataSource>
        <div>
            <br />
            <br />
            <asp:HyperLink ID="HyperLink1" runat="server" NavigateUrl="~/PaginaPrincipal.aspx">Regresar inicio </asp:HyperLink>
            <br />
            <asp:HyperLink ID="HyperLink2" runat="server" NavigateUrl="~/PaginaConsultasMultitabla.aspx">Regresar consultas multitabla</asp:HyperLink>
        </div>
    </form>
   >
</body>
</html>
