<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="ConsultaMultitabla20.aspx.cs" Inherits="PROYECTO_WEB_CBD.ConsultaMultitabla20" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
<meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <title></title>
<link href="estilos.css" rel="stylesheet" /> </head>
</head>
<body>
    Consulta Multitabla 20<br />
    <br />
    Precio minimo, precio maximo y promedio por proveedor<br />
    <br />
    <pre class="sql-box">SELECT pr.nom_proveedor, COUNT(*) AS productos, MIN(p.precio_unitario) AS mas_barato, MAX(p.precio_unitario) AS mas_caro, AVG(p.precio_unitario) AS promedio FROM Producto p INNER JOIN Proveedor pr ON p.id_proveedor = pr.id_proveedor GROUP BY pr.nom_proveedor;</pre>
    <form id="form2" runat="server">
        <asp:GridView ID="GridView1" runat="server" BackColor="White" BorderColor="#999999" BorderStyle="Solid" BorderWidth="1px" CellPadding="3" ForeColor="Black" GridLines="Vertical" AutoGenerateColumns="False" DataSourceID="OrigenDatosGridViewMultitabla20">
            <AlternatingRowStyle BackColor="#CCCCCC" />
            <Columns>
                <asp:BoundField DataField="nom_proveedor" HeaderText="nom_proveedor" SortExpression="nom_proveedor" />
                <asp:BoundField DataField="productos" HeaderText="productos" ReadOnly="True" SortExpression="productos" />
                <asp:BoundField DataField="mas_barato" HeaderText="mas_barato" ReadOnly="True" SortExpression="mas_barato" />
                <asp:BoundField DataField="mas_caro" HeaderText="mas_caro" ReadOnly="True" SortExpression="mas_caro" />
                <asp:BoundField DataField="promedio" HeaderText="promedio" ReadOnly="True" SortExpression="promedio" />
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
        <asp:SqlDataSource ID="OrigenDatosGridViewMultitabla20" runat="server" ConnectionString="<%$ ConnectionStrings:ConexionTechIADB %>" SelectCommand="SELECT pr.nom_proveedor,
       COUNT(*) AS productos,
       MIN(p.precio_unitario) AS mas_barato,
       MAX(p.precio_unitario) AS mas_caro,
       AVG(p.precio_unitario) AS promedio
FROM Producto p
INNER JOIN Proveedor pr ON p.id_proveedor = pr.id_proveedor
GROUP BY pr.nom_proveedor;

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
