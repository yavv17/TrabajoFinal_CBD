<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="ConsultaSencilla24.aspx.cs" Inherits="PROYECTO_WEB_CBD.ConsultaSencilla24" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
<meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <title></title>
<link href="estilos.css" rel="stylesheet" /> 
</head>
<body>
    Consulta Sencilla 24<br />
            <br />
            Renglones con mas de 1 licencia que no son de Almacenamiento Cloud<br />
            <br />
            <pre class="sql-box">SELECT id_detalle, id_venta, id_producto, cantidad FROM DetalleVenta WHERE cantidad &gt; 1 AND id_producto &lt; &gt; 9;</pre>
    <form id="form2" runat="server">
            <asp:GridView ID="GridView1" runat="server" BackColor="White" BorderColor="#999999" BorderStyle="Solid" BorderWidth="1px" CellPadding="3" ForeColor="Black" GridLines="Vertical" AutoGenerateColumns="False" DataKeyNames="id_detalle" DataSourceID="OrigenDatosGridViewSencilla24">
                <AlternatingRowStyle BackColor="#CCCCCC" />
                <Columns>
                    <asp:BoundField DataField="id_detalle" HeaderText="id_detalle" InsertVisible="False" ReadOnly="True" SortExpression="id_detalle" />
                    <asp:BoundField DataField="id_venta" HeaderText="id_venta" SortExpression="id_venta" />
                    <asp:BoundField DataField="id_producto" HeaderText="id_producto" SortExpression="id_producto" />
                    <asp:BoundField DataField="cantidad" HeaderText="cantidad" SortExpression="cantidad" />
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
            <asp:SqlDataSource ID="OrigenDatosGridViewSencilla24" runat="server" ConnectionString="<%$ ConnectionStrings:ConexionTechIADB %>" SelectCommand="SELECT id_detalle, id_venta, id_producto, cantidad
FROM DetalleVenta
WHERE cantidad &gt; 1
  AND id_producto &lt;&gt; 9;
"></asp:SqlDataSource>
            <br />
            <br />
            <asp:HyperLink ID="HyperLink1" runat="server" NavigateUrl="~/PaginaPrincipal.aspx">Regresar inicio</asp:HyperLink>
            <br />
            <asp:HyperLink ID="HyperLink2" runat="server" NavigateUrl="~/PaginaConsultasSencillas.aspx">Regresar consultas sencillas</asp:HyperLink>
    </form>
   
</body>
</html>
