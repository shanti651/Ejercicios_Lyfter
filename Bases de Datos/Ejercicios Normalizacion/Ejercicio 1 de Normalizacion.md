# Paso 1: Primera Forma Normal (1FN)
* Todos los atributos contienen valores atómicos (indivisibles)
* No existen grupos repetitivos ni filas duplicadas
* Se define formalmente la *llave primaria compuesta (Order ID, Item ID)

# Tabla: Orders_1FN
|Order ID|Item ID|Customer Name|Customer Phone|Address|Item Name|Price|Quantity|Special Request|Delivery Time
|001|101|Alice|123-456-7890|123 Main St|Cheeseburger|$8|2|No onions|6:00 PM 
|001|102|Alice|123-456-7890|123 Main St|Fries|$3|1|Extra ketchup|6:00 PM 
|002|103|Bob|987-654-3210|456 Elm St|Pizza|$12|1|Extra cheese|7:30 PM 
|002|102|Bob|987-654-3210|4th Avenue|Fries|$3|2|None|7:30 PM 
|003|105|Claire|555-123-4567|789 Oak St|Salad|$6|1|No croutons|12:00 PM 
|004|106|Claire|555-123-4567|464 Georgia St|Water|$1|1|None|5:00 PM 


# Paso 2: Segunda Forma Normal (2FN)
* Cumple con la 1FN.
* Se eliminan las *dependencias parciales* (ningún atributo no clave depende solo de una parte de la llave primaria compuesta):
  * "Item Name" y "Price" dependen únicamente de "Item ID"
  * "Customer Name", "Customer Phone" y "Delivery Time" dependen únicamente de "Order ID"
  * "Quantity", "Special Request" y "Address" dependen de ambos "(Order ID, Item ID)"

# Tabla: Items_2FN
|Item ID (PK)|Item Name|Price
|101|Cheeseburger|$8 
|102|Fries|$3 
|103|Pizza|$12 
|105|Salad|$6 
|106|Water|$1 

# Tabla: Orders_2FN
|Order ID (PK)|Customer Name|Customer Phone|Delivery Time
|001|Alice|123-456-7890|6:00 PM 
|002|Bob|987-654-3210|7:30 PM 
|003|Claire|555-123-4567|12:00 PM 
|004|Claire|555-123-4567|5:00 PM 

# Tabla: Order_Items_2FN
|Order ID (PK, FK)|Item ID (PK, FK)|Quantity|Special Request|Address
|001|101|2|No onions|123 Main St 
|001|102|1|Extra ketchup|123 Main St 
|002|103|1|Extra cheese|456 Elm St 
|002|102|2|None|4th Avenue 
|003|105|1|No croutons|789 Oak St 
|004|106|1|None|464 Georgia St 



# Paso 3: Tercera Forma Normal (3FN) — Solución Final
* Cumple con la 2FN.
* Se eliminan las *dependencias transitivas*
Justificación: en la tabla Orders_2FN se detectó que Customer Name y Customer Phone dependían del cliente y no directamente de la orden (Order ID), lo que hacía que los datos de un mismo cliente (como Claire) se repitieran cada vez que hacía un pedido nuevo. Para evitar esta redundancia y posibles errores al actualizar sus datos, se separó la información del cliente a una tabla propia llamada Customers con su Customer ID, y se dejó solo ese ID como llave foránea en Orders.

# 1. Tabla: Customers
|CustomerID (PK)|Customer Name|Customer Phone
|C01|Alice|123-456-7890 
|C02|Bob|987-654-3210 
|C03|Claire|555-123-4567 

# 2. Tabla: Items
|Item ID (PK)|Item Name|Price
|101|Cheeseburger|$8 
|102|Fries|$3 
|103|Pizza|$12 
|105|Salad|$6 
|106|Water|$1 

# 3. Tabla: Orders
|Order ID (PK)|Customer ID (FK)|Delivery Time
|001|C01|6:00 PM 
|002|C02|7:30 PM 
|003|C03|12:00 PM 
|004|C03|5:00 PM 

# 4. Tabla: Order_Items
|Order ID (PK, FK)|Item ID (PK, FK)|Quantity|Special Request|Address
|001|101|2|No onions|123 Main St 
|001|102|1|Extra ketchup|123 Main St 
|002|103|1|Extra cheese|456 Elm St 
|002|102|2|None|4th Avenue|
|003|105|1|No croutons|789 Oak St 
|004|106|1|None|464 Georgia St 
