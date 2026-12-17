CREATE TABLE products (
    id INTEGER PRIMARY KEY,
    code INTEGER UNIQUE NOT NULL,
    name TEXT NOT NULL,
    price REAL NOT NULL DEFAULT 0,
    entry_date DATETIME DEFAULT CURRENT_TIMESTAMP NOT NULL,
    brand TEXT NOT NULL,
    stock_available INTEGER NOT NULL DEFAULT 0
);

CREATE TABLE invoices (
    id INTEGER PRIMARY KEY,
    invoice_number INTEGER UNIQUE NOT NULL,
    purchase_date DATETIME DEFAULT CURRENT_TIMESTAMP NOT NULL,
    buyer_email TEXT NOT NULL,
    total_amount REAL NOT NULL DEFAULT 0
);

CREATE TABLE shopping_cart (
    id INTEGER PRIMARY KEY,
    buyer_email TEXT NOT NULL
);

CREATE TABLE products_per_invoice (
    id INTEGER PRIMARY KEY,
    quantity INTEGER NOT NULL DEFAULT 1,
    total_amount REAL NOT NULL DEFAULT 0,
    products_id INTEGER NOT NULL REFERENCES products(id),
    invoices_id INTEGER NOT NULL REFERENCES invoices(id)
);

CREATE TABLE products_shopping_cart (
    id INTEGER PRIMARY KEY,
    products_id INTEGER NOT NULL REFERENCES products(id),
    shopping_cart_id INTEGER NOT NULL REFERENCES shopping_cart(id)
);


ALTER TABLE invoices ADD COLUMN buyer_phone TEXT;
ALTER TABLE invoices ADD COLUMN cashier_code TEXT;

INSERT INTO products (code, name, price, brand, stock_available, entry_date)
    VALUES(1, "Empanada de Carne", 2500, "maiz", 100, CURRENT_TIMESTAMP);

INSERT INTO products (code, name, price, brand, stock_available, entry_date)
    VALUES(2, "Empanada de Pollo", 2500, "maiz", 50, CURRENT_TIMESTAMP),
    (3, "Buñuelos", 2000, "queso", 200, CURRENT_TIMESTAMP),
    (4, "Papa Rellena", 2000, "papa", 25, CURRENT_TIMESTAMP);

INSERT INTO invoices (invoice_number, purchase_date, buyer_email, total_amount, buyer_phone, cashier_code)
    VALUES(001, CURRENT_TIMESTAMP, "storrijos@gmail.com", 60000, "+50686182461", "CAJ007");

INSERT INTO invoices (invoice_number, purchase_date, buyer_email, total_amount, buyer_phone, cashier_code)
    VALUES(002, CURRENT_TIMESTAMP, "angelot@gmail.com", 40000, "+50689657428", "CAJ007"),
    (003, CURRENT_TIMESTAMP, "angelot@gmail.com", 100000, "+50689657428", "CAJ007");

INSERT INTO products (code, name, price, brand, stock_available, entry_date)
    VALUES(5, "Pan de Queso", 55000, "maiz", 100, CURRENT_TIMESTAMP);

INSERT INTO products_per_invoice (quantity, total_amount, products_id, invoices_id) VALUES
(1, 60000, 1, 1), 
(1, 40000, 2, 1),  
(1, 100000, 3, 2);

SELECT *
    FROM products;

SELECT *
    FROM products
    WHERE price > 50000;

SELECT *
    FROM products_per_invoice
    WHERE products_id = 1;

SELECT products_id, SUM(quantity) AS total_units, SUM(total_amount) AS total_amount
    FROM products_per_invoice
    GROUP BY products_id;

SELECT *
    FROM invoices
    WHERE buyer_email = "angelot@gmail.com";

SELECT * 
    FROM invoices 
    ORDER BY total_amount DESC;

SELECT * 
    FROM invoices 
    WHERE invoice_number = 1;


/*En este ejercicio en SQLite se detectaron
3 limitantes: las llaves foráneas
vienen desactivadas por defecto (requiriendo
PRAGMA foreign_keys = ON; para validar la 
integridad de los datos)(en mi caso no fue necesario,
debido a que todos los id que puse existian 
en las tablas), el comando ALTER 
TABLE solo permite agregar una columna a la
vez y no admite NOT NULL sin un valor DEFAULT 
(ni modificar tipos de datos existentes), y 
su tipado dinámico exige estandarizar los 
campos a sus tipos nativos (INTEGER, TEXT, 
REAL). Estas particularidades se resolvieron 
ajustando las sentencias ALTER de forma 
individual, aplicando los tipos de datos 
adecuados y aprovechando que INTEGER PRIMARY 
KEY gestiona el autoincremento de manera 
nativa sin usar AUTOINCREMENT, ademas, solo se 
puede insertar una tabla por comando y no se 
pueden modificar, si esta mal, hay que hacerla 
de nuevo*/


