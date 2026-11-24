<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="ConsultaSencilla2.aspx.cs" Inherits="PROYECTO_WEB_CBD.ConsultaSencilla2" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
<meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <title></title>
    <style type="text/css">

p.Code
	{margin:0cm;
	font-size:8.5pt;
	font-family:Consolas;
	}
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            Consulta Sencilla 2<br />
            <br />
            {Nombre, precio y precio con IVA de los productos}<br />
            <br />
            {Select nom_producto, precio_unitario * 1.16 AS precio_con_iva<br />
&nbsp;FROM Producto}<br />
            <br />
            <asp:GridView ID="GridView1" runat="server" BackColor="White" BorderColor="#999999" BorderStyle="Solid" BorderWidth="1px" CellPadding="3" ForeColor="Black" GridLines="Vertical" AutoGenerateColumns="False" DataSourceID="OrigeDatosConsultaSencilla2">
                <AlternatingRowStyle BackColor="#CCCCCC" />
                <Columns>
                    <asp:BoundField DataField="nom_producto" HeaderText="nom_producto" SortExpression="nom_producto" />
                    <asp:BoundField DataField="precio_unitario" HeaderText="precio_unitario" SortExpression="precio_unitario" />
                    <asp:BoundField DataField="precio_con_iva" HeaderText="precio_con_iva" ReadOnly="True" SortExpression="precio_con_iva" />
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
            <asp:SqlDataSource ID="OrigeDatosConsultaSencilla2" runat="server" ConnectionString="<%$ ConnectionStrings:ConexionTechIADB %>" SelectCommand="SELECT nom_producto, precio_unitario,
       precio_unitario * 1.16 AS precio_con_iva
FROM Producto;
"></asp:SqlDataSource>
            <br />
            <br />
            <asp:HyperLink ID="HyperLink1" runat="server" NavigateUrl="~/PaginaPrincipal.aspx">Regresar inicio</asp:HyperLink>
            <br />
            <asp:HyperLink ID="HyperLink2" runat="server" NavigateUrl="~/PaginaConsultasSencillas.aspx">Regresar consultas sencillas</asp:HyperLink>
        </div>
    </form>
</body>
</html>
