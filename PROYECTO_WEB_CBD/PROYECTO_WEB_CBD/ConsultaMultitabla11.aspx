<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="ConsultaMultitabla11.aspx.cs" Inherits="PROYECTO_WEB_CBD.ConsultaMultitabla11" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
<meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <title></title>
<link href="estilos.css" rel="stylesheet" /> </head>
</head>
<body>
    Consulta Multitabla 11<br />
    <br />
    Venteas con cliente y nombre del vendedor <br />
            <br />
            <pre class="sql-box">SELECT v.id_venta, v.fecha_venta, c.nom_cliente, ve.nom_vendedor FROM Venta v INNER JOIN Cliente c ON v.id_cliente = c.id_cliente INNER JOIN Vendedor ve ON v.id_vendedor = ve.id_vendedor;</pre>
    <form id="form2" runat="server">
        <asp:GridView ID="GridView1" runat="server" BackColor="White" BorderColor="#999999" BorderStyle="Solid" BorderWidth="1px" CellPadding="3" ForeColor="Black" GridLines="Vertical" AutoGenerateColumns="False" DataKeyNames="id_venta" DataSourceID="OriginalDatosGridViewMultitabla11">
            <AlternatingRowStyle BackColor="#CCCCCC" />
            <Columns>
                <asp:BoundField DataField="id_venta" HeaderText="id_venta" InsertVisible="False" ReadOnly="True" SortExpression="id_venta" />
                <asp:BoundField DataField="fecha_venta" HeaderText="fecha_venta" SortExpression="fecha_venta" />
                <asp:BoundField DataField="nom_cliente" HeaderText="nom_cliente" SortExpression="nom_cliente" />
                <asp:BoundField DataField="nom_vendedor" HeaderText="nom_vendedor" SortExpression="nom_vendedor" />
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
        <asp:SqlDataSource ID="OriginalDatosGridViewMultitabla11" runat="server" ConnectionString="<%$ ConnectionStrings:ConexionTechIADB %>" SelectCommand="SELECT v.id_venta, v.fecha_venta, c.nom_cliente, ve.nom_vendedor FROM Venta v INNER JOIN Cliente c ON v.id_cliente = c.id_cliente INNER JOIN Vendedor ve ON v.id_vendedor = ve.id_vendedor; "></asp:SqlDataSource>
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
