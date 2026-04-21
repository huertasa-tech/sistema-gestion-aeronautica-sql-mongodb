# sistema-gestion-aeronautica-sql-mongodb
Sistema de gestión de vuelos con base de datos híbrida: modelado E-R, implementación en MySQL (3FN) y MongoDB, consultas analíticas y reportes operacionales. Proyecto académico — Maestría en Analítica de Datos.

# 🛫 Sistema de Gestión Aeronáutica — Base de Datos Híbrida SQL + NoSQL

**Proyecto académico | Maestría en Analítica de Datos — Universidad Central**  
**Materia:** Big Data  
**Año:** 2026

---

## 📋 Descripción del Proyecto

Este proyecto consiste en el diseño e implementación de un sistema de información para la **Aeronáutica Civil de Colombia**, que permite gestionar el control de vuelos, aeropuertos, programas de vuelo, aeronaves y tripulación a nivel nacional e internacional.

El sistema fue diseñado e implementado en dos tecnologías de bases de datos diferentes para evaluar sus ventajas comparativas:

- **MySQL** — Base de datos relacional normalizada hasta Tercera Forma Normal (3FN)
- **MongoDB** — Base de datos documental con diseño desnormalizado y embebido de documentos

---

## 🎯 Objetivos

- Diseñar un modelo Entidad-Relación (E-R) a partir de reglas de gestión reales del dominio aeronáutico
- Normalizar el modelo hasta 3FN eliminando atributos compuestos, multivaluados y derivados
- Implementar el modelo físico en MySQL con DDL completo
- Diseñar e implementar la estructura documental equivalente en MongoDB
- Desarrollar consultas analíticas en SQL y MongoDB para generación de reportes operacionales

---

## 🗂️ Estructura del Repositorio

```
├── GR04_DiagramaER.png                      # Diagrama Entidad-Relación en notación Chen
├── GR04_Diccionario_de_datos.xlsx           # Diccionario de datos completo del modelo
├── GR04_DDL_MySQL.sql                       # Creación de base de datos y tablas en MySQL
├── GR04_inserciones_SQL.sql                 # Datos de ejemplo para MySQL (25 vuelos, 20 aeropuertos)
├── GR04_consultas_SQL.sql                   # Consultas de reportes en SQL
├── GR04_Estructura_documentos_Mongo.docx    # Diseño de colecciones y documentos MongoDB
├── GR04_consultas_MongoDB.txt               # Consultas de reportes en MongoDB (Aggregation Pipeline)
└── README.md
```

---

## 🗃️ Modelo de Datos

### Entidades principales

| Entidad | Descripción |
|---|---|
| `Pais` | Países donde operan los aeropuertos |
| `Ciudad` | Ciudades asociadas a cada país |
| `Aeropuerto` | Aeropuertos identificados con código IATA |
| `Aerolinea` | Aerolíneas que operan los programas de vuelo |
| `Programa` | Rutas programadas entre aeropuertos con días de operación |
| `Dia` / `Dia_Programa` | Días de la semana asignados a cada programa |
| `Avion` | Modelos de aeronaves con capacidad de pasajeros y carga |
| `Vuelo` | Vuelos realizados con fecha, ocupación y aeronave usada |
| `Tripulacion` | Personal de vuelo con licencia y cargo base |
| `Tripulacion_Vuelo` | Asignación de tripulantes por vuelo con cargo específico |
| `Cargos` | Roles operacionales (Piloto, Copiloto, Jefe de Cabina, etc.) |

### Diagrama E-R

![Diagrama Entidad-Relación](GR04_DiagramaER.png)

---

## 🛠️ Tecnologías Utilizadas

| Herramienta | Uso |
|---|---|
| **MySQL 8.x** | Base de datos relacional — modelo normalizado |
| **MySQL Workbench** | Diseño del modelo físico y ejecución de DDL |
| **MongoDB Atlas** | Base de datos documental en la nube |
| **MongoDB Compass** | Cliente de conexión y ejecución de queries |

---

## ⚙️ Implementación MySQL

### Ejecutar la base de datos

```sql
-- 1. Crear la base de datos y tablas
SOURCE GR04_DDL_MySQL.sql;

-- 2. Insertar datos de ejemplo
SOURCE GR04_inserciones_SQL.sql;

-- 3. Ejecutar consultas de reporte
SOURCE GR04_consultas_SQL.sql;
```

### Datos de ejemplo incluidos
- 20 países, 20 ciudades, 20 aeropuertos internacionales
- 20 aerolíneas (Avianca, LATAM, Copa, American Airlines, entre otras)
- 20 programas de vuelo con rutas internacionales
- 25 vuelos realizados con tripulación asignada
- 25 tripulantes con licencias y cargos

---

## 🍃 Implementación MongoDB

### Conexión
```
mongodb+srv://estudiante:3stud14nt3@cluster0.6vt62.mongodb.net/test
```

### Colecciones diseñadas

**`Aeropuertos`** — Dato maestro con código IATA como `_id`, ciudad y país embebidos
```json
{
  "_id": "BOG",
  "Nombre_Aeropuerto": "El Dorado",
  "Ciudad": { "ID_Ciudad": 1, "Nombre_Ciudad": "Bogotá" },
  "Pais": { "ID_Pais": 57, "Nombre_Pais": "Colombia" }
}
```

**`Programas`** — Rutas con aerolínea y días embebidos
```json
{
  "_id": 1,
  "Aerolinea": { "ID_Aerolinea": 1, "Nombre_Aerolinea": "Avianca" },
  "ID_Aeropuerto_Origen": "BOG",
  "ID_Aeropuerto_Destino": "MDE",
  "Dias": [
    { "Num_Dia": 1, "Nombre_Dia": "Lunes" },
    { "Num_Dia": 3, "Nombre_Dia": "Miércoles" }
  ]
}
```

**`Vuelos`** — Registro transaccional con datos de aeronave embebidos para auditoría histórica
```json
{
  "_id": "V001",
  "Fecha": "2026-03-01",
  "ID_Programa": 1,
  "Puestos_Ocupados": 150,
  "Avion": { "Modelo": "Airbus A320", "Capacidad_Pasajeros": 180 }
}
```

---

## 📊 Reportes Implementados

### a) Programas por Aerolínea
Muestra el número de programas de vuelo asignados por aerolínea y día de la semana.

```sql
-- SQL
SELECT a.ID_Aerolinea, a.Nombre_Aerolinea, d.Num_Dia, d.Nombre_Dia,
       COUNT(DISTINCT p.ID_Programa) AS Numero_Programas
FROM Aerolinea a
INNER JOIN Programa p ON a.ID_Aerolinea = p.ID_Aerolinea
INNER JOIN Dia_Programa dp ON p.ID_Programa = dp.ID_Programa
INNER JOIN Dia d ON dp.Num_Dia = d.Num_Dia
GROUP BY a.ID_Aerolinea, a.Nombre_Aerolinea, d.Num_Dia, d.Nombre_Dia
ORDER BY a.ID_Aerolinea, d.Num_Dia;
```

### b) Despegues por Aeropuerto (Colombia)
Total de vuelos realizados por aeropuerto de origen, filtrado únicamente para ciudades colombianas.

### c) Ocupación de Vuelos (> 70% capacidad)
Reporte de vuelos que superaron el 70% de ocupación, con aerolínea, modelo de avión, puestos ocupados y vacíos.

```sql
-- SQL
SELECT a.Nombre_Aerolinea, v.ID_Vuelo, av.Modelo,
       av.Capacidad_Pasajeros AS Capacidad_Avion,
       v.Puestos_Ocupados,
       (av.Capacidad_Pasajeros - v.Puestos_Ocupados) AS Puestos_Vacios
FROM Vuelo v
INNER JOIN Programa p ON v.ID_Programa = p.ID_Programa
INNER JOIN Aerolinea a ON p.ID_Aerolinea = a.ID_Aerolinea
INNER JOIN Avion av ON v.ID_Avion = av.ID_Avion
WHERE v.Puestos_Ocupados > (av.Capacidad_Pasajeros * 0.70);
```

---

## 🔍 Comparativa SQL vs NoSQL

| Aspecto | MySQL (Relacional) | MongoDB (Documental) |
|---|---|---|
| **Estructura** | Tablas normalizadas, sin redundancia | Documentos desnormalizados, datos embebidos |
| **Consultas** | SQL estándar con JOINs | Aggregation Pipeline |
| **Escalabilidad** | Vertical | Horizontal |
| **Flexibilidad de esquema** | Rígido, requiere ALTER TABLE | Flexible, sin migraciones |
| **Mejor para** | Reportes analíticos complejos | Lectura rápida de documentos completos |
| **Integridad referencial** | Garantizada con Foreign Keys | Responsabilidad de la aplicación |

---

## 👤 Autor

**Hollman Alexander Huertas Avendaño**  
Científico de Datos | Maestría en Analítica de Datos — Universidad Central  
[LinkedIn](https://www.linkedin.com/in/hollman-huertas)

---

## 📚 Contexto Académico

Proyecto desarrollado en el marco de la **Maestría en Analítica de Datos** de la Universidad Central (Bogotá, Colombia), en la materia de **Big Data**. El objetivo fue aplicar conocimientos de modelado de datos, normalización y comparación entre tecnologías relacionales y no relacionales en un caso de uso real del sector aeronáutico colombiano.
