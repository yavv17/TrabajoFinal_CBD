<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Procedimiento6ActualizarCiudad.aspx.cs" Inherits="PROYECTO_WEB_CBD.Procedimiento6ActualizarCiudad" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
<meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <title></title>
<link href="estilos.css" rel="stylesheet" /> </head>
<body>
    <form id="form1" runat="server">
        <div>
            Procedimeinto 6 {Actualizar Cidudad}<br />
            <br />
            Actualizar Ciudad<br />
            <br />
            ID:<asp:TextBox ID="TextBox1" runat="server"></asp:TextBox>
            <br />
            <br />
            Nombre:<asp:TextBox ID="TextBox2" runat="server"></asp:TextBox>
            <br />
            Estado:<asp:DropDownList ID="DropDownList1" runat="server" DataSourceID="OrigenDatosDropDown6" DataTextField="id_estado" DataValueField="id_estado">
            </asp:DropDownList>
            <asp:SqlDataSource ID="OrigenDatosDropDown6" runat="server" ConnectionString="<%$ ConnectionStrings:ConexionTechIADB %>" SelectCommand="SELECT [id_estado] FROM [Estado]"></asp:SqlDataSource>
            <br />
            <br />
            <asp:Button ID="Button1" runat="server" OnClick="Button1_Click" Text="Actualizar" />
            <br />
            <asp:GridView ID="GridView1" runat="server" BackColor="White" BorderColor="#999999" BorderStyle="Solid" BorderWidth="1px" CellPadding="3" ForeColor="Black" GridLines="Vertical" AutoGenerateColumns="False" DataKeyNames="id_ciudad" DataSourceID="OrigendatosGridViewProcedimiento6">
                <AlternatingRowStyle BackColor="#CCCCCC" />
                <Columns>
                    <asp:BoundField DataField="id_ciudad" HeaderText="id_ciudad" InsertVisible="False" ReadOnly="True" SortExpression="id_ciudad" />
                    <asp:BoundField DataField="nom_ciudad" HeaderText="nom_ciudad" SortExpression="nom_ciudad" />
                    <asp:BoundField DataField="id_estado" HeaderText="id_estado" SortExpression="id_estado" />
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
            <asp:SqlDataSource ID="OrigendatosGridViewProcedimiento6" runat="server" ConnectionString="<%$ ConnectionStrings:ConexionTechIADB %>" InsertCommand="ActualizarCiudad" InsertCommandType="StoredProcedure" SelectCommand="ActualizarCiudad" SelectCommandType="StoredProcedure">
                <InsertParameters>
                    <asp:Parameter Name="id_ciudad" Type="Int32" />
                    <asp:Parameter Name="nom_ciudad" Type="String" />
                    <asp:Parameter Name="id_estado" Type="Int32" />
                </InsertParameters>
                <SelectParameters>
                    <asp:ControlParameter ControlID="TextBox1" Name="id_ciudad" PropertyName="Text" Type="Int32" />
                    <asp:ControlParameter ControlID="TextBox2" Name="nom_ciudad" PropertyName="Text" Type="String" />
                    <asp:ControlParameter ControlID="DropDownList1" Name="id_estado" PropertyName="SelectedValue" Type="Int32" />
                </SelectParameters>
            </asp:SqlDataSource>
            <br />
            <br />
            <asp:HyperLink ID="HyperLink1" runat="server" NavigateUrl="~/PaginaPrincipal.aspx">Regresar inicio</asp:HyperLink>
            <br />
            <asp:HyperLink ID="HyperLink2" runat="server" NavigateUrl="~/PaginaProcedimientos.aspx">Regresar procedimeintos</asp:HyperLink>
        </div>
    </form>
</body>
</html>
