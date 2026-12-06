<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="ConsultaMultitabla21.aspx.cs" Inherits="PROYECTO_WEB_CBD.ConsultaMultitabla21" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
<meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <title></title>
<link href="estilos.css" rel="stylesheet" /> </head>
</head>
<body>
    Consulta Multitabla 21<br />
    <br />
    Ciudades y sucursales (FULL OUTER JOIN)<br />
    <br />
    <pre class="sql-box">SELECT ci.nom_ciudad, s.nom_sucursal FROM Ciudad ci FULL OUTER JOIN Sucursal s ON ci.id_ciudad = s.id_ciudad;</pre>
    <form id="form2" runat="server">
        <asp:GridView ID="GridView1" runat="server" BackColor="White" BorderColor="#999999" BorderStyle="Solid" BorderWidth="1px" CellPadding="3" ForeColor="Black" GridLines="Vertical" AutoGenerateColumns="False" DataSourceID="OrigenDatosGridViewMultitabla21">
            <AlternatingRowStyle BackColor="#CCCCCC" />
            <Columns>
                <asp:BoundField DataField="nom_ciudad" HeaderText="nom_ciudad" SortExpression="nom_ciudad" />
                <asp:BoundField DataField="nom_sucursal" HeaderText="nom_sucursal" SortExpression="nom_sucursal" />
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
        <asp:SqlDataSource ID="OrigenDatosGridViewMultitabla21" runat="server" ConnectionString="<%$ ConnectionStrings:ConexionTechIADB %>" SelectCommand="SELECT ci.nom_ciudad, s.nom_sucursal
FROM Ciudad ci
FULL OUTER JOIN Sucursal s ON ci.id_ciudad = s.id_ciudad;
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
