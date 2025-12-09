- ============================================
--   CREACIÓN DE TABLAS - TAQUERÍA "LOS HERMANOS VALDEZ"
-- ============================================

-- Tabla: Cliente
CREATE TABLE IF NOT EXISTS Cliente (
    ID_Cliente INTEGER PRIMARY KEY AUTOINCREMENT,
    Nombre TEXT NOT NULL,
    Telefono TEXT,
    Correo TEXT,
    Direccion TEXT
);

-- Tabla: Producto
CREATE TABLE IF NOT EXISTS Producto (
    ID_Producto INTEGER PRIMARY KEY AUTOINCREMENT,
    Nombre TEXT NOT NULL,
    Tipo TEXT NOT NULL,
    Precio REAL NOT NULL,
    Disponibilidad INTEGER NOT NULL
);

-- Tabla: Pedido
CREATE TABLE IF NOT EXISTS Pedido (
    ID_Pedido INTEGER PRIMARY KEY AUTOINCREMENT,
    Fecha TEXT NOT NULL,
    Hora TEXT NOT NULL,
    Total REAL NOT NULL,
    Metodo_Pago TEXT NOT NULL,
    ID_Cliente INTEGER,
    FOREIGN KEY (ID_Cliente) REFERENCES Cliente(ID_Cliente)
);

-- Tabla: Inventario
CREATE TABLE IF NOT EXISTS Inventario (
    ID_Inventario INTEGER PRIMARY KEY AUTOINCREMENT,
    ID_Producto INTEGER NOT NULL,
    Cantidad_Disponible REAL NOT NULL,
    Unidad_Medida TEXT NOT NULL,
    Ultima_Actualizacion TEXT NOT NULL,
    FOREIGN KEY (ID_Producto) REFERENCES Producto(ID_Producto)
);

-- Tabla: Empleado
CREATE TABLE IF NOT EXISTS Empleado (
    ID_Empleado INTEGER PRIMARY KEY AUTOINCREMENT,
    Nombre TEXT NOT NULL,
    Puesto TEXT NOT NULL,
    Turno TEXT NOT NULL,
    Telefono TEXT
);

-- Tabla: Evento
CREATE TABLE IF NOT EXISTS Evento (
    ID_Evento INTEGER PRIMARY KEY AUTOINCREMENT,
    ID_Cliente INTEGER NOT NULL,
    Fecha TEXT NOT NULL,
    Tipo_Evento TEXT NOT NULL,
    Cantidad_Invitados INTEGER NOT NULL,
    FOREIGN KEY (ID_Cliente) REFERENCES Cliente(ID_Cliente)
);

-- ============================================
--  VERIFICACIÓN DE TABLAS
-- ============================================

SELECT name FROM sqlite_master WHERE type = 'table';

PRAGMA table_info(Cliente);
PRAGMA table_info(Producto);
PRAGMA table_info(Pedido);
PRAGMA table_info(Inventario);
PRAGMA table_info(Empleado);
PRAGMA table_info(Evento);

-- ============================================
--  INSERCIONES DE PRUEBA (Taquería Los Hermanos VALDEZ)
-- ============================================

-- Clientes completamente nuevos
INSERT INTO Cliente (Nombre, Telefono, Correo, Direccion)
VALUES 
('Miguel Ángel Rentería', '6642219034', 'miguel.rent@gmail.com', 'Col. Arboledas, Guadalajara'),
('Sofía Beltrán Ruiz', '6647721189', 'sofibeltran@outlook.com', 'Fracc. Loma Dorada, León'),
('Héctor Iván Aguilar', '6649912278', 'hector.ag@correo.com', 'Centro, Tepic');

-- Productos rediseñados
INSERT INTO Producto (Nombre, Tipo, Precio, Disponibilidad)
VALUES 
('Taco de Suadero', 'taco', 18, 1),
('Taco de Birria', 'taco', 20, 1),
('Taco de Champiñones', 'taco', 16, 1),
('Agua de Limón con Chía', 'bebida', 15, 1),
('Refresco Pepsi', 'bebida', 19, 1);

-- Inventario actualizado
INSERT INTO Inventario (ID_Producto, Cantidad_Disponible, Unidad_Medida, Ultima_Actualizacion)
VALUES 
(1, 210, 'piezas', DATE('now')),
(2, 170, 'piezas', DATE('now')),
(3, 145, 'piezas', DATE('now')),
(4, 18, 'litros', DATE('now')),
(5, 28, 'piezas', DATE('now'));

-- Empleados nuevos
INSERT INTO Empleado (Nombre, Puesto, Turno, Telefono)
VALUES 
('Fernando Vega Castillo', 'Taquero', 'Matutino', '6648834501'),
('Jesús Adrián Vega', 'Taquero', 'Nocturno', '6645593321'),
('Laura Estefanía Robles', 'Cajera', 'Vespertino', '6643412299');

-- Eventos a domicilio
INSERT INTO Evento (ID_Cliente, Fecha, Tipo_Evento, Cantidad_Invitados)
VALUES 
(1, '2026-01-10', 'Taquiza de Cumpleaños', 40),
(2, '2026-01-21', 'Evento Escolar', 120);

-- Pedido de ejemplo
INSERT INTO Pedido (Fecha, Hora, Total, Metodo_Pago, ID_Cliente)
VALUES (DATE('now'), TIME('now'), 245, 'Efectivo', 2);

-- Verificación final
SELECT * FROM Cliente;
SELECT * FROM Producto;
SELECT * FROM Inventario;
SELECT * FROM Empleado;
SELECT * FROM Evento;
SELECT * FROM Pedido;