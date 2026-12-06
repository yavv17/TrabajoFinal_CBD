<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="ConsultaSencilla21.aspx.cs" Inherits="PROYECTO_WEB_CBD.ConsultaSencilla21" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
<meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <title></title>
<link href="estilos.css" rel="stylesheet" /> 
</head>
<body>
    Consulta Sencilla 21<br />
            <br />
            Cuantas ventas hizo cada vendedor <br />
            <br />
            <pre class="sql-box">SELECT id_vendedor, COUNT(*) AS ventas_realizadas FROM Venta GROUP BY id_vendedor ORDER BY ventas_realizadas DESC;</pre>
    <form id="form2" runat="server">
            <asp:GridView ID="GridView1" runat="server" BackColor="White" BorderColor="#999999" BorderStyle="Solid" BorderWidth="1px" CellPadding="3" ForeColor="Black" GridLines="Vertical" AutoGenerateColumns="False" DataSourceID="OrigenDatosGridViewSencilla21">
                <AlternatingRowStyle BackColor="#CCCCCC" />
                <Columns>
                    <asp:BoundField DataField="id_vendedor" HeaderText="id_vendedor" SortExpression="id_vendedor" />
                    <asp:BoundField DataField="ventas_realizadas" HeaderText="ventas_realizadas" ReadOnly="True" SortExpression="ventas_realizadas" />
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
            <asp:SqlDataSource ID="OrigenDatosGridViewSencilla21" runat="server" ConnectionString="<%$ ConnectionStrings:ConexionTechIADB %>" SelectCommand="SELECT id_vendedor, COUNT(*) AS ventas_realizadas
FROM Venta
GROUP BY id_vendedor
ORDER BY ventas_realizadas DESC;
"></asp:SqlDataSource>
            <br />
            <br />
            <asp:HyperLink ID="HyperLink1" runat="server" NavigateUrl="~/PaginaPrincipal.aspx">Regresar inicio</asp:HyperLink>
            <br />
            <asp:HyperLink ID="HyperLink2" runat="server" NavigateUrl="~/PaginaConsultasSencillas.aspx">Regresar consultas sencillas</asp:HyperLink>
    </form>
   
</body>
</html>
