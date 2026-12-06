<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="ConsultaMultitabla25.aspx.cs" Inherits="PROYECTO_WEB_CBD.ConsultaMultitabla25" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
<meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <title></title>
<link href="estilos.css" rel="stylesheet" /> </head>
</head>
<body>
    Consulta Multitabla 25<br />
    <br />
    Productos que nunca se han vendido<br />
    <br />
    <pre class="sql-box">SELECT p.nom_producto FROM Producto p LEFT JOIN DetalleVenta d ON p.id_producto = d.id_producto WHERE d.id_detalle IS NULL;</pre>
    <form id="form2" runat="server">
        <asp:GridView ID="GridView1" runat="server" BackColor="White" BorderColor="#999999" BorderStyle="Solid" BorderWidth="1px" CellPadding="3" ForeColor="Black" GridLines="Vertical" AutoGenerateColumns="False" DataSourceID="OrigenDatosGridViewMultitabla25">
            <AlternatingRowStyle BackColor="#CCCCCC" />
            <Columns>
                <asp:BoundField DataField="nom_producto" HeaderText="nom_producto" SortExpression="nom_producto" />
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
        <asp:SqlDataSource ID="OrigenDatosGridViewMultitabla25" runat="server" ConnectionString="<%$ ConnectionStrings:ConexionTechIADB %>" SelectCommand="SELECT p.nom_producto
FROM Producto p
LEFT JOIN DetalleVenta d ON p.id_producto = d.id_producto
WHERE d.id_detalle IS NULL;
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
