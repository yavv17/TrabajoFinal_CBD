<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="PaginaProcedimientos.aspx.cs" Inherits="PROYECTO_WEB_CBD.PaginaProcedimientos" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Procedimientos Almacenados</title>
    <link href="estilos.css" rel="stylesheet" />
</head>
<body class="procedimientos">
    <form id="form1" runat="server">

        <header class="encabezado">
            <h1>Procedimientos Almacenados</h1>
            <p>Administra las entidades del sistema: insertar, buscar y actualizar registros</p>
        </header>

        <div class="leyenda">
            <span><span class="tag tag-insertar">Insertar</span> Crear registros</span>
            <span><span class="tag tag-buscar">Buscar</span> Consultar registros</span>
            <span><span class="tag tag-actualizar">Actualizar</span> Modificar registros</span>
        </div>

        <main class="contenedor">
            <div class="grid">

                <section class="tarjeta">
                    <h2 class="tarjeta-titulo"><span class="numero">1</span> Estado </h2>
                    <div class="acciones">
                        <asp:HyperLink ID="HyperLink2" runat="server" CssClass="accion" NavigateUrl="~/Procedimiento1InsertarEstado.aspx"><span class="tag tag-insertar">Insertar</span> Estado</asp:HyperLink>
                        <asp:HyperLink ID="HyperLink3" runat="server" CssClass="accion" NavigateUrl="~/Procedimiento2BuscarEstado.aspx"><span class="tag tag-buscar">Buscar</span> Estado</asp:HyperLink>
                        <asp:HyperLink ID="HyperLink4" runat="server" CssClass="accion" NavigateUrl="~/Procedimiento3ActualizarEstado.aspx"><span class="tag tag-actualizar">Actualizar</span> Estado</asp:HyperLink>
                    </div>
                </section>

                <section class="tarjeta">
                    <h2 class="tarjeta-titulo"><span class="numero">2</span> Ciudad</h2>
                    <div class="acciones">
                        <asp:HyperLink ID="HyperLink6" runat="server" CssClass="accion" NavigateUrl="~/Procedimiento4InsertarCiudad.aspx"><span class="tag tag-insertar">Insertar (DropDownList)</span> Ciudad</asp:HyperLink>
                        <asp:HyperLink ID="HyperLink7" runat="server" CssClass="accion" NavigateUrl="~/Procedimiento5BuscarCiudad.aspx"><span class="tag tag-buscar">Buscar</span> Ciudad</asp:HyperLink>
                        <asp:HyperLink ID="HyperLink8" runat="server" CssClass="accion" NavigateUrl="~/Procedimiento6ActualizarCiudad.aspx"><span class="tag tag-actualizar">Actualizar (DropDownList)</span> Ciudad</asp:HyperLink>
                    </div>
                </section>

                <section class="tarjeta">
                    <h2 class="tarjeta-titulo"><span class="numero">3</span> Giro</h2>
                    <div class="acciones">
                        <asp:HyperLink ID="HyperLink9" runat="server" CssClass="accion" NavigateUrl="~/Procedimiento7InsertarGiro.aspx"><span class="tag tag-insertar">Insertar</span> Giro</asp:HyperLink>
                        <asp:HyperLink ID="HyperLink10" runat="server" CssClass="accion" NavigateUrl="~/Procedimiento8BuscarGiro.aspx"><span class="tag tag-buscar">Buscar</span> Giro</asp:HyperLink>
                        <asp:HyperLink ID="HyperLink11" runat="server" CssClass="accion" NavigateUrl="~/Procedimiento9ActualizarGiro.aspx"><span class="tag tag-actualizar">Actualizar</span> Giro</asp:HyperLink>
                    </div>
                </section>

                <section class="tarjeta">
                    <h2 class="tarjeta-titulo"><span class="numero">4</span> Empresa</h2>
                    <div class="acciones">
                        <asp:HyperLink ID="HyperLink12" runat="server" CssClass="accion" NavigateUrl="~/Procedimiento10InsertarEmpresa.aspx"><span class="tag tag-insertar">Insertar (DropDownList)</span> Empresa</asp:HyperLink>
                        <asp:HyperLink ID="HyperLink13" runat="server" CssClass="accion" NavigateUrl="~/Procedimiento11BuscarEmpresa.aspx"><span class="tag tag-buscar">Buscar</span> Empresa</asp:HyperLink>
                        <asp:HyperLink ID="HyperLink14" runat="server" CssClass="accion" NavigateUrl="~/Procedimiento12ActualizarEmpresa.aspx"><span class="tag tag-actualizar">Actualizar (DropDownList)</span> Empresa</asp:HyperLink>
                    </div>
                </section>

                <section class="tarjeta">
                    <h2 class="tarjeta-titulo"><span class="numero">5</span> Cliente</h2>
                    <div class="acciones">
                        <asp:HyperLink ID="HyperLink15" runat="server" CssClass="accion" NavigateUrl="~/Procedimiento13InsertarCliente.aspx"><span class="tag tag-insertar">Insertar (DropDownList)</span> Cliente</asp:HyperLink>
                        <asp:HyperLink ID="HyperLink16" runat="server" CssClass="accion" NavigateUrl="~/Procedimiento14BuscarCliente.aspx"><span class="tag tag-buscar">Buscar</span> Cliente</asp:HyperLink>
                        <asp:HyperLink ID="HyperLink17" runat="server" CssClass="accion" NavigateUrl="~/Procedimiento15ActualizarCliente.aspx"><span class="tag tag-actualizar">Actualizar (DropDownList)</span> Cliente</asp:HyperLink>
                    </div>
                </section>

                <section class="tarjeta">
                    <h2 class="tarjeta-titulo"><span class="numero">6</span> País</h2>
                    <div class="acciones">
                        <asp:HyperLink ID="HyperLink18" runat="server" CssClass="accion" NavigateUrl="~/Procedimiento16InsertarPais.aspx"><span class="tag tag-insertar">Insertar</span> País</asp:HyperLink>
                        <asp:HyperLink ID="HyperLink19" runat="server" CssClass="accion" NavigateUrl="~/Procedimiento17BuscarPais.aspx"><span class="tag tag-buscar">Buscar</span> País</asp:HyperLink>
                        <asp:HyperLink ID="HyperLink20" runat="server" CssClass="accion" NavigateUrl="~/Procedimiento18ActualizarPais.aspx"><span class="tag tag-actualizar">Actualizar</span> País</asp:HyperLink>
                    </div>
                </section>

                <section class="tarjeta">
                    <h2 class="tarjeta-titulo"><span class="numero">7</span> Proveedor</h2>
                    <div class="acciones">
                        <asp:HyperLink ID="HyperLink21" runat="server" CssClass="accion" NavigateUrl="~/Procedimiento19InsertarProveedor.aspx"><span class="tag tag-insertar">Insertar (DropDownList)</span> Proveedor</asp:HyperLink>
                        <asp:HyperLink ID="HyperLink22" runat="server" CssClass="accion" NavigateUrl="~/Procedimiento20BuscarProveedor.aspx"><span class="tag tag-buscar">Buscar</span> Proveedor</asp:HyperLink>
                        <asp:HyperLink ID="HyperLink23" runat="server" CssClass="accion" NavigateUrl="~/Procedimiento21ActuallizarProveeedor.aspx"><span class="tag tag-actualizar">Actualizar (DropDownList)</span> Proveedor</asp:HyperLink>
                    </div>
                </section>

                <section class="tarjeta">
                    <h2 class="tarjeta-titulo"><span class="numero">8</span> Categoría</h2>
                    <div class="acciones">
                        <asp:HyperLink ID="HyperLink24" runat="server" CssClass="accion" NavigateUrl="~/Procedimiento22InsertarCategoria.aspx"><span class="tag tag-insertar">Insertar</span> Categoría</asp:HyperLink>
                        <asp:HyperLink ID="HyperLink25" runat="server" CssClass="accion" NavigateUrl="~/Procedimiento23BuscarCategoria.aspx"><span class="tag tag-buscar">Buscar</span> Categoría</asp:HyperLink>
                        <asp:HyperLink ID="HyperLink26" runat="server" CssClass="accion" NavigateUrl="~/Procedimiento24ActualizarCategoria.aspx"><span class="tag tag-actualizar">Actualizar</span> Categoría</asp:HyperLink>
                    </div>
                </section>

                <section class="tarjeta">
                    <h2 class="tarjeta-titulo"><span class="numero">9</span> Producto</h2>
                    <div class="acciones">
                        <asp:HyperLink ID="HyperLink27" runat="server" CssClass="accion" NavigateUrl="~/Procedimiento25InsertarProducto.aspx"><span class="tag tag-insertar">Insertar (DropDownList)</span> Producto</asp:HyperLink>
                        <asp:HyperLink ID="HyperLink28" runat="server" CssClass="accion" NavigateUrl="~/Procedimiento26BuscarProducto.aspx"><span class="tag tag-buscar">Buscar</span> Producto</asp:HyperLink>
                        <asp:HyperLink ID="HyperLink29" runat="server" CssClass="accion" NavigateUrl="~/Procedimiento27ActualizarProducto.aspx"><span class="tag tag-actualizar">Actualizar (DropDownList)</span> Producto</asp:HyperLink>
                    </div>
                </section>

                <section class="tarjeta">
                    <h2 class="tarjeta-titulo"><span class="numero">10</span> Plan de Suscripción</h2>
                    <div class="acciones">
                        <asp:HyperLink ID="HyperLink30" runat="server" CssClass="accion" NavigateUrl="~/Procedimiento28InsertarPlanSuscripcion.aspx"><span class="tag tag-insertar">Insertar</span> Plan de Suscripción</asp:HyperLink>
                        <asp:HyperLink ID="HyperLink31" runat="server" CssClass="accion" NavigateUrl="~/Procedimiento29BuscarPlanSuscripcion.aspx"><span class="tag tag-buscar">Buscar</span> Plan de Suscripción</asp:HyperLink>
                        <asp:HyperLink ID="HyperLink32" runat="server" CssClass="accion" NavigateUrl="~/Procedimiento30ActualizarPlanSuscripcion.aspx"><span class="tag tag-actualizar">Actualizar</span> Plan de Suscripción</asp:HyperLink>
                    </div>
                </section>

                <section class="tarjeta">
                    <h2 class="tarjeta-titulo"><span class="numero">11</span> Método de Pago</h2>
                    <div class="acciones">
                        <asp:HyperLink ID="HyperLink33" runat="server" CssClass="accion" NavigateUrl="~/Procedimiento31InsertarMetodoPago.aspx"><span class="tag tag-insertar">Insertar</span> Método de Pago</asp:HyperLink>
                        <asp:HyperLink ID="HyperLink34" runat="server" CssClass="accion" NavigateUrl="~/Procedimiento32BuscarMetodoPago.aspx"><span class="tag tag-buscar">Buscar</span> Método de Pago</asp:HyperLink>
                        <asp:HyperLink ID="HyperLink35" runat="server" CssClass="accion" NavigateUrl="~/Procedimiento33ActualizarMetodoPago.aspx"><span class="tag tag-actualizar">Actualizar</span> Método de Pago</asp:HyperLink>
                    </div>
                </section>

                <section class="tarjeta">
                    <h2 class="tarjeta-titulo"><span class="numero">12</span> Departamento</h2>
                    <div class="acciones">
                        <asp:HyperLink ID="HyperLink36" runat="server" CssClass="accion" NavigateUrl="~/Procedimiento34InsertarDepartamento.aspx"><span class="tag tag-insertar">Insertar</span> Departamento</asp:HyperLink>
                        <asp:HyperLink ID="HyperLink37" runat="server" CssClass="accion" NavigateUrl="~/Procedimiento35BuscarDepartamento.aspx"><span class="tag tag-buscar">Buscar</span> Departamento</asp:HyperLink>
                        <asp:HyperLink ID="HyperLink38" runat="server" CssClass="accion" NavigateUrl="~/Procedimiento36ActualizarDepartamento.aspx"><span class="tag tag-actualizar">Actualizar</span> Departamento</asp:HyperLink>
                    </div>
                </section>

                <section class="tarjeta">
                    <h2 class="tarjeta-titulo"><span class="numero">13</span> Sucursal</h2>
                    <div class="acciones">
                        <asp:HyperLink ID="HyperLink39" runat="server" CssClass="accion" NavigateUrl="~/Procedimiento37InsertarSucursal.aspx"><span class="tag tag-insertar">Insertar (DropDownList)</span> Sucursal</asp:HyperLink>
                        <asp:HyperLink ID="HyperLink40" runat="server" CssClass="accion" NavigateUrl="~/Procedimiento38BuscarSucursal.aspx"><span class="tag tag-buscar">Buscar</span> Sucursal</asp:HyperLink>
                        <asp:HyperLink ID="HyperLink41" runat="server" CssClass="accion" NavigateUrl="~/Procedimiento39ActualizarSucursal.aspx"><span class="tag tag-actualizar">Actualizar (DropDownList)</span> Sucursal</asp:HyperLink>
                    </div>
                </section>

                <section class="tarjeta">
                    <h2 class="tarjeta-titulo"><span class="numero">14</span> Vendedor</h2>
                    <div class="acciones">
                        <asp:HyperLink ID="HyperLink42" runat="server" CssClass="accion" NavigateUrl="~/Procedimiento40InsertarVendedor.aspx"><span class="tag tag-insertar">Insertar (DropDownList)</span> Vendedor</asp:HyperLink>
                        <asp:HyperLink ID="HyperLink43" runat="server" CssClass="accion" NavigateUrl="~/Procedimiento41BuscarVendedor.aspx"><span class="tag tag-buscar">Buscar</span> Vendedor</asp:HyperLink>
                        <asp:HyperLink ID="HyperLink44" runat="server" CssClass="accion" NavigateUrl="~/Procedimiento42ActualizarVendedor.aspx"><span class="tag tag-actualizar">Actualizar (DropDownList)</span> Vendedor</asp:HyperLink>
                    </div>
                </section>

                <section class="tarjeta">
                    <h2 class="tarjeta-titulo"><span class="numero">15</span> Venta</h2>
                    <div class="acciones">
                        <asp:HyperLink ID="HyperLink45" runat="server" CssClass="accion" NavigateUrl="~/Procedimiento43InsertarVenta.aspx"><span class="tag tag-insertar">Insertar (Calendar, DropDownList)</span> Venta</asp:HyperLink>
                        <asp:HyperLink ID="HyperLink46" runat="server" CssClass="accion" NavigateUrl="~/Procedimiento44BuscarVenta.aspx"><span class="tag tag-buscar">Buscar</span> Venta</asp:HyperLink>
                        <asp:HyperLink ID="HyperLink47" runat="server" CssClass="accion" NavigateUrl="~/Procedimiento45ActualizarVenta.aspx"><span class="tag tag-actualizar">Actualizar (Calendar, DropDownList)</span> Venta</asp:HyperLink>
                    </div>
                </section>

                <section class="tarjeta">
                    <h2 class="tarjeta-titulo"><span class="numero">16</span> Detalle de Venta</h2>
                    <div class="acciones">
                        <asp:HyperLink ID="HyperLink48" runat="server" CssClass="accion" NavigateUrl="~/Procedimiento46InsertarDetalleVenta.aspx"><span class="tag tag-insertar">Insertar (DropDownList)</span> Detalle de Venta</asp:HyperLink>
                        <asp:HyperLink ID="HyperLink49" runat="server" CssClass="accion" NavigateUrl="~/Procedimiento47BuscarDetalleVenta.aspx"><span class="tag tag-buscar">Buscar </span> Detalle de Venta</asp:HyperLink>
                        <asp:HyperLink ID="HyperLink50" runat="server" CssClass="accion" NavigateUrl="~/Procedimiento48ActualizarDetalleVenta.aspx"><span class="tag tag-actualizar">Actualizar (DropDownList)</span> Detalle de Venta</asp:HyperLink>
                    </div>
                </section>

            </div>

            <div class="pie">
                <asp:HyperLink ID="HyperLink5" runat="server" CssClass="regresar" NavigateUrl="~/PaginaPrincipal.aspx">← Regresar</asp:HyperLink>
            </div>
        </main>

    </form>
</body>
</html>