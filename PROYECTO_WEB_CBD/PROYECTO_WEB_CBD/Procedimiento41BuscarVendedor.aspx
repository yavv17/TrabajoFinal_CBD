<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Procedimiento41BuscarVendedor.aspx.cs" Inherits="PROYECTO_WEB_CBD.Procedimiento40BuscarVendedor" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
<meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <title></title>
<link href="estilos.css" rel="stylesheet" /> </head>
<body>
    <form id="form1" runat="server">
        <div>
            Procedimiento 41 {Buscar Vendedor}<br />
            <br />
            Buscar Vendedor<br />
            <br />
            ID:<asp:TextBox ID="TextBox1" runat="server"></asp:TextBox>
            <br />
            <br />
            <asp:Button ID="Button1" runat="server" Text="Buscar" />
            <br />
            <br />
            <asp:GridView ID="GridView1" runat="server" BackColor="White" BorderColor="#999999" BorderStyle="Solid" BorderWidth="1px" CellPadding="3" ForeColor="Black" GridLines="Vertical" AutoGenerateColumns="False" DataKeyNames="id_vendedor" DataSourceID="OrigenDatosGRidViewProcedimientos41">
                <AlternatingRowStyle BackColor="#CCCCCC" />
                <Columns>
                    <asp:BoundField DataField="id_vendedor" HeaderText="id_vendedor" InsertVisible="False" ReadOnly="True" SortExpression="id_vendedor" />
                    <asp:BoundField DataField="nom_vendedor" HeaderText="nom_vendedor" SortExpression="nom_vendedor" />
                    <asp:BoundField DataField="id_departamento" HeaderText="id_departamento" SortExpression="id_departamento" />
                    <asp:BoundField DataField="id_sucursal" HeaderText="id_sucursal" SortExpression="id_sucursal" />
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
            <asp:SqlDataSource ID="OrigenDatosGRidViewProcedimientos41" runat="server" ConnectionString="<%$ ConnectionStrings:ConexionTechIADB %>" InsertCommand="BuscarVendedor" InsertCommandType="StoredProcedure" SelectCommand="BuscarVendedor" SelectCommandType="StoredProcedure">
                <InsertParameters>
                    <asp:Parameter Name="id_vendedor" Type="Int32" />
                </InsertParameters>
                <SelectParameters>
                    <asp:ControlParameter ControlID="TextBox1" Name="id_vendedor" PropertyName="Text" Type="Int32" />
                </SelectParameters>
            </asp:SqlDataSource>
            <br />
            <asp:HyperLink ID="HyperLink1" runat="server" NavigateUrl="~/PaginaPrincipal.aspx">Regresar inicio</asp:HyperLink>
            <br />
            <asp:HyperLink ID="HyperLink2" runat="server" NavigateUrl="~/PaginaProcedimientos.aspx">Regresar procedimientos</asp:HyperLink>
        </div>
    </form>
</body>
</html>
