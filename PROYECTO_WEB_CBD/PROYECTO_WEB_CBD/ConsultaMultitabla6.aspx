<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="ConsultaMultitabla6.aspx.cs" Inherits="PROYECTO_WEB_CBD.ConsultaMultitabla6" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
<meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <title></title>
<link href="estilos.css" rel="stylesheet" /> </head>
</head>
<body>
    Consulta Multitabla 6<br />
    <br />
    Clientes con sus ciudad y estado <br />
    <br />
    <pre class="sql-box">SELECT c.nom_cliente, ci.nom_ciudad , es,nom:_estado
    FROM Cliente c<br />
    INNER JOIN Ciudad ci ON c.id_Ciudad = ci.id_ciudad<br />
    INNER JOIN Estado es ON ci.id_estado = es.id_estado;</pre><br />
    <form id="form1" runat="server">
        <asp:GridView ID="GridView1" runat="server" BackColor="White" BorderColor="#999999" BorderStyle="Solid" BorderWidth="1px" CellPadding="3" ForeColor="Black" GridLines="Vertical" AutoGenerateColumns="False" DataSourceID="OriginalDatosGridViewMultitabla6">
            <AlternatingRowStyle BackColor="#CCCCCC" />
            <Columns>
                <asp:BoundField DataField="nom_cliente" HeaderText="nom_cliente" SortExpression="nom_cliente" />
                <asp:BoundField DataField="nom_ciudad" HeaderText="nom_ciudad" SortExpression="nom_ciudad" />
                <asp:BoundField DataField="nom_estado" HeaderText="nom_estado" SortExpression="nom_estado" />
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
        <asp:SqlDataSource ID="OriginalDatosGridViewMultitabla6" runat="server" ConnectionString="<%$ ConnectionStrings:ConexionTechIADB %>" SelectCommand="SELECT c.nom_cliente, ci.nom_ciudad, es.nom_estado
FROM Cliente c
INNER JOIN Ciudad ci ON c.id_ciudad = ci.id_ciudad
INNER JOIN Estado es ON ci.id_estado = es.id_estado;
"></asp:SqlDataSource>
        <div>
            <br />
            <br />
            <asp:HyperLink ID="HyperLink1" runat="server" NavigateUrl="~/PaginaPrincipal.aspx">Regresar inicio</asp:HyperLink>
            <br />
            <asp:HyperLink ID="HyperLink2" runat="server" NavigateUrl="~/PaginaConsultasMultitabla.aspx">Regresar consultas multitabla</asp:HyperLink>
        </div>
    </form>
</body>
</html>
