USE BD_JUVATEK
GO

/*3. 1. Insertar y/o actualizar, eliminar (Explique en que momento se
puede realizar inserciones y borrados teniendo en cuenta la
integridad referencial, es decir, las relaciones, las claves primarias
y foráneas)*/

CREATE PROC InsertandUpdateCliente(
@idCliente int,
@Nombre varchar(50),
@Apellido varchar(50),
@Telefono int,
@Direccion varchar(60),
@correo varchar(60)
)
AS
BEGIN
	IF EXISTS(Select Id_Cliente from Cliente where Id_Cliente=@idCliente )

		update Cliente
		set Nombre=@Nombre,
		Apellido=@Apellido,
		Telefono=@Telefono,
		Direccion=@Direccion,
		Email=@correo
		where Id_Cliente=@idCliente

	ELSE
	INSERT INTO Cliente VALUES (@Nombre, @Apellido,@Telefono,@Direccion, @correo)
End
GO

SELECT * FROM Cliente

execute InsertandUpdateCliente 9,'catalina', 'OSORIO',38475838,'calle 31 sur #22-31 br', 'cata4635@gmail.com'

CREATE PROC deleteCliente(
@idCliente int
)
AS
BEGIN
		
		DELETE FROM Cliente 
		WHERE Id_Cliente=@idCliente AND  NOT EXISTS(select * from Pedido P where Cliente.Id_Cliente= P.id_Cliente) 
		

END
GO

SELECT * FROM Cliente
select * from Pedido
select* from Factura
execute deleteCliente 9

--Negocio

CREATE PROC insertandUpdateNegocio(
	@idNegocio int,
	@nombre varchar(50),
	@telefono varchar(30),
	@direccion varchar(60),
	@correo varchar(50)

)
AS
BEGIN
	if exists(select Id_Negocio from Negocio where Id_Negocio=@idNegocio)

	update Negocio
	set Nombre=@nombre,
	Telefono=@telefono,
	Direccion=@direccion,
	Email=@correo
	where Id_Negocio=@idNegocio
	else
	INSERT INTO Negocio VALUES(@nombre,@telefono,@direccion,@correo)

END
GO
EXECUTE insertandUpdateNegocio  3,' naranja',33312234444,'calle 3 #1-2', 'avonempresa@avon.com.co'

select * from Negocio


CREATE PROC deleteNegocio(
	@idNegocio INT
)
AS
BEGIN
	
	DELETE FROM Negocio
	WHERE Id_Negocio=@idNegocio AND  NOT exists(SELECT * FROM Empleado E WHERE  E.id_Negocio= Negocio.Id_Negocio) 
	AND  NOT exists(SELECT * FROM Inventario I WHERE I.id_Negocio=Negocio.Id_Negocio)
END 
GO

select * from Negocio
select * from Empleado
select * from Inventario

execute deleteNegocio 4

--Empleado

CREATE PROC insertandUpdateEmpleado(
	@idEmpleado int,
	@nombre varchar(50),
    @apellido varchar(50),
    @telefono int,
    @direccion varchar(60),
    @cargo varchar(50),
    @idNegocio int,
    @email varchar(50)

)
AS
BEGIN
	if exists(select Id_Empleado from Empleado where Id_Empleado=@idEmpleado)
		update Empleado
		set Nombre=@nombre,
		Apellido=@apellido,
		Telefono=@telefono,
		Direccion=@direccion,
		Email=@email,
		Cargo=@cargo,
		id_Negocio=@idNegocio
		where Id_Empleado=@idEmpleado
	else
	INSERT INTO Empleado VALUES  (@nombre, @apellido, @telefono, @direccion, @email, @cargo, @idNegocio)
END 
GO
select * from Negocio
select * from Empleado
EXECUTE insertandUpdateEmpleado 6,'Carla','Gutierres',3333333,'Calle 3 a sur #2-1','Vendedor',2,'carla456@hotmail.com'


CREATE PROC deleteEmpleado(
	@idEmpleado INT
)
AS
BEGIN
	DELETE FROM Empleado
	WHERE Id_Empleado=@idEmpleado AND Cargo='Vendedor'
	and Id_Empleado not in(select id_Empleado from Pedido)
	
END
GO

select * from Empleado
select * from Pedido
execute deleteEmpleado 7

--Pedido

CREATE PROC insertANDupdatePedido(
	@Idpedido int,
	@idcliente int,
	@idempleado int,
	@fecha date,
	@hora time,
	@estado varchar(40),
	@cantidad int,
	@monto decimal(20, 0),
	@metodoPago varchar(40)

)
AS
BEGIN

	IF EXISTS(Select Id_Pedido from Pedido where Id_Pedido=@Idpedido)

		update Pedido
		set id_Cliente=@idcliente,
		id_Empleado=@idempleado,
		Fecha=@fecha,
		Hora = @hora,
		Estado=@estado,
		Cantidad=@cantidad,
		Monto=@monto,
		Metodo_Pago=@metodoPago
		where Id_Pedido=@Idpedido

	ELSE
		INSERT INTO Pedido VALUES(@idcliente,@idempleado,@fecha,@hora,@estado,@cantidad,@monto,@metodoPago)
END
GO

SELECT * FROM Pedido
SELECT * FROM Cliente
SELECT * FROM Empleado
EXECUTE insertANDupdatePedido 11,2,2,'2025-12-30','15:50','Cancelado',5,30000,'Tarjeta'




CREATE PROC deletePedido(
	@idPedido int

)
AS
BEGIN
	DELETE FROM Factura
   WHERE Id_Pedido = @idPedido;

	DELETE FROM Pedido
	where Id_Pedido=@idPedido
	and Estado='Cancelado'
END
GO
SELECT * FROM Pedido
SELECT * FROM Factura
execute deletePedido 12

CREATE PROC InsertUpdateCategoria(
	@idCategoria int,
	@nombre varchar(50)
)
as
begin
	if exists(select Id_Categoria from Categoria where Id_Categoria=@idCategoria)
		update Categoria
		set Nombre=@nombre
		where Id_Categoria=@idCategoria
	else
		insert into Categoria values(@nombre)
end
go

select*from Categoria
execute InsertUpdateCategoria 4,'Joyas'

CREATE PROC deleteCategoria(
	@idcategoria int

)
as
begin
	delete from Categoria
	where Id_Categoria=@idcategoria and @idcategoria not in(select id_Categoria from Producto) 
end
go

select * from Producto

select * from Categoria
execute deleteCategoria 6

CREATE PROC insertupdateProducto(
    @idProducto INT,
    @nombre VARCHAR(50),
    @descripcion VARCHAR(100),
    @precio DECIMAL(10,2),
    @idCategoria INT
)
AS
BEGIN
    IF EXISTS (SELECT Id_Producto FROM Producto WHERE id_Producto = @idProducto)
        UPDATE Producto
        SET Nombre = @nombre,
            Descripcion = @descripcion,
            Precio = @precio,
            id_Categoria = @idCategoria
        WHERE id_Producto = @idProducto;
    ELSE
        INSERT INTO Producto (Nombre, Descripcion, Precio, id_Categoria)
        VALUES (@nombre, @descripcion, @precio, @idCategoria);
END
GO

select * from Categoria
select * from Producto
EXEC insertupdateProducto 10, 'Puma', 'Versión mejorada', 18000, 3;

CREATE PROC deleteProducto(
	@idProducto int
)AS
BEGIN
    DELETE FROM Producto
    WHERE id_Producto = @idProducto
      AND id_Producto NOT IN (SELECT id_Producto FROM Detalle_Pedido)
      AND id_Producto NOT IN (SELECT id_Producto FROM Detalle_Inventario);
END
GO
select * from Producto
execute deleteProducto 10


CREATE PROC insertupdateInventario(
    @idInventario INT,
    @stockActual INT,
    @stockMinimo INT,
    @precioCompra DECIMAL(10,2),
    @precioVenta DECIMAL(10,2),
    @fechaCreacion DATE,
    @fechaModificacion DATE,
    @idNegocio INT
)
AS
BEGIN
    IF EXISTS (SELECT 1 FROM Inventario WHERE id_Inventario = @idInventario)
      update Inventario
        SET Stock_Actual = @stockActual,
            Stock_Minimo = @stockMinimo,
            Precio_compra = @precioCompra,
            Precio_venta = @precioVenta,
            Fecha_creacion = @fechaCreacion,
            Fecha_Modificacion = @fechaModificacion,
            id_Negocio = @idNegocio
        WHERE id_Inventario = @idInventario;
    ELSE
        INSERT INTO Inventario VALUES (@stockActual, @stockMinimo, @precioCompra, @precioVenta, @fechaCreacion, @fechaModificacion, @idNegocio)
END
GO
select * from Inventario
select * from Detalle_Inventario

execute insertupdateInventario 9,20,10,60000,62000,'2023-11-01','2023-11-24',1

CREATE PROC deleteInventario(
@idInventario INT
)
AS
BEGIN
    DELETE FROM Inventario
    WHERE id_Inventario = @idInventario
      AND id_Inventario NOT IN (SELECT id_Inventario FROM Detalle_Inventario);
END
GO

select * from Inventario
select * from Detalle_Inventario

execute deleteInventario 10

/*2. Una consulta con inner join y otra tipo resumen (group by y having)
y
3. Consultas con varias tablas mínimo 2 (inner join) y de resumen
estás también con mínimo dos tablas (group by y having) deben
tener su respectivo enunciado
*/
--Listar los empleados y los pedidos que han gestionado, 
--mostrando el nombre del cliente, la fecha y el estado del pedido.
CREATE PROC Consultar_Pedidos_Por_Empleado
as
begin
	SELECT E.Id_Empleado, E.Nombre+' '+E.Apellido Empleado, E.Cargo,
	P.Id_Pedido, C.Id_Cliente, C.Nombre+' '+C.Apellido Cliente, P.Fecha, P.Estado
	FROM Empleado E
	INNER JOIN Pedido P ON P.id_Empleado=E.Id_Empleado
	INNER JOIN Cliente C ON P.id_Cliente=C.Id_Cliente
	order by E.Id_Empleado asc
end
go

execute Consultar_Pedidos_Por_Empleado
--Calcular el número de productos distintos vendidos por cada empleado y
--mostrar únicamente los empleados que hayan vendido más de 2 productos diferentes.
CREATE PROC Cantidad_ProductosDistintos_Vendidos
as
begin
	SELECT E.Id_Empleado, E.Nombre+' '+E.Apellido Empleado, COUNT(DISTINCT DP.id_Producto) 'Productos distintis vendidos'
	FROM Empleado E
	INNER JOIN Pedido P on P.id_Empleado=E.Id_Empleado
	INNER JOIN Detalle_Pedido DP ON P.Id_Pedido=DP.id_Pedido
	group by E.Id_Empleado, E.Nombre+' '+E.Apellido
	HAVING COUNT(DISTINCT DP.id_Producto)>2

end
go

SELECT * FROM Empleado
SELECT * FROM Pedido
SELECT * FROM Detalle_Pedido
execute Cantidad_ProductosDistintos_Vendidos
/*4.Realizar un procedimiento almacenado, que tenga parámetros, que busque un
elemento en una tabla, si lo encuentra que lo devuelva, sino lo encuentre que
devuelva un mensaje indicándolo, el stored procedure debe tener consultas de
mas de una tabla y el procedimiento debe tener explicado en un comentario que
es lo que hace*/

--Consultar un pedido por su Id; si existe, mostrar la fecha, el estado, la cantidad, monto, 
--que empleado lo gestiono y su cargo, el cliente y los productos asociados; 
--si no existe, devolver un mensaje indicando que el pedido no existe en la base de datos.

/*El procedimiento sirve para verificar si un pedido existe o no en la base de datos.
--Primero toma el dato de entrada y lo almacena en @idPedido, despues con un if verifica si ese id existe en la tabla
Pedido si existe que me selecione el id y una vez confirmado dentro de la consulta selecciona los datos del pedido como
el id, la fecha, el estado, la cantida y el monto; despues se hace un inner join a las tablas Empleado, Cliente,
Detalle_Pedido y Producto para mostrar el id y el nombre del cliente, el id, nombre y cargo del empleado que lo gestiono
y el nombre del producto que el cliente solicito;
si en caso de que el id del pedido no coincida se le mostrara un mensaje indicando que no se encuentra en la base de datos
*/
CREATE PROC Consultar_Pedido(
	@idPedido int
)
as
begin 
	if exists(SELECT Id_Pedido FROM Pedido where Id_Pedido=@idPedido)
		
		select P.Id_Pedido, P.Fecha, C.Id_Cliente, C.Nombre+' '+C.Apellido Cliente, 
		E.Id_Empleado, E.Nombre+' '+E.Apellido Empleado,
		E.Cargo, PR.Nombre Producto, P.Cantidad,P.Monto, P.Estado
		from Pedido P
		INNER JOIN Empleado E ON P.id_Empleado= E.Id_Empleado
		INNER JOIN Cliente C ON P.id_Cliente= C.Id_Cliente
		INNER JOIN Detalle_Pedido DP ON P.Id_Pedido= DP.id_Pedido
		INNER JOIN Producto PR ON PR.Id_Producto= DP.id_Producto 
		WHERE P.Id_Pedido=@idPedido

	else

		PRINT 'El pedido con id '+ cast(@idPedido AS VARCHAR(9)) + ' no se encuentra en la base de datos'
end
go

select * from Pedido
execute Consultar_Pedido 10

/*5. Construya 2 funciones con parámetros. dentro de la función debe tener
instrucciones sql con mas de una tabla y debe tener en comentarios de lo que hace
la función, la consulta debe realizarse desde 0.*/

--Crear una función que reciba el Id de un empleado y devuelva el monto total de ventas realizadas por ese empleado.
/* En esta funcion recibe el id del empleado luego dentro de la variable @montoTotal va a sumar el monto de cada pedido
en el cual el empleado ha gestionado y retorna ese monto como un entero*/
CREATE FUNCTION Monto_TotalVentas_Empleado(
	@idEmpleado int

)RETURNS int
as
begin
	DECLARE @montoTotal int
	SELECT @montoTotal=(SELECT SUM(P.Monto)
	FROM Pedido P
	INNER JOIN Empleado E ON P.id_Empleado=E.Id_Empleado
	WHERE E.Id_Empleado=@idEmpleado
	)

	RETURN @montoTotal
end
go

SELECT * FROM Empleado
SELECT * FROM Pedido

SELECT DISTINCT E.Id_Empleado, E.Nombre, E.Apellido, dbo.Monto_TotalVentas_Empleado(4) 'Total de ventas realizadas'
FROM Pedido P
INNER JOIN Empleado E ON P.id_Empleado= E.Id_Empleado
WHERE E.Id_Empleado=4

--Construir una función que reciba el Id de un producto y devuelva la cantidad disponible en inventario, 
--junto con el número de veces que ese producto ha sido vendido
/* En esta funcion retornara una tabla donde recibe el id del producto y dentro mostrara el id y nombre del producto, 
como la cantidad que tiene en la tabla inventario, 
luego va a contar por el id del pedido de la tabla intermedia detalle pedido las veces que ese producto fue vendido 
*/
CREATE FUNCTION VentayCantidadProductos(
	@idProducto int
) Returns Table
as
	return(
		SELECT
		P.Id_Producto,P.Nombre, I.Stock_Actual 'Csntidad disponible',
		count(distinct DP.id_Pedido) 'Cantidad de veces vendido'
		FROM Producto P
		INNER JOIN Detalle_Pedido DP ON P.Id_Producto=DP.id_Producto
		INNER JOIN Detalle_Inventario DI ON P.Id_Producto= DI.id_Producto
		INNER JOIN Inventario I ON I.Id_Inventario=DI.id_Inventario
		where P.Id_Producto=@idProducto
		GROUP BY P.Id_Producto,P.Nombre, I.Stock_Actual
	)
	go
select * from Producto
select * from Detalle_Inventario
select * from Inventario
select * from Detalle_Pedido
SELECT * FROM VentayCantidadProductos(6)
/*6. Un trigger y en los comentarios debe indicar que es lo que hace*/

--Crear un trigger en la tabla Pedido que, al actualizar un pedido gestionado por un empleado, 
--registre automáticamente en una tabla de control el identificador del pedido, el empleado responsable y 
--la fecha/hora de la modificación.

/*se crea una tabla de control para tener un reguistro de actualizacion de la Tabla pedido
donde se registrara el id del pedido, el id y nombre del empleado y la fecha en la que se hizo la actualizacion
luego se crea un trigger donde si la persona hace modificaciones  en las columnas permitidad como estado, cantidad etc
se seleccionara el i.Id_Pedido, i.id_Empleado de la tabla interseted, como tambien el nombre y apellido del empleado en 
una sola columna como empleado y la fecha y hora actual; despues se hace otro inner join 
para comparar los datos anteriores con los nuevos sean diferentes, si en caso de que quieran actualizar una columna 
no permitida envie un raiserror y bloquee la accion;

*/
CREATE TABLE ControlPedido(
	IdControlPedido  int identity(1,1) not null,
	idPedidos int not null,
	idempleado int not null,
	nombre varchar(50) not null,
	fecha datetime not null

)
select * from Pedido
CREATE TRIGGER dbo.actualizaPedido on Pedido
for update 
as

	if(update(Estado) or update(Cantidad) or update(Metodo_Pago)) 
	and not(update(id_Cliente) or update(Fecha) or update(Id_Pedido))
begin
	insert into ControlPedido (idPedidos, idempleado, nombre, fecha)
	select i.Id_Pedido, i.id_Empleado,E.Nombre+' '+E.Apellido Empleado,GETDATE()
	from inserted i
	inner join Empleado E on i.id_Empleado= E.Id_Empleado
	inner join deleted d on i.Id_Pedido= d.Id_Pedido
	where (i.Estado<>d.Estado or i.Cantidad<>d.Cantidad or i.Metodo_Pago<>d.Metodo_Pago)
end
	else
	begin
		raiserror('El id del cliente,la fecha y el id del pedido no pueden modificarse. La actualización no se realizó.', 
		10, 1)
		rollback transaction
	end
	
select * from Pedido
select * from Empleado
select * from ControlPedido

update Pedido
set id_Cliente=3
where Id_Pedido= 10