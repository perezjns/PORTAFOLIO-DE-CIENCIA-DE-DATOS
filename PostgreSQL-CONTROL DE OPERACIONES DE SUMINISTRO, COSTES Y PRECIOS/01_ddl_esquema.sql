create table plantas_origen (
	id_planta int generated always as identity primary key,
	nombre varchar(100) not null,
	region varchar(80) not null,
	capacidad_diaria int not null check (capacidad_diaria > 0)
);

create table clientes_industriales (
	id_cliente int generated always as identity primary key,
	razon_social varchar(150) not null,
	sector varchar(50) not null,
	ciudad varchar(80) not null,
	activo boolean not null default true
);

create table catalogo_productos (
	id_producto int generated always as identity primary key,
	sku varchar(40) not null unique,
	nombre varchar(120) not null,
	categoria varchar(60) not null,
	coste_unitario numeric(10, 2) not null check (coste_unitario >= 0),
	precio_base numeric(10, 2) not null check (precio_base >= 0)
);

create table envios (
	id_envio int generated always as identity primary key,
	id_cliente int not null references clientes_industriales (id_cliente),
	id_planta int not null references plantas_origen (id_planta),
	fecha_pedido date not null,
	fecha_entrega_estimada date not null,
	fecha_entrega_real date,
	transportista varchar(80) not null,
	constraint chk_fechas_envio check (fecha_entrega_estimada >= fecha_pedido)
);

create table detalle_envios (
	id_detalle int generated always as identity primary key,
	id_envio int not null references envios (id_envio),
	id_producto int not null references catalogo_productos (id_producto),
	cantidad_pedida int not null check (cantidad_pedida > 0),
	cantidad_entregada int not null check (cantidad_entregada >= 0),
	descuento_aplicado numeric(4, 2) not null default 0 check (descuento_aplicado between 0 and 0.50)
);