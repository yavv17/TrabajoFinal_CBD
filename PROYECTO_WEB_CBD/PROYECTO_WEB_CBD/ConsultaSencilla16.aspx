<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="ConsultaSencilla16.aspx.cs" Inherits="PROYECTO_WEB_CBD.ConsultaSencilla16" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Consulta Sencilla 16</title>
    <link href="estilos.css" rel="stylesheet" />
</head>

<body>
    <form id="form2" runat="server">
        <div>
            Consulta Sencilla 16
            <br />
            <br />
            Clientes de CDMX (lada 55) o Guadalajara (lada 33) con correo .com.
            <br />
            <br />
            <pre class="sql-box">SELECT nom_cliente, tel_cliente, correo_cliente
FROM Cliente
WHERE (tel_cliente LIKE '55%' OR tel_cliente LIKE '33%')
  AND correo_cliente LIKE '%.com';</pre>
            <br />
            <asp:GridView ID="GridView1" runat="server" BackColor="White" BorderColor="#999999" BorderStyle="Solid" BorderWidth="1px" CellPadding="3" ForeColor="Black" GridLines="Vertical" AutoGenerateColumns="False" DataSourceID="OrigenDatosConsultaSencilla16">
                <AlternatingRowStyle BackColor="#CCCCCC" />
                <Columns>
                    <asp:BoundField DataField="nom_cliente" HeaderText="nom_cliente" SortExpression="nom_cliente" />
                    <asp:BoundField DataField="tel_cliente" HeaderText="tel_cliente" SortExpression="tel_cliente" />
                    <asp:BoundField DataField="correo_cliente" HeaderText="correo_cliente" SortExpression="correo_cliente" />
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
            <asp:SqlDataSource ID="OrigenDatosConsultaSencilla16" runat="server" ConnectionString="<%$ ConnectionStrings:ConexionTechIADB %>" SelectCommand="SELECT nom_cliente, tel_cliente, correo_cliente
FROM Cliente
WHERE (tel_cliente LIKE '55%' OR tel_cliente LIKE '33%')
  AND correo_cliente LIKE '%.com';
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