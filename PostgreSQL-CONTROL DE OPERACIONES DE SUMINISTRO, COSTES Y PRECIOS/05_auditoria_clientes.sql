-- ============================================================================
-- 05_auditoria_clientes.sql
-- BLOQUE 3: AUDITORÍA COMERCIAL (RIESGO DE CHURN E INCIDENCIAS POR CLIENTE)
-- ============================================================================

with estado_envios_cliente as (
    select
        e.id_cliente,
        e.id_envio,
        e.fecha_pedido,
        e.fecha_entrega_estimada,
        e.fecha_entrega_real,
        bool_and(d.cantidad_entregada = d.cantidad_pedida) as es_in_full
    from envios e
    join detalle_envios d on d.id_envio = e.id_envio
    group by
        e.id_cliente,
        e.id_envio,
        e.fecha_pedido,
        e.fecha_entrega_estimada,
        e.fecha_entrega_real
)
select
    c.id_cliente,
    c.razon_social as cliente,
    c.sector,
    c.ciudad,
    case when c.activo then 'ACTIVO' else 'INACTIVO' end as estado_cuenta,
    count(sec.id_envio) as total_envios,
    max(sec.fecha_pedido) as ultimo_pedido,
    count(sec.id_envio) filter (
        where sec.fecha_entrega_real > sec.fecha_entrega_estimada
           or not sec.es_in_full
    ) as envios_con_incidencia,
    round(
        100.0 * count(sec.id_envio) filter (
            where sec.fecha_entrega_real > sec.fecha_entrega_estimada
               or not sec.es_in_full
        ) / nullif(count(sec.id_envio) filter (where sec.fecha_entrega_real is not null), 0),
        2
    ) as pct_incidencia,
    case
        when not c.activo then 'BAJA / INACTIVO'
        when count(sec.id_envio) = 0 then 'SIN ACTIVIDAD (ONBOARDING PENDIENTE)'
        when count(sec.id_envio) filter (
            where sec.fecha_entrega_real > sec.fecha_entrega_estimada or not sec.es_in_full
        ) >= 1 then 'RIESGO ALTO (INCIDENCIAS OPERATIVAS)'
        else 'SALUDABLE'
    end as diagnostico_churn
from clientes_industriales c
left join estado_envios_cliente sec on sec.id_cliente = c.id_cliente
group by c.id_cliente, c.razon_social, c.sector, c.ciudad, c.activo
order by c.id_cliente;