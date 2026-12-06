<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="ConsultaSencilla25.aspx.cs" Inherits="PROYECTO_WEB_CBD.ConsultaSencilla25" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
<meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <title></title>
<link href="estilos.css" rel="stylesheet" /> 
</head>
<body>
    Consulta Sencilla 25<br />
            <br />
            Productos que se han vendido mas de 2 veces<br />
            <br />
            <pre class="sql-box">SELECT id_producto, COUNT(*) AS veces_vendido FROM DetalleVenta GROUP BY id_producto HAVING COUNT(*) &gt; 2; ss</pre>
    <form id="form2" runat="server">
            <asp:GridView ID="GridView1" runat="server" BackColor="White" BorderColor="#999999" BorderStyle="Solid" BorderWidth="1px" CellPadding="3" ForeColor="Black" GridLines="Vertical" AutoGenerateColumns="False" DataSourceID="OrigenDatosGridViewSencilla">
                <AlternatingRowStyle BackColor="#CCCCCC" />
                <Columns>
                    <asp:BoundField DataField="id_producto" HeaderText="id_producto" SortExpression="id_producto" />
                    <asp:BoundField DataField="veces_vendido" HeaderText="veces_vendido" ReadOnly="True" SortExpression="veces_vendido" />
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
            <asp:SqlDataSource ID="OrigenDatosGridViewSencilla" runat="server" ConnectionString="<%$ ConnectionStrings:ConexionTechIADB %>" SelectCommand="SELECT id_producto, COUNT(*) AS veces_vendido
FROM DetalleVenta
GROUP BY id_producto
HAVING COUNT(*) &gt; 2;
"></asp:SqlDataSource>
            <br />
            <br />
            <asp:HyperLink ID="HyperLink1" runat="server" NavigateUrl="~/PaginaPrincipal.aspx">Regresar inicio</asp:HyperLink>
            <br />
            <asp:HyperLink ID="HyperLink2" runat="server" NavigateUrl="~/PaginaConsultasSencillas.aspx">Regresar consultas sencillas</asp:HyperLink>
    </form>
    
</body>
</html>
