<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Procedimiento15ActualizarCliente.aspx.cs" Inherits="PROYECTO_WEB_CBD.Procedimiento15ActualizarCliente" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
<meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <title></title>
<link href="estilos.css" rel="stylesheet" /> </head>
<body>
    <form id="form1" runat="server">
        <div>
            Procedimeinto15 {Actualizar Cliente}<br />
            <br />
            Actualizar Cliente<br />
            <br />
            ID:<asp:TextBox ID="TextBox1" runat="server"></asp:TextBox>
            <br />
            <br />
            Nombre:<asp:TextBox ID="TextBox2" runat="server"></asp:TextBox>
            <br />
            <br />
            Correo:<asp:TextBox ID="TextBox3" runat="server"></asp:TextBox>
            <br />
            <br />
            Telefono:<asp:TextBox ID="TextBox4" runat="server"></asp:TextBox>
            <br />
            <br />
            Empresa:<asp:DropDownList ID="DropDownList1" runat="server" DataSourceID="OrigenDatosDropDrown15" DataTextField="id_empresa" DataValueField="id_empresa">
            </asp:DropDownList>
            <asp:SqlDataSource ID="OrigenDatosDropDrown15" runat="server" ConnectionString="<%$ ConnectionStrings:ConexionTechIADB %>" SelectCommand="SELECT [id_empresa] FROM [Empresa]"></asp:SqlDataSource>
            <br />
            <br />
            Ciudad:<asp:DropDownList ID="DropDownList2" runat="server" DataSourceID="OrigenDatosDropDown151" DataTextField="id_ciudad" DataValueField="id_ciudad">
            </asp:DropDownList>
            <asp:SqlDataSource ID="OrigenDatosDropDown151" runat="server" ConnectionString="<%$ ConnectionStrings:ConexionTechIADB %>" SelectCommand="SELECT [id_ciudad] FROM [Ciudad]"></asp:SqlDataSource>
            <br />
            <br />
            <asp:Button ID="Button1" runat="server" Text="Actualizar" OnClick="Button1_Click" />
            <br />
            <asp:GridView ID="GridView1" runat="server" BackColor="White" BorderColor="#999999" BorderStyle="Solid" BorderWidth="1px" CellPadding="3" ForeColor="Black" GridLines="Vertical" AutoGenerateColumns="False" DataKeyNames="id_cliente" DataSourceID="OrigenDatosGridViewProcedimiento15">
                <AlternatingRowStyle BackColor="#CCCCCC" />
                <Columns>
                    <asp:BoundField DataField="id_cliente" HeaderText="id_cliente" InsertVisible="False" ReadOnly="True" SortExpression="id_cliente" />
                    <asp:BoundField DataField="nom_cliente" HeaderText="nom_cliente" SortExpression="nom_cliente" />
                    <asp:BoundField DataField="correo_cliente" HeaderText="correo_cliente" SortExpression="correo_cliente" />
                    <asp:BoundField DataField="tel_cliente" HeaderText="tel_cliente" SortExpression="tel_cliente" />
                    <asp:BoundField DataField="id_empresa" HeaderText="id_empresa" SortExpression="id_empresa" />
                    <asp:BoundField DataField="id_ciudad" HeaderText="id_ciudad" SortExpression="id_ciudad" />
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
            <asp:SqlDataSource ID="OrigenDatosGridViewProcedimiento15" runat="server" ConnectionString="<%$ ConnectionStrings:ConexionTechIADB %>" InsertCommand="ActualizarCliente" InsertCommandType="StoredProcedure" SelectCommand="SELECT [id_cliente], [nom_cliente], [correo_cliente], [tel_cliente], [id_empresa], [id_ciudad] FROM [Cliente]">
                <InsertParameters>
                    <asp:Parameter Name="id_cliente" Type="Int32" />
                    <asp:Parameter Name="nom_cliente" Type="String" />
                    <asp:Parameter Name="correo_cliente" Type="String" />
                    <asp:Parameter Name="tel_cliente" Type="String" />
                    <asp:Parameter Name="id_empresa" Type="Int32" />
                    <asp:Parameter Name="id_ciudad" Type="Int32" />
                </InsertParameters>
            </asp:SqlDataSource>
            <br />
            <asp:HyperLink ID="HyperLink1" runat="server" NavigateUrl="~/PaginaPrincipal.aspx">Regresar inicio</asp:HyperLink>
            <br />
            <asp:HyperLink ID="HyperLink2" runat="server" NavigateUrl="~/PaginaProcedimientos.aspx">Regresar procedimientos</asp:HyperLink>
        </div>
    </form>
</body>
</html>
