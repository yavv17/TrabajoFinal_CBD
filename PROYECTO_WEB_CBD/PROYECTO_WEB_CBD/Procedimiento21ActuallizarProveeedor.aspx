<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Procedimiento21ActuallizarProveeedor.aspx.cs" Inherits="PROYECTO_WEB_CBD.Procedimiento21ActuallizarProveeedor" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
<meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <title></title>
<link href="estilos.css" rel="stylesheet" /> </head>
<body>
    <form id="form1" runat="server">
        <div>
            Procedimeinto21 {Actualizar Proveedor}<br />
            <br />
            Actualizar Proveedor<br />
            <br />
            ID:<asp:TextBox ID="TextBox1" runat="server"></asp:TextBox>
            <br />
            <br />
            Nombre:<asp:TextBox ID="TextBox2" runat="server"></asp:TextBox>
            <br />
            <br />
            Pais:<asp:DropDownList ID="DropDownList1" runat="server" DataSourceID="OrigenDatosGridView21" DataTextField="nom_pais" DataValueField="id_pais">
            </asp:DropDownList>
            <asp:SqlDataSource ID="OrigenDatosGridView21" runat="server" ConnectionString="<%$ ConnectionStrings:ConexionTechIADB %>" SelectCommand="SELECT [id_pais], [nom_pais] FROM [Pais]"></asp:SqlDataSource>
            <br />
            <br />
            <asp:Button ID="Button1" runat="server" Text="Actualizar" OnClick="Button1_Click" />
            she<br />
            <asp:GridView ID="GridView1" runat="server" BackColor="White" BorderColor="#999999" BorderStyle="Solid" BorderWidth="1px" CellPadding="3" ForeColor="Black" GridLines="Vertical" AutoGenerateColumns="False" DataKeyNames="id_proveedor" DataSourceID="OrigenDatosGrdViewProcedimiento21">
                <AlternatingRowStyle BackColor="#CCCCCC" />
                <Columns>
                    <asp:BoundField DataField="id_proveedor" HeaderText="id_proveedor" InsertVisible="False" ReadOnly="True" SortExpression="id_proveedor" />
                    <asp:BoundField DataField="nom_proveedor" HeaderText="nom_proveedor" SortExpression="nom_proveedor" />
                    <asp:BoundField DataField="id_pais" HeaderText="id_pais" SortExpression="id_pais" />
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
            <asp:SqlDataSource ID="OrigenDatosGrdViewProcedimiento21" runat="server" ConnectionString="<%$ ConnectionStrings:ConexionTechIADB %>" InsertCommand="ActualizarProveedor" InsertCommandType="StoredProcedure" SelectCommand="SELECT [id_proveedor], [nom_proveedor], [id_pais] FROM [Proveedor]">
                <InsertParameters>
                    <asp:Parameter Name="id_proveedor" Type="Int32" />
                    <asp:Parameter Name="nom_proveedor" Type="String" />
                    <asp:Parameter Name="id_pais" Type="Int32" />
                </InsertParameters>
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
