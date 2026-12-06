<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="ConsultaMultitabla22.aspx.cs" Inherits="PROYECTO_WEB_CBD.ConsultaMultitabla22" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
<meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <title></title>
<link href="estilos.css" rel="stylesheet" /> </head>
</head>
<body>
    Consulta Multitabla 22<br />
    <br />
    Combinaciones de plan con pago con tarjeta (CROSS JOIN)<br />
    <br />
    <pre class="sql-box">SELECT pl.nom_plan, m.nom_metodo FROM PlanSuscripcion pl CROSS JOIN MetodoPago m WHERE m.nom_metodo LIKE &#39;Tarjeta%&#39;;</pre>
    <form id="form2" runat="server">
        <asp:GridView ID="GridView1" runat="server" BackColor="White" BorderColor="#999999" BorderStyle="Solid" BorderWidth="1px" CellPadding="3" ForeColor="Black" GridLines="Vertical" AutoGenerateColumns="False" DataSourceID="OrigenDatosGridViewMultitabla22">
            <AlternatingRowStyle BackColor="#CCCCCC" />
            <Columns>
                <asp:BoundField DataField="nom_plan" HeaderText="nom_plan" SortExpression="nom_plan" />
                <asp:BoundField DataField="nom_metodo" HeaderText="nom_metodo" SortExpression="nom_metodo" />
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
        <asp:SqlDataSource ID="OrigenDatosGridViewMultitabla22" runat="server" ConnectionString="<%$ ConnectionStrings:ConexionTechIADB %>" SelectCommand="SELECT pl.nom_plan, m.nom_metodo
FROM PlanSuscripcion pl
CROSS JOIN MetodoPago m
WHERE m.nom_metodo LIKE 'Tarjeta%';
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
