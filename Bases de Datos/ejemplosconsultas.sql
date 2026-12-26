CREATE TABLE products (
  product_id INTEGER PRIMARY KEY, 
  product_name VARCHAR(100), 
  quantity INTEGER CHECK (quantity >= 0)
);

CREATE TABLE users (
  user_id INTEGER PRIMARY KEY, 
  name VARCHAR(100), 
);