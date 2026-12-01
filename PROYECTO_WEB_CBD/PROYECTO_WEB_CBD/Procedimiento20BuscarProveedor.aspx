<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Procedimiento20BuscarProveedor.aspx.cs" Inherits="PROYECTO_WEB_CBD.Procedimiento20BuscarProveedor" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
<meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <title></title>
<link href="estilos.css" rel="stylesheet" /> </head>
<body>
    <form id="form1" runat="server">
        <div>
            Procedimeinto20 {Buscar Proveedor}<br />
            <br />
            Buscar Proveedor<br />
            <br />
            ID:<asp:TextBox ID="TextBox1" runat="server"></asp:TextBox>
            <br />
            <br />
            <asp:Button ID="Button1" runat="server" Text="Buscar" />
            <br />
            <asp:GridView ID="GridView1" runat="server" BackColor="White" BorderColor="#999999" BorderStyle="Solid" BorderWidth="1px" CellPadding="3" ForeColor="Black" GridLines="Vertical" AutoGenerateColumns="False" DataKeyNames="id_proveedor" DataSourceID="OrigenDatosGridViewProcedimiento20">
                <AlternatingRowStyle BackColor="#CCCCCC" />
                <Columns>
                    <asp:BoundField DataField="id_proveedor" HeaderText="id_proveedor" InsertVisible="False" ReadOnly="True" SortExpression="id_proveedor" />
                    <asp:BoundField DataField="nom_proveedor" HeaderText="nom_proveedor" SortExpression="nom_proveedor" />
                    <asp:BoundField DataField="id_pais" HeaderText="id_pais" SortExpression="id_pais" />
                    <asp:BoundField DataField="nom_pais" HeaderText="nom_pais" SortExpression="nom_pais" />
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
            <asp:SqlDataSource ID="OrigenDatosGridViewProcedimiento20" runat="server" ConnectionString="<%$ ConnectionStrings:ConexionTechIADB %>" InsertCommand="BuscarProveedor" InsertCommandType="StoredProcedure" SelectCommand="BuscarProveedor" SelectCommandType="StoredProcedure">
                <InsertParameters>
                    <asp:Parameter Name="id_proveedor" Type="Int32" />
                </InsertParameters>
                <SelectParameters>
                    <asp:ControlParameter ControlID="TextBox1" Name="id_proveedor" PropertyName="Text" Type="Int32" />
                </SelectParameters>
            </asp:SqlDataSource>
            <br />
            <asp:HyperLink ID="HyperLink1" runat="server" NavigateUrl="~/PaginaPrincipal.aspx">Regresar inicio</asp:HyperLink>
            <br />
            <asp:HyperLink ID="HyperLink2" runat="server" NavigateUrl="~/PaginaProcedimientos.aspx">Regresar procedimientos</asp:HyperLink>
            <br />
        </div>
    </form>
</body>
</html>
