<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="ConsultaMultitabla13.aspx.cs" Inherits="PROYECTO_WEB_CBD.ConsultaMultitabla13" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
<meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <title></title>
<link href="estilos.css" rel="stylesheet" /> </head>
</head>
<body>
    Consulta Multitabla 13<br />
    <br />
    Detalle de la venta 1001<br />
    <br />
    <pre class="sql-box">SELECT d.id_venta, p.nom_producto, d.cantidad, p.precio_unitario, d.cantidad * p.precio_unitario AS importe FROM DetalleVenta d INNER JOIN Producto p ON d.id_producto = p.id_producto WHERE d.id_venta = 1001;</pre>
    <form id="form2" runat="server">
        <asp:GridView ID="GridView1" runat="server" BackColor="White" BorderColor="#999999" BorderStyle="Solid" BorderWidth="1px" CellPadding="3" ForeColor="Black" GridLines="Vertical" AutoGenerateColumns="False" DataSourceID="OrigenDatosGridViewMultitabla13">
            <AlternatingRowStyle BackColor="#CCCCCC" />
            <Columns>
                <asp:BoundField DataField="id_venta" HeaderText="id_venta" SortExpression="id_venta" />
                <asp:BoundField DataField="nom_producto" HeaderText="nom_producto" SortExpression="nom_producto" />
                <asp:BoundField DataField="cantidad" HeaderText="cantidad" SortExpression="cantidad" />
                <asp:BoundField DataField="precio_unitario" HeaderText="precio_unitario" SortExpression="precio_unitario" />
                <asp:BoundField DataField="importe" HeaderText="importe" ReadOnly="True" SortExpression="importe" />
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
        <asp:SqlDataSource ID="OrigenDatosGridViewMultitabla13" runat="server" ConnectionString="<%$ ConnectionStrings:ConexionTechIADB %>" OnSelecting="OrigenDatosGridViewMultitabla13_Selecting" SelectCommand="SELECT d.id_venta, p.nom_producto, d.cantidad, p.precio_unitario,
       d.cantidad * p.precio_unitario AS importe
FROM DetalleVenta d
INNER JOIN Producto p ON d.id_producto = p.id_producto
WHERE d.id_venta = 1001;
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
