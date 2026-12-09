-- 1B. Resumen de cumplimiento OTIF global y por transportista
with resumen_envio as (
    select
        e.id_envio,
        e.transportista,
        e.fecha_entrega_estimada,
        e.fecha_entrega_real,
        bool_and(d.cantidad_entregada = d.cantidad_pedida) as es_in_full
    from envios e
    join detalle_envios d on d.id_envio = e.id_envio
    where e.fecha_entrega_real is not null -- Excluye envíos aún en tránsito
    group by e.id_envio, e.transportista, e.fecha_entrega_estimada, e.fecha_entrega_real
)
select
    coalesce(transportista, 'TOTAL FLOTA') as transportista,
    count(*) as envios_cerrados,
    count(*) filter (where fecha_entrega_real <= fecha_entrega_estimada and es_in_full) as envios_otif,
    round(
        100.0 * count(*) filter (where fecha_entrega_real <= fecha_entrega_estimada and es_in_full) / count(*),
        2
    ) as pct_otif
from resumen_envio
group by rollup(transportista)
order by pct_otif desc;


-- ============================================================================
-- BLOQUE 2: AUDITORÍA FINANCIERA (EROSIÓN DE MARGEN BRUTO)
-- ============================================================================

select
    p.sku,
    p.nombre as producto,
    p.categoria,
    sum(d.cantidad_pedida) as unidades_pedidas,
    sum(d.cantidad_entregada) as unidades_entregadas,
    round(avg(d.descuento_aplicado), 2) as descuento_medio_pct,
    -- Ingreso y margen teórico (100% pedido a precio de tarifa sin descuento)
    round(sum(d.cantidad_pedida * p.precio_base), 2) as ingreso_teorico,
    round(sum(d.cantidad_pedida * (p.precio_base - p.coste_unitario)), 2) as margen_teorico,
    -- Ingreso y margen real (unidades entregadas con descuento aplicado)
    round(sum(d.cantidad_entregada * p.precio_base * (1 - d.descuento_aplicado / 100.0)), 2) as ingreso_real,
    round(sum(d.cantidad_entregada * (p.precio_base * (1 - d.descuento_aplicado / 100.0) - p.coste_unitario)), 2) as margen_real,
    -- Diferencia total de margen perdido (por descuentos + unidades no entregadas)
    round(
        sum(d.cantidad_entregada * (p.precio_base * (1 - d.descuento_aplicado / 100.0) - p.coste_unitario))
        - sum(d.cantidad_pedida * (p.precio_base - p.coste_unitario)),
        2
    ) as erosion_margen_eur
from detalle_envios d
join catalogo_productos p on p.id_producto = d.id_producto
join envios e on e.id_envio = d.id_envio
where e.fecha_entrega_real is not null
group by p.sku, p.nombre, p.categoria
order by erosion_margen_eur asc;