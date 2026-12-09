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
