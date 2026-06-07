CREATE TABLE products (
    product_id SERIAL PRIMARY KEY ,
    category_id INT REFERENCES category(category_id),
    price NUMERIC(10, 2),
    stock_quantity INT
);

CREATE INDEX idx_products_category ON products(category_id);

CLUSTER products USING idx_products_category;

CREATE INDEX idx_products_price ON products(price);

EXPLAIN  ANALYSE  SELECT * FROM Products
WHERE category_id = 1
ORDER BY price;
