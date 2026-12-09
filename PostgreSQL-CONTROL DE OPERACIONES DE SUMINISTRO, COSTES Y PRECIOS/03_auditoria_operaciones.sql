-- ============================================================================
-- BLOQUE 1: AUDITORÍA DE NIVEL DE SERVICIO (OTIF - ON-TIME IN-FULL)
-- ============================================================================

-- 1A. Detalle operativo por envío (incluyendo estado en tránsito)
with resumen_envio as (
    select
        e.id_envio,
        c.razon_social as cliente,
        p.nombre as planta_origen,
        e.transportista,
        e.fecha_pedido,
        e.fecha_entrega_estimada,
        e.fecha_entrega_real,
        (e.fecha_entrega_real - e.fecha_entrega_estimada) as dias_desviacion,
        sum(d.cantidad_pedida) as total_pedido,
        sum(d.cantidad_entregada) as total_entregado,
        bool_and(d.cantidad_entregada = d.cantidad_pedida) as es_in_full
    from envios e
    join clientes_industriales c on c.id_cliente = e.id_cliente
    join plantas_origen p on p.id_planta = e.id_planta
    join detalle_envios d on d.id_envio = e.id_envio
    group by
        e.id_envio,
        c.razon_social,
        p.nombre,
        e.transportista,
        e.fecha_pedido,
        e.fecha_entrega_estimada,
        e.fecha_entrega_real
)
select
    id_envio,
    cliente,
    planta_origen,
    transportista,
    dias_desviacion,
    total_pedido,
    total_entregado,
    case
        when fecha_entrega_real is null then 'EN TRÁNSITO'
        when fecha_entrega_real <= fecha_entrega_estimada then 'A TIEMPO'
        else 'RETRASADO'
    end as estado_tiempo,
    case
        when es_in_full then 'COMPLETO'
        else 'PARCIAL'
    end as estado_cantidad,
    case
        when fecha_entrega_real is null then null
        when fecha_entrega_real <= fecha_entrega_estimada and es_in_full then 'CUMPLE OTIF'
        else 'FALLO OTIF'
    end as resultado_otif
from resumen_envio
order by id_envio;

