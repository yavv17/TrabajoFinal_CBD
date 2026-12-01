<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Procedimiento46InsertarDetalleVenta.aspx.cs" Inherits="PROYECTO_WEB_CBD.Procedimiento46InsertarDetalleVenta" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
<meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <title></title>
<link href="estilos.css" rel="stylesheet" /> </head>
<body>
    <form id="form1" runat="server">
        <div>
            Procedimiento46 {Insertar Detalle de Venta}<br />
            <br />
            Detalle de Venta<br />
            <br />
            ID:<asp:TextBox ID="TextBox1" runat="server"></asp:TextBox>
            <br />
            <br />
            Cantidad:<asp:TextBox ID="TextBox2" runat="server"></asp:TextBox>
            <br />
            <br />
            ID Venta:<asp:DropDownList ID="DropDownList1" runat="server" DataSourceID="OrigenDatosDropDownListProcedimiento46" DataTextField="fecha_venta" DataValueField="id_venta">
            </asp:DropDownList>
            <asp:SqlDataSource ID="OrigenDatosDropDownListProcedimiento46" runat="server" ConnectionString="<%$ ConnectionStrings:ConexionTechIADB %>" SelectCommand="SELECT [id_venta], [fecha_venta] FROM [Venta]"></asp:SqlDataSource>
            <br />
            <br />
            ID Producto:<asp:DropDownList ID="DropDownList2" runat="server" DataSourceID="OrigenDatosDropDownListProcedimiento461" DataTextField="nom_producto" DataValueField="id_producto">
            </asp:DropDownList>
            <asp:SqlDataSource ID="OrigenDatosDropDownListProcedimiento461" runat="server" ConnectionString="<%$ ConnectionStrings:ConexionTechIADB %>" SelectCommand="SELECT [id_producto], [nom_producto] FROM [Producto]"></asp:SqlDataSource>
            <br />
            <asp:Button ID="Button1" runat="server" Text="Insertar" OnClick="Button1_Click" />
            <br />
            <br />
            <asp:GridView ID="GridView1" runat="server" BackColor="White" BorderColor="#999999" BorderStyle="Solid" BorderWidth="1px" CellPadding="3" ForeColor="Black" GridLines="Vertical" AutoGenerateColumns="False" DataKeyNames="id_detalle" DataSourceID="OrigenDatosGridViewPrccedimiento46">
                <AlternatingRowStyle BackColor="#CCCCCC" />
                <Columns>
                    <asp:BoundField DataField="id_detalle" HeaderText="id_detalle" InsertVisible="False" ReadOnly="True" SortExpression="id_detalle" />
                    <asp:BoundField DataField="id_venta" HeaderText="id_venta" SortExpression="id_venta" />
                    <asp:BoundField DataField="id_producto" HeaderText="id_producto" SortExpression="id_producto" />
                    <asp:BoundField DataField="cantidad" HeaderText="cantidad" SortExpression="cantidad" />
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
            <asp:SqlDataSource ID="OrigenDatosGridViewPrccedimiento46" runat="server" ConnectionString="<%$ ConnectionStrings:ConexionTechIADB %>" SelectCommand="SELECT [id_detalle], [id_venta], [id_producto], [cantidad] FROM [DetalleVenta]"></asp:SqlDataSource>
            <br />
            <br />
            <asp:HyperLink ID="HyperLink1" runat="server" NavigateUrl="~/PaginaPrincipal.aspx">Regresar inicio</asp:HyperLink>
            <br />
            <asp:HyperLink ID="HyperLink2" runat="server" NavigateUrl="~/PaginaProcedimientos.aspx">Regresar procedimiento </asp:HyperLink>
        </div>
    </form>
</body>
</html>