<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="ConsultaSencilla13.aspx.cs" Inherits="PROYECTO_WEB_CBD.ConsultaSencilla13" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
<meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <title></title>
<link href="estilos.css" rel="stylesheet" /> </head>
<body>
    Consulta Sencilla 13<br />
            <br />
            Producto mas caro (con subconsulta).<br />
            <br />
            <pre class="sql-box">SELECT id_producto, precio_unitario<p>
        FROM Producto</p>
    WHERE precio_unitario = (SELECT MAX(precio_unitario) FROM Producto)</pre><br />
    <form id="form2" runat="server">
            <asp:GridView ID="GridView1" runat="server" BackColor="White" BorderColor="#999999" BorderStyle="Solid" BorderWidth="1px" CellPadding="3" ForeColor="Black" GridLines="Vertical" AutoGenerateColumns="False" DataKeyNames="id_producto" DataSourceID="OrigenDatosConsultaSencilla13">
                <AlternatingRowStyle BackColor="#CCCCCC" />
                <Columns>
                    <asp:BoundField DataField="id_producto" HeaderText="id_producto" InsertVisible="False" ReadOnly="True" SortExpression="id_producto" />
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
            <asp:SqlDataSource ID="OrigenDatosConsultaSencilla13" runat="server" ConnectionString="<%$ ConnectionStrings:ConexionTechIADB %>" SelectCommand="SELECT id_producto, precio_unitario
FROM Producto
WHERE precio_unitario = (SELECT MAX(precio_unitario) FROM Producto);"></asp:SqlDataSource>
            <br />
            <br />
            <asp:HyperLink ID="HyperLink1" runat="server" NavigateUrl="~/PaginaPrincipal.aspx">Regresar inicio</asp:HyperLink>
            <br />
            <asp:HyperLink ID="HyperLink2" runat="server" NavigateUrl="~/PaginaConsultasSencillas.aspx">Regresar consultas sencillas</asp:HyperLink>
    </form>
   
</body>
</html>
