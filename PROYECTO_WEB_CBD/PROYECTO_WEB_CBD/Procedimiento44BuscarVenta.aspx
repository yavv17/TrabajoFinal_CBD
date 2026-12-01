<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Procedimiento44BuscarVenta.aspx.cs" Inherits="PROYECTO_WEB_CBD.Procedimiento44BuscarVenta" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
<meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <title></title>
<link href="estilos.css" rel="stylesheet" /> </head>
<body>
    <form id="form1" runat="server">
        <div>
            Procedimiento44 {Buscar Venta}<br />
            <br />
            Buscar Venta<br />
            <br />
            ID:<asp:TextBox ID="TextBox1" runat="server"></asp:TextBox>
            <br />
            <br />
            <asp:Button ID="Button1" runat="server" Text="Buscar" />
            <br />
            <br />
            <asp:GridView ID="GridView1" runat="server" BackColor="White" BorderColor="#999999" BorderStyle="Solid" BorderWidth="1px" CellPadding="3" ForeColor="Black" GridLines="Vertical" AutoGenerateColumns="False" DataKeyNames="id_venta" DataSourceID="OrigenDatosGridViewProcedimientos44">
                <AlternatingRowStyle BackColor="#CCCCCC" />
                <Columns>
                    <asp:BoundField DataField="id_venta" HeaderText="id_venta" InsertVisible="False" ReadOnly="True" SortExpression="id_venta" />
                    <asp:BoundField DataField="fecha_venta" HeaderText="fecha_venta" SortExpression="fecha_venta" />
                    <asp:BoundField DataField="id_cliente" HeaderText="id_cliente" SortExpression="id_cliente" />
                    <asp:BoundField DataField="id_vendedor" HeaderText="id_vendedor" SortExpression="id_vendedor" />
                    <asp:BoundField DataField="id_plan" HeaderText="id_plan" SortExpression="id_plan" />
                    <asp:BoundField DataField="id_metodo" HeaderText="id_metodo" SortExpression="id_metodo" />
                    <asp:BoundField DataField="nom_cliente" HeaderText="nom_cliente" SortExpression="nom_cliente" />
                    <asp:BoundField DataField="nom_vendedor" HeaderText="nom_vendedor" SortExpression="nom_vendedor" />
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
            <asp:SqlDataSource ID="OrigenDatosGridViewProcedimientos44" runat="server" ConnectionString="<%$ ConnectionStrings:ConexionTechIADB %>" InsertCommand="BuscarVenta" InsertCommandType="StoredProcedure" SelectCommand="BuscarVenta" SelectCommandType="StoredProcedure">
                <InsertParameters>
                    <asp:Parameter Name="id_venta" Type="Int32" />
                </InsertParameters>
                <SelectParameters>
                    <asp:ControlParameter ControlID="TextBox1" Name="id_venta" PropertyName="Text" Type="Int32" />
                </SelectParameters>
            </asp:SqlDataSource>
            <br />
            <br />
            <asp:HyperLink ID="HyperLink1" runat="server" NavigateUrl="~/PaginaPrincipal.aspx">Regresar inicio</asp:HyperLink>
            <br />
            <asp:HyperLink ID="HyperLink2" runat="server" NavigateUrl="~/PaginaProcedimientos.aspx">Regresar procedimientos</asp:HyperLink>
        </div>
    </form>
</body>
</html>
