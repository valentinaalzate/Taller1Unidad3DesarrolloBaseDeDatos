USE BD_JUVATEK
GO

--REGISTRO DE CLIENTES-----------------------------------------------------------------------------
INSERT INTO Cliente(Nombre, Apellido, Telefono, Email, Direccion) 
values
	('Maria','Soto','3245695','mariasoto@gmail.com','calle 45 # 33-20 c'),
	('Raul','Rodriges','3334632','raulrodriges@hotmail.com','calle 5 A sur # 22-1'),
	('Pedro','Alvarez','32221857','pedroalvarez@gmail.com','calle 50 # 43c-12'),
	('Valeria','Henao','3118765','valeria12@hotmail.com','carrera 60 E # 98-110'),
	('Catalina','Gutierres','3554327','catalinagutierres123@gmail.com','carrera 96 # 50 b-33'),
	('Alex','Muños','3662347','alex34@yahoot.es','calle 4 aa # 99-15'),
	('Victoria','Melano','37756352','victoriamelano156@gmail.com','carrera 1 sur # 165-55');

select * from Cliente

--REGISTRO DE NEGOCIO-----------------------------------------------------------------------------
INSERT INTO Negocio(Nombre,Telefono, Direccion, Email) 
VALUES
	('Vanguardia Moda', '38887462','Calle 34 norte # 2 A-39', 'proveedores@vanguardiamoda.com'),
	 ('ED MODA', '333333', 'CALLE 34 #22C-4','edmoda@hotmail.es')

select * from Negocio


--REGISTRO DE EMPLEADOS-----------------------------------------------------------------------------
INSERT INTO Empleado(Nombre, Apellido, Telefono,Direccion, Email,Cargo, id_Negocio)
VALUES
('Laura', 'Gómez', '3001234567','Calle 10 #25-30', 'lauragomez@gmail.com','Gerente', 1 ),
('Julián', 'Torres', '3053344556', 'Carrera 12 #8-19', 'juliantorres@yahoot.com', 'Vendedor', 1),
('Marcelo', 'Agudelo', '30261624', 'Carrera 12 #8-19', 'marceloagudelo@hotmail.com', 'Vendedor', 1),
('Camila', 'Alvarez', '3221387592', 'Carrera 12 #8-19', 'camilaalvarez@gmail.com', 'Vendedor', 1),
('María', 'Fernández', '3422334455', 'Calle 33 #18-55', 'mariafernandez12@hotmail.com', 'Contador', 1);
select * from Empleado

--REGISTRO DE CATEGORIA-----------------------------------------------------------------------------
INSERT INTO Categoria(Nombre)
VALUES
('Ropa'),
('Accesorios'),
('Calzado');
select * from Categoria

--REGISTRO DE Producto-----------------------------------------------------------------------------
INSERT INTO Producto(Nombre, Descripcion, Precio, id_Categoria)
VALUES
('Camisa Blanca', 'Camisa de algodón manga larga', 75000, 1),
('Pantalón Negro', 'Pantalón formal de tela', 95000, 1),
('Collar Dorado', 'Collar de acero inoxidable dorado', 45000, 2),
('Zapatos Deportivos', 'Zapatos deportivos unisex', 120000, 3),
('Chaqueta de Cuero', 'Chaqueta negra de cuero sintético', 180000, 1),
('Pulsera Plateada', 'Pulsera ajustable de acero inoxidable', 35000, 2),
('Sandalias Verano', 'Sandalias cómodas para dama', 60000, 3);
select * from Producto


--REGISTRO DE INVENTARIO-----------------------------------------------------------------------------
INSERT INTO Inventario(Stock_Actual, Stock_Minimo, Precio_compra, Precio_venta, Fecha_creacion, Fecha_Modificacion)
VALUES
(50, 10, 50000, 75000, '2026-03-01', '2026-03-15'),
(30, 5, 70000, 95000, '2026-03-02', '2026-03-16'),
(20, 3, 30000, 45000, '2026-03-05', '2026-03-17'),
(40, 8, 80000, 120000, '2026-03-06', '2026-03-18'),
(15, 3, 120000, 180000, '2026-03-10', '2026-03-18'),
(25, 5, 20000, 35000, '2026-03-11', '2026-03-18'),
(35, 7, 40000, 60000, '2026-03-12', '2026-03-18');
select * from Inventario

--DETALLE INVENTARIO-----------------------------------------------------------------------------
INSERT INTO Detalle_Inventario(id_Inventario, id_Producto)
VALUES
(1, 1),  
(2, 2), 
(2, 3),  
(3, 4), 
(3, 5),  
(4, 6),  
(1, 7); 
delete from Detalle_Inventario
select * from Detalle_Inventario

--REGISTRO PEDIDO-----------------------------------------------------------------------------
INSERT INTO Pedido(id_Cliente, id_Empleado, Fecha, Hora, Estado, Cantidad, Monto, Metodo_Pago)
VALUES
(1, 2, '2026-03-10', '10:30', 'Entregado', 2, 150000, 'Tarjeta'),   
(2, 3, '2026-12-11', '14:15', 'Pendiente', 1, 95000, 'Efectivo'),   
(3, 4, '2025-06-12', '09:45', 'Entregado', 3, 270000, 'Tarjeta'),   
(4, 2, '2026-03-22', '16:20', 'Cancelado', 1, 45000, 'Efectivo'),  
(5, 5, '2026-11-13', '11:00', 'Entregado', 2, 240000, 'Transferencia'), 
(6, 3, '2026-09-03', '13:40', 'Pendiente', 1, 60000, 'Tarjeta'),   
(7, 4, '2026-10-24', '15:10', 'Entregado', 2, 240000, 'Efectivo'),  
(1, 2, '2026-03-15', '10:00', 'Entregado', 1, 75000, 'Tarjeta'),   
(3, 3, '2026-06-02', '17:25', 'Pendiente', 2, 360000, 'Transferencia'),
(2, 4, '2026-03-16', '12:50', 'Entregado', 1, 35000, 'Efectivo');
select * from Pedido

--Se elimino para el ejercicio del punto 2 con el LEFT JOIN
DELETE FROM Detalle_Pedido
WHERE id_Pedido = 4
DELETE FROM Factura
WHERE id_Pedido = 4
DELETE FROM dbo.Pedido
WHERE id_Empleado =2

--DETALLE PEDIDO-----------------------------------------------------------------------------
INSERT INTO Detalle_Pedido(id_Pedido, id_Producto)
VALUES
(1, 1), 
(2, 2),  
(3, 5),  
(4, 3),  
(5, 4), 
(6, 7),  
(7, 6),  
(8, 1), 
(9, 5),  
(10, 6);

--Se elimino para el ejercicio del punto 2 con el IS NULL
DELETE FROM dbo.Detalle_Pedido
WHERE id_Pedido = 6 AND id_Producto = 7;
SELECT * FROM dbo.Detalle_Pedido;
DELETE FROM Detalle_Pedido
WHERE id_Pedido = 1
--REGUISTRO FACTURA-----------------------------------------------------------------------------
INSERT INTO Factura(id_Negocio, id_Pedido, Iva, Fecha, Hora, Monto_total, Descuento)
VALUES
(1, 1, 19, '2026-03-10', '10:40', 178500, 0),
(1, 2, 3, '2026-12-11', '14:25', 113050, 50),
(1, 3, 5, '2025-06-12', '10:00', 321300, 0),
--(1, 4, 1, '2026-03-22', '16:30', 53550, 5),
(1, 5, 2, '2026-11-13', '11:15', 285600, 0),
(1, 6, 4, '2026-09-03', '13:50', 71400, 10),
(1, 7, 10, '2026-10-24', '15:20', 285600, 0),
(1, 8, 2, '2026-03-15', '10:15', 89250, 0),
--(1, 9, 1, '2026-06-02', '17:40', 428400, 5),
(1, 10, 9, '2026-03-16', '13:00', 41650, 0),
(2,9,5,'2022-12-11', '20:01:00', 1500000, 3);
select * from Factura



