<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="ConsultaMultitabla4.aspx.cs" Inherits="PROYECTO_WEB_CBD.ConsultaMultitabla4" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Consulta Multitabla 4</title>
    <link href="estilos.css" rel="stylesheet" />
</head>
<body>
    <form id="form1" runat="server">
        <div>
            Consulta Multitabla 4
            <br />
            <br />
            Productos de proveedores mexicanos.
            <br />
            <br />
            <pre class="sql-box">SELECT p.nom_producto, pr.nom_proveedor
FROM Producto p
INNER JOIN Proveedor pr ON p.id_proveedor = pr.id_proveedor
INNER JOIN Pais pa ON pr.id_pais = pa.id_pais
WHERE pa.nom_pais = 'México';</pre>
            <br />
            <asp:GridView ID="GridView1" runat="server" BackColor="White" BorderColor="#999999" BorderStyle="Solid" BorderWidth="1px" CellPadding="3" ForeColor="Black" GridLines="Vertical" AutoGenerateColumns="False" DataSourceID="OrigenDatosGridViewMultitabla4">
                <AlternatingRowStyle BackColor="#CCCCCC" />
                <Columns>
                    <asp:BoundField DataField="nom_producto" HeaderText="nom_producto" SortExpression="nom_producto" />
                    <asp:BoundField DataField="nom_proveedor" HeaderText="nom_proveedor" SortExpression="nom_proveedor" />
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
            <asp:SqlDataSource ID="OrigenDatosGridViewMultitabla4" runat="server" ConnectionString="<%$ ConnectionStrings:ConexionTechIADB %>" SelectCommand="SELECT p.nom_producto, pr.nom_proveedor
FROM Producto p
INNER JOIN Proveedor pr ON p.id_proveedor = pr.id_proveedor
INNER JOIN Pais pa ON pr.id_pais = pa.id_pais
WHERE pa.nom_pais = 'México';"></asp:SqlDataSource>
            <br />
            <br />
            <asp:HyperLink ID="HyperLink1" runat="server" NavigateUrl="~/PaginaPrincipal.aspx">Regresar inicio</asp:HyperLink>
            <br />
            <asp:HyperLink ID="HyperLink2" runat="server" NavigateUrl="~/PaginaConsultasMultitabla.aspx">Regresar consultas multitabla</asp:HyperLink>
        </div>
    </form>
</body>
</html>