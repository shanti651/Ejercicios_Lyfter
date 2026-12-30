# Investigación: Cláusulas Avanzadas de SELECT y Tipos de JOIN en SQL

 SELECT permite filtrar, agrupar, ordenar, limitar y combinar registros provenientes de una o varias tablas mediante cláusulas específicas que siguen un orden lógico de ejecución.


## Tabla Comparativa de Funcionalidades de SELECT

|Funcionalidad / Cláusula|Propósito Principal|Sintaxis Básica|Ejemplo Práctico|Notas y Reglas Clave|
|ORDER BY|Ordena los resultados de la consulta según una o más columnas de forma ascendente (ASC) o descendente (DESC).|SELECT columnas FROM tabla ORDER BY columna [ASC \| DESC];|SELECT name, price FROM products ORDER BY price DESC|Si no se especifica dirección, SQL ordena de forma ascendente (ASC) por defecto. Se ejecuta casi al final de la consulta|
|LIMIT| Restringe la cantidad máxima de filas que devuelve una consulta. Puede acompañarse de OFFSET para paginación|SELECT columnas FROM tabla LIMIT cantidad [OFFSET salto]|SELECT * FROM invoices ORDER BY total_amount DESC LIMIT 5|Es fundamental combinarlo con ORDER BY para garantizar que los registros devueltos sean consistentes (por ejemplo, el "Top 5")|
|GROUP BY|Agrupa filas que tienen valores idénticos en una o más columnas para aplicar funciones de agregación(COUNT, SUM, AVG, MAX, MIN)| SELECT col, FUNCION(col2) FROM tabla GROUP BY col;|SELECT products_id, SUM(quantity) FROM products_per_invoice GROUP BY products_id;| Toda columna en el SELECT que no esté dentro de una función de agregación debe incluirse en el GROUP BY. Para filtrar grupos se usa HAVING(no WHERE)|
|INNER JOIN| Combina filas de dos tablas *únicamente* cuando existe una coincidencia exacta en la condición de unión (ON)|SELECT cols FROM tabla_a INNER JOIN tabla_b ON tabla_a.id = tabla_b.a_id;| SELECT i.invoice_number, p.name FROM invoices i INNER JOIN products_per_invoice ppi ON i.id = ppi.invoices_id INNER JOIN products p ON p.id = ppi.products_id;| Es el JOIN por defecto si solo se escribe la palabra JOIN. Si un registro no tiene pareja en la otra tabla, se excluye del resultado|
|LEFT JOIN (o LEFT OUTER JOIN)| Devuelve *todas* las filas de la tabla izquierda (tabla_a), junto con las filas coincidentes de la tabla derecha (tabla_b). | SELECT cols FROM tabla_a LEFT JOIN tabla_b ON tabla_a.id = tabla_b.a_id;|SELECT p.name, ppi.invoices_id FROM products p LEFT JOIN products_per_invoice ppi ON p.id = ppi.products_id;| Si una fila de la tabla izquierda no tiene coincidencia en la derecha, las columnas de la tabla derecha se rellenan con NULL. Útil para detectar registros sin actividad (ej. productos nunca vendidos). |
|RIGHT JOIN (o RIGHT OUTER JOIN) | Devuelve *todas* las filas de la tabla derecha (tabla_b), junto con las filas coincidentes de la tabla izquierda (tabla_a)|SELECT cols FROM tabla_a RIGHT JOIN tabla_b ON tabla_a.id = tabla_b.a_id;|SELECT ppi.id, i.invoice_number FROM products_per_invoice ppi RIGHT JOIN invoices i ON ppi.invoices_id = i.id;| Es el inverso exacto del LEFT JOIN. Si un registro de la tabla derecha no tiene pareja en la izquierda, sus campos correspondientes aparecen como NULL

---

## Orden de Escritura en una Consulta Completa
Cuando se combinan todas estas cláusulas en una misma sentencia SELECT, deben escribirse estrictamente en el siguiente orden sintáctico:

```sql
SELECT columna1, COUNT(columna2) AS total
FROM tabla_principal
INNER JOIN tabla_secundaria ON tabla_principal.id = tabla_secundaria.principal_id
WHERE condicion_individual
GROUP BY columna1
HAVING condicion_de_grupo
ORDER BY total DESC
LIMIT 10;
```

