# 🍰 Temuco Dulce - E-commerce (Base de Datos Relacional)

Segunda parte del proyecto final para el curso de Full Stack Java. En esta etapa se diseñó y construyó la infraestructura de base de datos para la pastelería artesanal **Temuco Dulce**.

## 🚀 Estructura del Proyecto

El proyecto está organizado de la siguiente manera:
- `/docs`: Contiene el Diagrama Entidad-Relación (ER) y otras imágenes.
- `/sql/schema.sql`: Definición de tablas, llaves (PK/FK) y restricciones.
- `/sql/seed.sql`: Datos de prueba (Categorías, Productos y Clientes).
- `/sql/queries.sql`: Consultas de negocio (KPIs) y transacciones.

## 📊 Modelo de Datos (Diagrama ER)

![Diagrama ER](docs\er-diagram.png)

*El modelo incluye las entidades: Customers, Categories, Products, Orders y Order_Items.*

## 🛠️ Tecnologías Utilizadas
- **RDBMS:** PostgreSQL
- **Herramienta de Gestión:** pgAdmin 4
- **Modelado:** Draw.io

## 📝 Instrucciones de Ejecución

1. Crear una base de datos llamada `Dulce_Temuco_Tarea2` en pgAdmin.
2. Ejecutar en orden los archivos de la carpeta `/sql`:
   - Primero `schema.sql` para crear la estructura.
   - Segundo `seed.sql` para cargar los datos iniciales.
   - Tercero `queries.sql` para probar las consultas y transacciones.

## 📈 Evidencias de Consultas Clave

### 1. Búsqueda de Productos
Búsqueda por nombre utilizando el índice `idx_product_name`.
(docs\1.Búsqueda de Productos.png)

### 2. Stock Bajo
Productos con existencias menores a un umbral crítico.
(docs\2.Stock Bajo.png)

### 3. Transacción de Venta
Se implementó una transacción robusta que registra una orden, insertar sus ítems y descuenta el stock automáticamente, asegurando la integridad de los datos con `BEGIN` y `COMMIT`.
(docs\3.Transacción de Venta.png)
(docs\4.Productos.png)

---
**Desarrollado por:** Benjamin Bascur