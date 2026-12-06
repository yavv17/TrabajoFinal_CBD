<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="ConsultaMultitabla9.aspx.cs" Inherits="PROYECTO_WEB_CBD.ConsultaMultitabla9" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
<meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <title></title>
<link href="estilos.css" rel="stylesheet" /> </head>
</head>
<body>
    Consulta Multitabla 9<br />
    <br />
    Vendedores con su departamento y sucursal <br />
    <br />
    <pre class="sql-box">SELECT v.nom_vendedor, d.nom_departamento, s.nom_sucursal FROM Vendedor v INNER JOIN Departamento d ON v.id_departamento = d.id_departamento INNER JOIN Sucursal s ON v.id_sucursal = s.id_sucursal;</pre>
    <form id="form1" runat="server">
        <asp:GridView ID="GridView1" runat="server" BackColor="White" BorderColor="#999999" BorderStyle="Solid" BorderWidth="1px" CellPadding="3" ForeColor="Black" GridLines="Vertical" AutoGenerateColumns="False" DataSourceID="OriginalDatosGridViewMultitabla9">
            <AlternatingRowStyle BackColor="#CCCCCC" />
            <Columns>
                <asp:BoundField DataField="nom_vendedor" HeaderText="nom_vendedor" SortExpression="nom_vendedor" />
                <asp:BoundField DataField="nom_departamento" HeaderText="nom_departamento" SortExpression="nom_departamento" />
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
        <asp:SqlDataSource ID="OriginalDatosGridViewMultitabla9" runat="server" ConnectionString="<%$ ConnectionStrings:ConexionTechIADB %>" SelectCommand="SELECT v.nom_vendedor, d.nom_departamento, s.nom_sucursal
FROM Vendedor v
INNER JOIN Departamento d ON v.id_departamento = d.id_departamento
INNER JOIN Sucursal s ON v.id_sucursal = s.id_sucursal;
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
