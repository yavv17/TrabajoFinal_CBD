<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="ConsultaSencilla16.aspx.cs" Inherits="PROYECTO_WEB_CBD.ConsultaSencilla16" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
<meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <title></title>
    <style type="text/css">

 p.MsoNormal
	{margin-top:0cm;
	margin-right:0cm;
	margin-bottom:6.0pt;
	margin-left:0cm;
	text-align:justify;
	line-height:115%;
	font-size:11.0pt;
	font-family:"Arial",sans-serif;
	}
    </style>
</head>
<body>
    Consulta Sencilla 161<p align="left" class="MsoNormal" style="margin-top:10.0pt;margin-right:0cm;
margin-bottom:3.0pt;margin-left:0cm;text-align:left;page-break-after:avoid">
        Clientes de CDMX (lada 55) o Guadalajara (lada 33) con correo .mx</p>
    }<br />
            <br />
            {SELECT nom_clientes, tel_cliente, correo_cliente<br />
    FROM Cliente<br />
    <meta charset="utf-8" />
    <b id="docs-internal-guid-37086334-7fff-7907-47fd-a6b9bb0ab74a" style="font-weight:normal;"><span style="font-size:11pt;font-family:Arial,sans-serif;color:#000000;background-color:#ffffff;font-weight:400;font-style:normal;font-variant:normal;text-decoration:none;vertical-align:baseline;white-space:pre;white-space:pre-wrap;">WHERE (tel_cliente LIKE &#39;55%&#39; OR tel_cliente LIKE &#39;33%&#39;) AND correo_cliente LIKE &#39;%.com&#39;}</span><br />
    </b><br />
    <form id="form2" runat="server">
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
    </form>
   
</body>
</html>
