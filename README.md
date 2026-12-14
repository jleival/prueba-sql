# Prueba Final — SQL (PostgreSQL)

![PostgreSQL](https://img.shields.io/badge/PostgreSQL-316192?style=for-the-badge&logo=postgresql&logoColor=white)
![SQL](https://img.shields.io/badge/SQL-025E8C?style=for-the-badge&logo=databricks&logoColor=white)
![pgAdmin](https://img.shields.io/badge/pgAdmin_4-336791?style=for-the-badge&logo=postgresql&logoColor=white)

Desarrollo de la **Prueba Final de SQL** del programa de **Desafío Latam**, implementada y verificada en **PostgreSQL**. El proyecto abarca diseño físico de bases de datos relacionales, consultas agrupadas sobre múltiples tablas e integridad referencial mediante restricciones.

---

## 🎥 Video de presentación

[![Ver video en YouTube](https://img.shields.io/badge/YouTube-Ver_Video_Explicativo-FF0000?style=for-the-badge&logo=youtube&logoColor=white)](https://youtu.be/HPzACVY3u2E)

🔗 **Enlace directo:** https://youtu.be/HPzACVY3u2E

### ⏱️ Índice del video (minutos por pregunta)

| Sección | Rango de minutos | Contenido |
| :--- | :---: | :--- |
| **Introducción** | [00:00 - 00:19](https://youtu.be/HPzACVY3u2E?t=0) | Presentación de la Prueba Final SQL |
| **Pregunta 1** | [00:20 - 01:24](https://youtu.be/HPzACVY3u2E?t=20) | Modelo relacional N:N Películas y Tags con tabla intermedia |
| **Pregunta 2** | [01:25 - 02:24](https://youtu.be/HPzACVY3u2E?t=85) | Inserción de 5 películas, 5 tags y asociaciones |
| **Pregunta 3** | [02:25 - 03:34](https://youtu.be/HPzACVY3u2E?t=145) | Conteo de tags por película mostrando `0` si no tiene |
| **Pregunta 4** | [03:35 - 04:54](https://youtu.be/HPzACVY3u2E?t=215) | Creación del modelo Preguntas, Usuarios y Respuestas |
| **Pregunta 5** | [04:55 - 06:09](https://youtu.be/HPzACVY3u2E?t=295) | Inserción de 5 usuarios, 5 preguntas y respuestas |
| **Pregunta 6** | [06:10 - 07:14](https://youtu.be/HPzACVY3u2E?t=370) | Conteo de respuestas correctas totales por usuario |
| **Pregunta 7** | [07:15 - 08:29](https://youtu.be/HPzACVY3u2E?t=435) | Conteo de usuarios con respuesta correcta por pregunta |
| **Pregunta 8** | [08:30 - 10:59](https://youtu.be/HPzACVY3u2E?t=510) | Implementación y prueba de borrado en cascada (`ON DELETE CASCADE`) |
| **Pregunta 9** | [11:00 - 12:19](https://youtu.be/HPzACVY3u2E?t=660) | Restricción `CHECK` para impedir usuarios menores de 18 años |
| **Pregunta 10** | [12:20 - 13:44](https://youtu.be/HPzACVY3u2E?t=740) | Agregar columna `email` con restricción `UNIQUE` y cierre |

---

## 🗂️ Modelos de datos implementados

### 1. Películas y Tags (Relación N:N)
Se modela una relación **muchos a muchos** entre `peliculas` y `tags` resuelta mediante la tabla intermedia `peliculas_tags`:
* **`peliculas`**: `id` (PK), `nombre` (`VARCHAR(255)`), `anno` (`INTEGER`)
* **`tags`**: `id` (PK), `tag` (`VARCHAR(32)`)
* **`peliculas_tags`**: `pelicula_id` (FK → `peliculas.id`), `tag_id` (FK → `tags.id`)

### 2. Preguntas, Usuarios y Respuestas (Relaciones 1:N)
Se modelan las relaciones **uno a muchos** desde `preguntas` y `usuarios` hacia `respuestas`:
* **`preguntas`**: `id` (PK), `pregunta` (`VARCHAR(255)`), `respuesta_correcta` (`VARCHAR`)
* **`usuarios`**: `id` (PK), `nombre` (`VARCHAR(255)`), `edad` (`INTEGER`), `email` (`VARCHAR(255)`, `UNIQUE`)
* **`respuestas`**: `id` (PK), `respuesta` (`VARCHAR(255)`), `usuario_id` (FK → `usuarios.id`, `ON DELETE CASCADE`), `pregunta_id` (FK → `preguntas.id`)

---

## ✅ Requerimientos desarrollados

| # | Requerimiento | Conceptos aplicados |
| :-: | :--- | :--- |
| **1** | Análisis de relación N:N y creación del modelo Películas–Tags | `CREATE TABLE`, `PRIMARY KEY`, `FOREIGN KEY`, tabla intermedia |
| **2** | Inserción de 5 películas, 5 tags y asociaciones (3 y 2 tags) | `INSERT INTO` |
| **3** | Conteo de tags por película mostrando `0` si no tiene | `LEFT JOIN`, `COUNT`, `GROUP BY`, `ORDER BY` |
| **4** | Creación de tablas `preguntas`, `usuarios` y `respuestas` | `CREATE TABLE`, `PRIMARY KEY`, `FOREIGN KEY` |
| **5** | Carga de 5 usuarios, 5 preguntas y respuestas (correctas e incorrectas) | `INSERT INTO` |
| **6** | Conteo de respuestas correctas totales por usuario | `LEFT JOIN` múltiple, `COUNT`, `GROUP BY` |
| **7** | Conteo de usuarios que respondieron correctamente cada pregunta | `LEFT JOIN`, `COUNT`, `GROUP BY` |
| **8** | Implementación y prueba de borrado en cascada al eliminar usuario `1` | `ALTER TABLE`, `DROP CONSTRAINT`, `ON DELETE CASCADE`, `DELETE` |
| **9** | Restricción para impedir usuarios menores de 18 años | `ALTER TABLE`, `CHECK (edad >= 18)` |
| **10** | Alteración de `usuarios` agregando campo `email` único | `ALTER TABLE`, `ADD COLUMN`, `UNIQUE` |

---

## 📁 Estructura del repositorio

```text
prueba-sql/
├── README.md        # Documentación del proyecto
└── prueba_sql.sql   # Script SQL completo y comentado con los 10 requerimientos
```

---

## 🚀 Cómo ejecutar el proyecto

### Opción 1: Usando pgAdmin 4
1. Crea una nueva base de datos (por ejemplo, `prueba_sql`).
2. Abre el **Query Tool** sobre la base de datos recién creada.
3. Abre el archivo [`prueba_sql.sql`](./prueba_sql.sql) y ejecuta el script completo o bloque por bloque.

### Opción 2: Usando la terminal (`psql`)
```bash
createdb prueba_sql
psql -d prueba_sql -f prueba_sql.sql
```

---

## 👤 Autor

**Jorge Leiva** — [@jleival](https://github.com/jleival)
