insert into plantas_origen (nombre, region, capacidad_diaria)
values
	('Planta Norte Galicia', 'Galicia', 1200),
	('Planta Centro Meseta', 'Madrid', 1800),
	('Planta Mediterráneo Levante', 'Valencia', 1500);

insert into clientes_industriales (razon_social, sector, ciudad, activo)
values
	('Transformados Atlánticos S.L.', 'Química y Materiales', 'Vigo', true),
	('Logística y Envases del Sur S.A.', 'Packaging Industrial', 'Sevilla', true),
	('Componentes Mecánicos Iberia S.L.', 'Automoción', 'Valladolid', true),
	('Alimentación Procesada Mediterránea S.A.', 'Agroalimentario', 'Valencia', true),
	('Suministros Construcciones Norte S.L.', 'Construcción', 'A Coruña', false);

insert into catalogo_productos (sku, nombre, categoria, coste_unitario, precio_base)
values
	('MAT-POL-25KG', 'Polímero Técnico Grado A (25 kg)', 'Polímeros', 42.00, 65.00),
	('MAT-SOL-200L', 'Disolvente Industrial Neutro (200 L)', 'Disolventes', 110.00, 165.00),
	('PKG-BOB-01', 'Bobina Film Retráctil Alta Resistencia', 'Packaging', 28.50, 44.00),
	('CMP-VAL-12', 'Válvula de Control Serie 12', 'Componentes', 75.00, 118.00),
	('ADI-EST-10KG', 'Aditivo Estabilizador Térmico (10 kg)', 'Aditivos', 54.00, 82.00);

	insert into envios (
	id_cliente,
	id_planta,
	fecha_pedido,
	fecha_entrega_estimada,
	fecha_entrega_real,
	transportista
)
values
	(1, 1, '2026-09-02', '2026-09-05', '2026-09-05', 'Logística Atlántica Express'),
	(1, 1, '2026-10-10', '2026-10-14', '2026-10-16', 'Logística Atlántica Express'),
	(2, 3, '2026-09-15', '2026-09-19', '2026-09-18', 'TransLevante Industrial'),
	(2, 2, '2026-11-03', '2026-11-07', '2026-11-10', 'Meseta Cargo S.A.'),
	(3, 2, '2026-09-20', '2026-09-23', '2026-09-23', 'Meseta Cargo S.A.'),
	(3, 1, '2026-11-12', '2026-11-16', '2026-11-15', 'Logística Atlántica Express'),
	(4, 3, '2026-10-01', '2026-10-04', '2026-10-07', 'TransLevante Industrial'),
	(4, 3, '2026-11-24', '2026-11-28', null, 'TransLevante Industrial');

insert into detalle_envios (
	id_envio,
	id_producto,
	cantidad_pedida,
	cantidad_entregada,
	descuento_aplicado
)
values
	(1, 1, 100, 100, 0.05),
	(1, 3, 50, 50, 0.00),
	(2, 2, 40, 32, 0.15),
	(2, 5, 60, 60, 0.10),
	(3, 3, 120, 120, 0.05),
	(3, 4, 30, 30, 0.00),
	(4, 4, 45, 35, 0.25),
	(4, 1, 80, 80, 0.15),
	(5, 4, 60, 60, 0.05),
	(5, 2, 25, 25, 0.00),
	(6, 5, 90, 90, 0.10),
	(7, 1, 150, 120, 0.20),
	(7, 3, 70, 70, 0.15),
	(8, 2, 50, 50, 0.05),
	(8, 5, 40, 40, 0.00);