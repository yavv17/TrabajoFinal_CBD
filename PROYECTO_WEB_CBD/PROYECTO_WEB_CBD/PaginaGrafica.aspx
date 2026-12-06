<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="PaginaGrafica.aspx.cs" Inherits="PROYECTO_WEB_CBD.PaginaGrafica" %>

<%@ Register assembly="System.Web.DataVisualization, Version=4.0.0.0, Culture=neutral, PublicKeyToken=31bf3856ad364e35" namespace="System.Web.UI.DataVisualization.Charting" tagprefix="asp" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
<meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <link href="estilos.css" rel="stylesheet" />
    <title></title>
    <style>
        .sql-box {
            text-align: left;
            max-width: 780px;
            margin: 15px auto;
            padding: 14px 18px;
            background-color: #f4f6f8;
            border-left: 4px solid #2c5282;
            border-radius: 4px;
            font-family: Consolas, "Courier New", monospace;
            font-size: 13px;
            white-space: pre-wrap;
            overflow-x: auto;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div style="text-align: center; margin-top: 20px;">
            <h2>Ingresos por Método de Pago</h2>
            <asp:Chart ID="Chart1" runat="server" DataSourceID="OrigenDatosChart1" Width="680px" Height="489px" OnLoad="Chart1_Load">
                <Series>
                    <asp:Series ChartType="Pie" Name="Series1"
                        XValueMember="MetodoPago"
                        YValueMembers="TotalVentas"
                        IsValueShownAsLabel="true"
                        Label="#VALX (#PERCENT{P1})">
                    </asp:Series>
                </Series>
                <ChartAreas>
                    <asp:ChartArea Name="ChartArea1">
                    </asp:ChartArea>
                </ChartAreas>
            </asp:Chart>

            <asp:SqlDataSource ID="OrigenDatosChart1" runat="server"
                ConnectionString="<%$ ConnectionStrings:ConexionTechIADB %>"
                SelectCommand="SELECT 
    mp.nom_metodo AS MetodoPago,
    SUM(d.cantidad * p.precio_unitario) AS TotalVentas
FROM DetalleVenta d
INNER JOIN Producto p ON d.id_producto = p.id_producto
INNER JOIN Venta v ON d.id_venta = v.id_venta
INNER JOIN MetodoPago mp ON v.id_metodo = mp.id_metodo
GROUP BY mp.nom_metodo
ORDER BY TotalVentas DESC;">
            </asp:SqlDataSource>

            Consulta Grafica
            <br />
            <br />
            Agrupa todos los métodos de pago y calcula el total de ventas generado por cada uno, ordenándolos de mayor a menor.

            <pre class="sql-box">SELECT mp.nom_metodo AS MetodoPago, SUM(d.cantidad * p.precio_unitario) AS TotalVentas
FROM DetalleVenta d
INNER JOIN Producto p ON d.id_producto = p.id_producto
INNER JOIN Venta v ON d.id_venta = v.id_venta
INNER JOIN MetodoPago mp ON v.id_metodo = mp.id_metodo
GROUP BY mp.nom_metodo
ORDER BY TotalVentas DESC;</pre>

            <h2>Ingresos por País del Proveedor</h2>
            <asp:Chart ID="Chart2" runat="server" DataSourceID="OrigenDatosChart2" Width="680px" Height="489px">
                <Series>
                    <asp:Series ChartType="Doughnut" Name="Series1"
                        XValueMember="PaisProveedor"
                        YValueMembers="TotalVentas"
                        IsValueShownAsLabel="true"
                        Label="#VALX (#PERCENT{P1})">
                    </asp:Series>
                </Series>
                <ChartAreas>
                    <asp:ChartArea Name="ChartArea1">
                    </asp:ChartArea>
                </ChartAreas>
            </asp:Chart>

            <asp:SqlDataSource ID="OrigenDatosChart2" runat="server"
                ConnectionString="<%$ ConnectionStrings:ConexionTechIADB %>"
                SelectCommand="SELECT 
    pa.nom_pais AS PaisProveedor,
    SUM(d.cantidad * p.precio_unitario) AS TotalVentas
FROM DetalleVenta d
INNER JOIN Producto p ON d.id_producto = p.id_producto
INNER JOIN Proveedor pr ON p.id_proveedor = pr.id_proveedor
INNER JOIN Pais pa ON pr.id_pais = pa.id_pais
GROUP BY pa.nom_pais
ORDER BY TotalVentas DESC;">
            </asp:SqlDataSource>

            Consulta Grafica
            <br />
            Agrupa los ingresos totales por pais del Proveedor

            <pre class="sql-box">SELECT pa.nom_pais AS PaisProveedor, SUM(d.cantidad * p.precio_unitario) AS TotalVentas
FROM DetalleVenta d
INNER JOIN Producto p ON d.id_producto = p.id_producto
INNER JOIN Proveedor pr ON p.id_proveedor = pr.id_proveedor
INNER JOIN Pais pa ON pr.id_pais = pa.id_pais
GROUP BY pa.nom_pais
ORDER BY TotalVentas DESC;</pre>

            <br />
            <asp:HyperLink ID="HyperLink1" runat="server" NavigateUrl="~/PaginaPrincipal.aspx">Regresar inicio</asp:HyperLink>
        </div>
    </form>
</body>
</html>