<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Procedimiento12ActualizarEmpresa.aspx.cs" Inherits="PROYECTO_WEB_CBD.Procedimiento12" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
<meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <title></title>
<link href="estilos.css" rel="stylesheet" /> </head>
<body>
    <form id="form1" runat="server">
        <div>
            Procedimiento12 {Actualizar Empresa}<br />
            <br />
            Actualizar Empresa<br />
            <br />
            <br />
            ID:<asp:TextBox ID="TextBox1" runat="server"></asp:TextBox>
            <br />
            <br />
            Nombre:<asp:TextBox ID="TextBox2" runat="server"></asp:TextBox>
            <br />
            <br />
            Giro:<asp:DropDownList ID="DropDownList1" runat="server" DataSourceID="OrigenDatosDropDown12" DataTextField="nom_giro" DataValueField="id_giro">
            </asp:DropDownList>
            <asp:SqlDataSource ID="OrigenDatosDropDown12" runat="server" ConnectionString="<%$ ConnectionStrings:ConexionTechIADB %>" SelectCommand="SELECT [id_giro], [nom_giro] FROM [Giro]"></asp:SqlDataSource>
            <br />
            <br />
            <asp:Button ID="Button1" runat="server" Text="Actualizar" OnClick="Button1_Click" />
            <br />
            <asp:GridView ID="GridView1" runat="server" BackColor="White" BorderColor="#999999" BorderStyle="Solid" BorderWidth="1px" CellPadding="3" ForeColor="Black" GridLines="Vertical" AutoGenerateColumns="False" DataKeyNames="id_empresa" DataSourceID="OrigenDatosGridViewProcedimiento12">
                <AlternatingRowStyle BackColor="#CCCCCC" />
                <Columns>
                    <asp:BoundField DataField="id_empresa" HeaderText="id_empresa" InsertVisible="False" ReadOnly="True" SortExpression="id_empresa" />
                    <asp:BoundField DataField="nom_empresa" HeaderText="nom_empresa" SortExpression="nom_empresa" />
                    <asp:BoundField DataField="id_giro" HeaderText="id_giro" SortExpression="id_giro" />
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
            <asp:SqlDataSource ID="OrigenDatosGridViewProcedimiento12" runat="server" ConnectionString="<%$ ConnectionStrings:ConexionTechIADB %>" InsertCommand="ActualizarEmpresa" InsertCommandType="StoredProcedure" SelectCommand="SELECT [id_empresa], [nom_empresa], [id_giro] FROM [Empresa]">
                <InsertParameters>
                    <asp:Parameter Name="id_empresa" Type="Int32" />
                    <asp:Parameter Name="nom_empresa" Type="String" />
                    <asp:Parameter Name="id_giro" Type="Int32" />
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
