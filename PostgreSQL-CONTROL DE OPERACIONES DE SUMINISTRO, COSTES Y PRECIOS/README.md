# 📦 Supply Chain Operations & Financial Audit (`supply_chain_ops`)

Proyecto de analítica operacional y auditoría financiera diseñado e implementado en **PostgreSQL**, orientado a detectar ineficiencias logísticas, erosión de margen bruto y riesgo de abandono (*churn*) en una cadena de suministro industrial B2B.

---

## 🎯 Objetivos del Proyecto

* **Integridad y Calidad del Dato:** Garantizar la consistencia referencial mediante un modelo relacional normalizado con restricciones de dominio (`CHECK`, `UNIQUE`, `FOREIGN KEY`).
* **Auditoría Logística (OTIF):** Medir el cumplimiento *On-Time In-Full* por envío y por operador de transporte, aislando retrasos y entregas parciales.
* **Auditoría Financiera (Erosión de Margen):** Cuantificar por SKU la pérdida de margen bruto derivada de descuentos comerciales y unidades no entregadas frente al escenario teórico.
* **Auditoría Comercial (Riesgo de *Churn*):** Evaluar la salud de la cartera de clientes industriales cruzando estado administrativo, recencia de pedido y tasa de incidencias operativas.

---

## 📁 Estructura del Repositorio

```text
PostgreSQL-CONTROL DE OPERACIONES DE SUMINISTRO, COSTES Y PRECIOS/
├── 01_ddl_esquema.sql              # Definición del esquema relacional, claves y restricciones
├── 02_seed_datos.sql               # Carga de datos maestros y escenarios operativos de prueba
├── 03_auditoria_operaciones.sql    # Auditoría OTIF por envío y rendimiento agregado por transportista
├── 04_auditoria_margenes.sql       # Análisis financiero de erosión de margen bruto por SKU
├── 05_auditoria_clientes.sql       # Diagnóstico comercial de riesgo de abandono (churn) por cliente
└── README.md                       # Documentación general del proyecto
```

---

## 🗄️ Modelo de Datos (5 Tablas Relacionales)

| Tabla | Descripción | Claves y Restricciones Clave |
| :--- | :--- | :--- |
| **`plantas_origen`** | Centros de producción y expedición industrial. | `PK (id_planta)` |
| **`clientes_industriales`** | Cartera de empresas B2B, sector, ciudad y estado activo. | `PK (id_cliente)`, `activo BOOLEAN` |
| **`catalogo_productos`** | Maestro de referencias con precio de tarifa y coste unitario. | `PK (id_producto)`, `UNIQUE (sku)`, `CHECK (precio_base > coste_unitario)` |
| **`envios`** | Cabecera logística con transportista y fechas estimada/real. | `PK (id_envio)`, `FK (id_planta, id_cliente)` |
| **`detalle_envios`** | Líneas de pedido con unidades pedidas, entregadas y descuento. | `PK (id_detalle)`, `FK (id_envio, id_producto)`, `CHECK (cantidad_entregada <= cantidad_pedida)` |

---

## 🔍 Módulos Analíticos Implementados

### 1. Auditoría Operacional — Nivel de Servicio OTIF (`03_auditoria_operaciones.sql`)
* **Nivel detalle por envío:** Evalúa simultáneamente puntualidad (`fecha_entrega_real <= fecha_entrega_estimada`) e integridad de carga (`bool_and(cantidad_entregada = cantidad_pedida)`), excluyendo envíos en tránsito (`fecha_entrega_real IS NOT NULL`).
* **Resumen por operador:** Agrega tasas de cumplimiento OTIF por transportista e incorpora fila totalizadora global mediante `GROUP BY ROLLUP(transportista)` y `COALESCE`.

### 2. Auditoría Financiera — Erosión de Margen Bruto (`04_auditoria_margenes.sql`)
* Contrasta por **SKU** el **margen teórico** (100 % pedido a precio de tarifa) frente al **margen real** (unidades efectivamente entregadas tras aplicar descuento comercial).
* Ordena los productos de mayor a menor pérdida económica (`erosion_margen_eur`) para priorizar acciones correctivas sobre precios, descuentos y roturas de stock.

### 3. Auditoría Comercial — Riesgo de Abandono (`05_auditoria_clientes.sql`)
* Cruza la cartera completa (`LEFT JOIN` desde `clientes_industriales`) con el historial operativo agregado en una CTE.
* Clasifica cada cuenta según reglas de negocio: `BAJA / INACTIVO`, `SIN ACTIVIDAD (ONBOARDING PENDIENTE)`, `RIESGO ALTO (INCIDENCIAS OPERATIVAS)` o `SALUDABLE`, protegiendo divisiones mediante `NULLIF`.

---

## 🛠️ Stack Tecnológico y Técnicas SQL

* **Motor:** PostgreSQL (administrado con pgAdmin 4).
* **Constructos analíticos:** Common Table Expressions (`WITH`), agregaciones condicionales (`COUNT(*) FILTER (WHERE ...)`), agregación booleana (`bool_and`), subtotales jerárquicos (`GROUP BY ROLLUP`), manejo de nulos (`COALESCE`, `NULLIF`) y lógica condicional (`CASE WHEN`).

---

## 🚀 Orden de Ejecución

1. Crear la base de datos `supply_chain_ops` en PostgreSQL.
2. Ejecutar **`01_ddl_esquema.sql`** para crear las 5 tablas y sus restricciones.
3. Ejecutar **`02_seed_datos.sql`** para poblar los registros de prueba.
4. Ejecutar secuencialmente **`03_auditoria_operaciones.sql`**, **`04_auditoria_margenes.sql`** y **`05_auditoria_clientes.sql`** para obtener los reportes de auditoría.
