create database BD_JUVATEK
GO

Use BD_JUVATEK

CREATE TABLE Cliente(
	Id_Cliente int primary key identity (1,1),
	Nombre varchar(50) not null,
	Apellido varchar(50) not null,
	Telefono varchar(20) not null,
	Direccion varchar(50) not null,
	Email varchar(40) not null

)

CREATE TABLE Negocio(
	Id_Negocio int primary key identity(1,1),
	Nombre varchar(50) not null,
	Telefono varchar(20) not null,
	Direccion varchar(50) not null,
	Email varchar(40) not null

)

CREATE TABLE Empleado(
	Id_Empleado int primary key identity (1,1),
	Nombre varchar(50) not null,
	Apellido varchar(50) not null,
	Telefono varchar(20) not null,
	Direccion varchar(50) not null,
	Email varchar(40) not null,
	Cargo varchar(60) not null,
	id_Negocio int not null,
	foreign key (id_Negocio) references Negocio(Id_Negocio)

)



CREATE TABLE Inventario(
	Id_Inventario int primary key identity(1,1),
	Stock_Actual int not null,
	Stock_Minimo int not null,
	Precio_compra decimal(10, 2) not null,
	Precio_venta decimal(10, 2) not null,
	Fecha_creacion datetime not null,
	Fecha_Modificacion date not null


)

CREATE TABLE Categoria(
	Id_Categoria int primary key identity(1,1),
	Nombre varchar(50) not null
)

CREATE TABLE Producto(
	Id_Producto int primary key identity(1,1),
	Nombre varchar(50) not null,
	Descripcion varchar(66) not null,
	Precio decimal(10, 2) not null,
	id_Categoria int not null,
	foreign key(id_Categoria) references Categoria(Id_Categoria)

)

CREATE TABLE Detalle_Inventario(
	id_Inventario int not null,
	id_Producto int not null,
	primary key(id_Inventario,id_Producto),
	foreign key (id_Inventario) references Inventario(Id_Inventario),
	foreign key (id_Producto) references Producto(Id_Producto)
)


CREATE TABLE Pedido(
	Id_Pedido int primary key identity(1,1),
	id_Cliente int not null,
	id_Empleado int not null,
	Fecha date not null,
	Hora time not null,
	Estado varchar(66) not null,
	Cantidad int not null,
	Monto decimal(10, 2) not null,
	Metodo_Pago varchar(60) not null,
	foreign key(id_Cliente) references Cliente(Id_Cliente),
	foreign key(id_Empleado) references Empleado(Id_Empleado)


)


CREATE TABLE Detalle_Pedido(
	id_Pedido int not null,
	id_Producto int not null,
	primary key(id_Pedido,id_Producto),
	foreign key (id_Pedido) references Pedido(Id_Pedido),
	foreign key(id_Producto) references Producto(Id_Producto)

)

CREATE TABLE Factura(
	Id_Factura int primary key identity(1,1),
	id_Negocio int not null,
	id_Pedido int not null,
	Iva decimal(10, 2) not null,
	Fecha date not null,
	Hora time not null,
	Monto_total decimal(10, 2) not null,
	Descuento int not null,
	foreign key (id_Negocio) references Negocio(Id_Negocio),
	foreign key (id_Pedido) references Pedido(Id_Pedido)

)




