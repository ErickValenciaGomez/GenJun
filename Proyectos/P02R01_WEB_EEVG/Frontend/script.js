// 5. Creamos el módulo y el controlador en JavaScript puro
const app = angular.module('miApp', []);

app.controller('VentaController', function ($scope) {
    $scope.muestraTicket = false;
    $scope.productos = [
        { nombre: "Coca-Cola 600ml", precio: 18.50 },
        { nombre: "Papas Sabritas Originales", precio: 22.00 },
        { nombre: "Pan Dulce Mantecada", precio: 25.00 },
        { nombre: "Agua Purificada 1L", precio: 12.00 },
        { nombre: "Galletas Chokis", precio: 19.50 },
        { nombre: "Jugo de Naranja Valle 1L", precio: 28.00 },
        { nombre: "Leche Entera 1L", precio: 26.50 },
        { nombre: "Café Soluble 200g", precio: 85.00 },
        { nombre: "Azúcar Estándar 1kg", precio: 32.00 },
        { nombre: "Arroz Blanco 1kg", precio: 24.50 },
        { nombre: "Frijol Negro 1kg", precio: 38.00 },
        { nombre: "Aceite de Cocina 800ml", precio: 45.00 },
        { nombre: "Atún en Agua en Lata", precio: 21.50 },
        { nombre: "Pasta Dental 100ml", precio: 35.00 },
        { nombre: "Jabón de Barra de Tocador", precio: 16.00 },
        { nombre: "Chorizo de Cerdo 200g", precio: 42.00 },
        { nombre: "Queso Panela 400g", precio: 68.50 },
        { nombre: "Huevo Blanco (Docena)", precio: 40.00 },
        { nombre: "Detergente en Polvo 1kg", precio: 39.00 },
        { nombre: "Servilletas (Paquete de 100)", precio: 15.50 }
    ];

    $scope.productoSeleccionado = {};

    // Objeto donde se guardarán los datos del formulario
    $scope.venta = {
        cliente: "",
        rfc: "",
        fecha: new Date(),
        detalles: [],
        get total() {
            return this.detalles.reduce(function (acumulador, detalle) {
                const importe = Number(detalle.importe) || 0;
                // Sumamos el importe al acumulador general
                return acumulador + importe;
            }, 0);
        }
    };

    $scope.detalleVentaInicial = {
        producto: {},
        cantidad: "",
        precio: "",
        get importe() { return this.cantidad * this.producto.precio; }
    };

    $scope.detalleVentaNuevo = {};

    $scope.restablecerdetalleVentaNuevo = function () {
        $scope.detalleVentaNuevo = $scope.detalleVentaInicial;
    }

    $scope.restablecerdetalleVentaNuevo();

    $scope.agregarProducto = function () {
        const { producto, cantidad, precio } = $scope.detalleVentaNuevo;
        if (!producto.nombre || isNaN(cantidad) || cantidad <= 0) {
            alert('Por favor, complete todos los campos del producto con valores válidos.');
            return;
        }
        $scope.venta.detalles.push({ ...$scope.detalleVentaNuevo });
        $scope.restablecerdetalleVentaNuevo();
    }

    $scope.eliminarProducto = function ($index) {
        const esConfirmada = confirm("¿Confirma que desea eliminar este producto?");
        if (esConfirmada) {
            $scope.venta.detalles.splice($index, 1);
        }
    }

    $scope.generarTicket = function ($event) {
        $event.preventDefault();
        if ($scope.venta.detalles.length === 0) {
            alert('Debe agregar al menos un producto a la lista para imprmir el ticket');
            return;
        }
        $scope.muestraTicket = true;
    };
});
