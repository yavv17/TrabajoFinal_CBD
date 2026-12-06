<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="ConsultaMultitabla8.aspx.cs" Inherits="PROYECTO_WEB_CBD.ConsultaMultitabla8" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
<meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <title></title>
<link href="estilos.css" rel="stylesheet" /> </head>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            Consulta Multitabla 8<br />
            <br />
            Clientes que trabajan en la misma empresa (self join)<br />
            <br />
            <pre class="sql-box">SELECT c1.nom_cliente AS cliente_1, c2.nom_cliente AS cliente_2, e.nom_empresa FROM Cliente c1 INNER JOIN Cliente c2 ON c1.id_empresa = c2.id_empresa AND c1.id_cliente &lt; c2.id_cliente INNER JOIN Empresa e ON c1.id_empresa = e.id_empresa;</pre>
            <asp:GridView ID="GridView1" runat="server" BackColor="White" BorderColor="#999999" BorderStyle="Solid" BorderWidth="1px" CellPadding="3" ForeColor="Black" GridLines="Vertical" AutoGenerateColumns="False" DataSourceID="OriginalDatosGridViewMultitabla8">
                <AlternatingRowStyle BackColor="#CCCCCC" />
                <Columns>
                    <asp:BoundField DataField="cliente_1" HeaderText="cliente_1" SortExpression="cliente_1" />
                    <asp:BoundField DataField="cliente_2" HeaderText="cliente_2" SortExpression="cliente_2" />
                    <asp:BoundField DataField="nom_empresa" HeaderText="nom_empresa" SortExpression="nom_empresa" />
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
            <asp:SqlDataSource ID="OriginalDatosGridViewMultitabla8" runat="server" ConnectionString="<%$ ConnectionStrings:ConexionTechIADB %>" SelectCommand="SELECT c1.nom_cliente AS cliente_1, c2.nom_cliente AS cliente_2, e.nom_empresa
FROM Cliente c1
INNER JOIN Cliente c2 ON c1.id_empresa = c2.id_empresa
                     AND c1.id_cliente &lt; c2.id_cliente
INNER JOIN Empresa e ON c1.id_empresa = e.id_empresa;
"></asp:SqlDataSource>
            <br />
            <br />
            <asp:HyperLink ID="HyperLink1" runat="server" NavigateUrl="~/PaginaPrincipal.aspx">Regresar inicio</asp:HyperLink>
            <br />
            <asp:HyperLink ID="HyperLink2" runat="server" NavigateUrl="~/PaginaConsultasMultitabla.aspx">Regresar consultas multitabla </asp:HyperLink>
        </div>
    </form>
</body>
</html>
