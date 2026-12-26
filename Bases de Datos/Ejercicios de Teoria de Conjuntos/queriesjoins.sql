CREATE TABLE books (
    id INTEGER PRIMARY KEY,
    name TEXT NOT NULL,
    author INTEGER REFERENCES authors(id)
);

CREATE TABLE authors (
    id INTEGER PRIMARY KEY,
    name TEXT NOT NULL
);

CREATE TABLE costumers (
    id INTEGER PRIMARY KEY,
    name TEXT NOT NULL,
    email TEXT NOT NULL
);

CREATE TABLE rents (
    id INTEGER PRIMARY KEY,
    book_id INTEGER NOT NULL REFERENCES books(id),
    customer_id INTEGER NOT NULL REFERENCES costumers(id),
    state TEXT NOT NULL DEFAULT 'Returned' CHECK (state IN ('Returned', 'On time', 'Overdue'))
);

INSERT INTO books (name, author) VALUES
("Don Quijote", "1"),
("La Divina Comedia", "2"),
("Vagabond 1-3", "3"),
("Dragon Ball 1", "4"),
("The Book of the 5 Rings", NULL);

INSERT INTO authors (name) VALUES
("Miguel de Cervantes"),
("Dante Alighieri"),
("Takehiko Inoue"),
("Akira Toriyama"),
("Walt Disney");

INSERT INTO costumers (name, email) VALUES
("John Doe", "j.doe@email.com"),
("Jane Doe", "jane@doe.com"),
("Luke Skywalker", "darth.son@email.com");

INSERT INTO rents (book_id, customer_id, state) VALUES
(1, 2, 'Returned'),
(2, 2,'Returned'),
(1, 1, 'On time'),
(3, 1, 'On time'),
(2, 2, 'Overdue');

DROP TABLE IF EXISTS books;

SELECT books.name, authors.name 
FROM books 
LEFT JOIN authors 
ON books.author = authors.id

SELECT books.name, authors.name
FROM books
LEFT JOIN authors ON books.author = authors.id
WHERE books.author IS NULL;
 
/*SELECT books.name, authors.name
FROM books
RIGHT JOIN authors ON books.author = authors.id
WHERE books.author IS NULL;
Lo estaba haciendo asi pero no servia, investigando
el error, me salio que RIGHT JOIN no es soportado por 
SQLite, entonces lo hice con LEFT JOIN y cambiando
el orden de las tablas*/

SELECT books.name, authors.name
FROM authors
LEFT JOIN books ON authors.id = books.author
WHERE books.author IS NULL;

SELECT DISTINCT books.name
FROM rents
INNER JOIN books 
ON rents.book_id = books.id

SELECT books.name
FROM books
LEFT JOIN rents ON rents.book_id = books.id 
WHERE rents.book_id IS NULL

SELECT costumers.name
FROM costumers
LEFT JOIN rents ON rents.customer_id = costumers.id 
WHERE rents.customer_id IS NULL

SELECT books.name
FROM rents
INNER JOIN books 
ON rents.book_id = books.id
where rents.state = 'Overdue'

