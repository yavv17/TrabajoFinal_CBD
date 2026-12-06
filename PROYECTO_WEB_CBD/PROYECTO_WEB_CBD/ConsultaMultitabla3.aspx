<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="ConsultaMultitabla3.aspx.cs" Inherits="PROYECTO_WEB_CBD.ConsultaMultitabla3" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
<meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <title></title>
<link href="estilos.css" rel="stylesheet" /> </head>
</head>
<body>
    Consulta Multitabla 3<br />
    <br />
    Productos de la categoria Ciberseguridad <br />
    <br />
    <pre class="sql-box">SELECT p.nom_producto, p.precio_unitario</pre>
    FROM Producto p <br />
    INNER JOIN categoria c ON p.id_categoria = c.id_categoria
    <br />
    Categoria <br />
    <form id="form1" runat="server">
        <asp:GridView ID="GridView1" runat="server" BackColor="White" BorderColor="#999999" BorderStyle="Solid" BorderWidth="1px" CellPadding="3" ForeColor="Black" GridLines="Vertical" AutoGenerateColumns="False" DataSourceID="OrigenDatosGridViewMultitabla">
            <AlternatingRowStyle BackColor="#CCCCCC" />
            <Columns>
                <asp:BoundField DataField="nom_producto" HeaderText="nom_producto" SortExpression="nom_producto" />
                <asp:BoundField DataField="precio_unitario" HeaderText="precio_unitario" SortExpression="precio_unitario" />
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
        <asp:SqlDataSource ID="OrigenDatosGridViewMultitabla" runat="server" ConnectionString="<%$ ConnectionStrings:ConexionTechIADB %>" SelectCommand="SELECT p.nom_producto, p.precio_unitario
FROM Producto p
INNER JOIN Categoria c ON p.id_categoria = c.id_categoria
WHERE c.nom_categoria = 'Ciberseguridad';
"></asp:SqlDataSource>
        <br />
        <br />
        <asp:HyperLink ID="HyperLink1" runat="server" NavigateUrl="~/PaginaPrincipal.aspx">Regresar inicio</asp:HyperLink>
        <div>
            <asp:HyperLink ID="HyperLink2" runat="server" NavigateUrl="~/PaginaConsultasMultitabla.aspx">Regresar consultas multitabla</asp:HyperLink>
        </div>
    </form>
</body>
</html>
