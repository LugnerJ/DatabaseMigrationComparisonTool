-- migration script header
DROP ROLE IF EXISTS ecom_admin;
DROP ROLE IF EXISTS ecom_user;
DROP ROLE IF EXISTS ecom_readonly;
DROP ROLE IF EXISTS ecom_api_user;

DROP SEQUENCE IF EXISTS seq_customers_id;
DROP SEQUENCE IF EXISTS seq_products_id;
DROP SEQUENCE IF EXISTS seq_orders_id;
DROP SEQUENCE IF EXISTS seq_order_items_id;
DROP SEQUENCE IF EXISTS seq_reviews_id;
DROP SEQUENCE IF EXISTS seq_categories_id;
DROP SEQUENCE IF EXISTS seq_departments_id;
DROP SEQUENCE IF EXISTS seq_employees_id;
DROP SEQUENCE IF EXISTS shipping_addresses_id_seq;
DROP SEQUENCE IF EXISTS payments_id_seq;

DROP TABLE IF EXISTS order_items CASCADE;
DROP TABLE IF EXISTS payments CASCADE;
DROP TABLE IF EXISTS reviews CASCADE;
DROP TABLE IF EXISTS orders CASCADE;
DROP TABLE IF EXISTS shipping_addresses CASCADE;
DROP TABLE IF EXISTS product_categories CASCADE;
DROP TABLE IF EXISTS products CASCADE;
DROP TABLE IF EXISTS categories CASCADE;
DROP TABLE IF EXISTS employee_departments CASCADE;
DROP TABLE IF EXISTS employees CASCADE;
DROP TABLE IF EXISTS departments CASCADE;

DROP VIEW IF EXISTS customer_order_summary;
DROP VIEW IF EXISTS employee_hierarchy;

CREATE ROLE ecom_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE ecom_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE ecom_readonly WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE ecom_api_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE SEQUENCE seq_customers_id START WITH 1 INCREMENT BY 1 MINVALUE 1 NO CYCLE;
CREATE SEQUENCE seq_products_id START WITH 1000 INCREMENT BY 1 MINVALUE 1000 NO CYCLE;
CREATE SEQUENCE seq_orders_id START WITH 5000 INCREMENT BY 1 MINVALUE 5000 NO CYCLE;
CREATE SEQUENCE seq_order_items_id START WITH 1 INCREMENT BY 1 MINVALUE 1 NO CYCLE;
CREATE SEQUENCE seq_reviews_id START WITH 1 INCREMENT BY 1 MINVALUE 1 NO CYCLE;
CREATE SEQUENCE seq_categories_id START WITH 1 INCREMENT BY 1 MINVALUE 1 NO CYCLE;
CREATE SEQUENCE seq_departments_id START WITH 1 INCREMENT BY 1 MINVALUE 1 NO CYCLE;
CREATE SEQUENCE seq_employees_id START WITH 100 INCREMENT BY 1 MINVALUE 100 NO CYCLE;

CREATE TABLE customers (
    id integer NOT NULL DEFAULT nextval('seq_customers_id') PRIMARY KEY,
    username varchar(50) NOT NULL UNIQUE,
    email varchar(255) NOT NULL UNIQUE,
    password_hash varchar(255) NOT NULL,
    created_at timestamp with time zone NOT NULL DEFAULT now(),
    modified_at timestamp with time zone NOT NULL DEFAULT now(),
    status varchar(20) NOT NULL DEFAULT 'active',
    preferences json NOT NULL DEFAULT '{}'::json
);

CREATE TABLE categories (
    id integer NOT NULL DEFAULT nextval('seq_categories_id') PRIMARY KEY,
    name varchar(100) NOT NULL UNIQUE,
    description text,
    parent_category integer REFERENCES categories(id) ON DELETE CASCADE,
    created_on date NOT NULL DEFAULT CURRENT_DATE,
    is_active boolean NOT NULL DEFAULT true
);

CREATE TABLE products (
    id integer NOT NULL DEFAULT nextval('seq_products_id') PRIMARY KEY,
    sku varchar(30) NOT NULL UNIQUE,
    name varchar(200) NOT NULL,
    description text,
    price numeric(10,2) NOT NULL CHECK (price >= 0),
    inventory_count integer NOT NULL DEFAULT 0 CHECK (inventory_count >= 0),
    metadata json NOT NULL DEFAULT '{}'::json,
    created_at timestamp NOT NULL DEFAULT now(),
    updated_at timestamp NOT NULL DEFAULT now()
);

CREATE TABLE product_categories (
    product_id integer NOT NULL REFERENCES products(id) ON DELETE CASCADE,
    category_id integer NOT NULL REFERENCES categories(id) ON DELETE CASCADE,
    assigned_at timestamp with time zone NOT NULL DEFAULT now(),
    PRIMARY KEY (product_id, category_id)
);

CREATE TABLE shipping_addresses (
    id serial PRIMARY KEY,
    customer_id integer NOT NULL REFERENCES customers(id) ON DELETE CASCADE,
    address_line1 varchar(200) NOT NULL,
    address_line2 varchar(200),
    city varchar(100) NOT NULL,
    state varchar(100),
    postal_code varchar(20) NOT NULL,
    country varchar(100) NOT NULL DEFAULT 'USA',
    created_at timestamp NOT NULL DEFAULT now()
);

CREATE TABLE orders (
    id integer NOT NULL DEFAULT nextval('seq_orders_id') PRIMARY KEY,
    customer_id integer NOT NULL REFERENCES customers(id) ON DELETE CASCADE,
    status varchar(30) NOT NULL DEFAULT 'pending',
    total_amount numeric(12,2) NOT NULL CHECK (total_amount >= 0),
    placed_at timestamp with time zone NOT NULL DEFAULT now(),
    shipped_at timestamp with time zone,
    shipping_address_id integer NOT NULL REFERENCES shipping_addresses(id) ON DELETE CASCADE,
    billing_address json,
    payment_method varchar(50),
    notes text
);

CREATE TABLE order_items (
    id integer NOT NULL DEFAULT nextval('seq_order_items_id') PRIMARY KEY,
    order_id integer NOT NULL REFERENCES orders(id) ON DELETE CASCADE,
    product_id integer NOT NULL REFERENCES products(id),
    quantity integer NOT NULL CHECK (quantity > 0),
    unit_price numeric(10,2) NOT NULL CHECK (unit_price >= 0),
    discount numeric(5,2) NOT NULL DEFAULT 0 CHECK (discount >= 0 AND discount <= unit_price * quantity)
);

CREATE TABLE reviews (
    id integer NOT NULL DEFAULT nextval('seq_reviews_id') PRIMARY KEY,
    customer_id integer NOT NULL REFERENCES customers(id) ON DELETE CASCADE,
    product_id integer NOT NULL REFERENCES products(id) ON DELETE CASCADE,
    rating smallint NOT NULL CHECK (rating >= 1 AND rating <= 5),
    review_text text,
    created_at timestamp with time zone NOT NULL DEFAULT now(),
    CONSTRAINT unique_review_per_customer_per_product UNIQUE (customer_id, product_id)
);

CREATE TABLE payments (
    id serial PRIMARY KEY,
    order_id integer NOT NULL REFERENCES orders(id) ON DELETE CASCADE,
    payment_amount numeric(12,2) NOT NULL CHECK (payment_amount >= 0),
    payment_date timestamp NOT NULL DEFAULT now(),
    payment_provider varchar(100) NOT NULL,
    transaction_id varchar(255) UNIQUE
);

CREATE TABLE departments (
    id integer NOT NULL DEFAULT nextval('seq_departments_id') PRIMARY KEY,
    name varchar(100) NOT NULL UNIQUE,
    location varchar(100),
    created_at timestamp NOT NULL DEFAULT now(),
    is_active boolean NOT NULL DEFAULT true
);

CREATE TABLE employees (
    id integer NOT NULL DEFAULT nextval('seq_employees_id') PRIMARY KEY,
    first_name varchar(100) NOT NULL,
    last_name varchar(100) NOT NULL,
    email varchar(255) NOT NULL UNIQUE,
    department_id integer REFERENCES departments(id) ON DELETE CASCADE,
    hire_date date NOT NULL,
    salary numeric(12,2) NOT NULL CHECK (salary >= 0),
    manager_id integer REFERENCES employees(id) ON DELETE CASCADE
);

CREATE TABLE employee_departments (
    employee_id integer NOT NULL REFERENCES employees(id) ON DELETE CASCADE,
    department_id integer NOT NULL REFERENCES departments(id) ON DELETE CASCADE,
    assigned_at date NOT NULL DEFAULT CURRENT_DATE,
    PRIMARY KEY (employee_id, department_id)
);

CREATE VIEW customer_order_summary AS
 SELECT c.id AS customer_id,
        c.username AS user_name,
        COUNT(o.id) AS total_orders,
        COALESCE(SUM(o.total_amount),0) AS total_spent,
        MAX(o.placed_at) AS last_order_date
   FROM customers c
   LEFT JOIN orders o ON o.customer_id = c.id
  GROUP BY c.id, c.username;

CREATE VIEW employee_hierarchy AS
 WITH RECURSIVE mgr AS (
     SELECT id, first_name, last_name, manager_id, 1 AS level
       FROM employees
      WHERE manager_id IS NULL
     UNION ALL
     SELECT e.id, e.first_name, e.last_name, e.manager_id, mgr.level + 1
       FROM employees e
       JOIN mgr ON e.manager_id = mgr.id
 )
 SELECT id, first_name, last_name, manager_id, level
   FROM mgr;

CREATE INDEX idx_orders_customer_id ON orders (customer_id);
CREATE INDEX idx_order_items_order_id ON order_items (order_id);
CREATE INDEX idx_order_items_product_id ON order_items (product_id);
CREATE INDEX idx_products_sku_lower ON products (lower(sku));
CREATE INDEX idx_reviews_product_id_rating ON reviews (product_id, rating DESC);
CREATE INDEX idx_categories_parent_category ON categories (parent_category);
CREATE INDEX idx_customers_username_lower ON customers (lower(username));
CREATE INDEX idx_departments_location ON departments (location);
CREATE INDEX idx_employees_last_name ON employees (last_name);

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE customers TO ecom_admin;
GRANT SELECT, UPDATE ON TABLE customers TO ecom_user;
GRANT SELECT ON TABLE customers TO ecom_readonly;
GRANT SELECT, INSERT ON TABLE customers TO ecom_api_user;

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE orders TO ecom_admin;
GRANT SELECT, INSERT ON TABLE orders TO ecom_user;
GRANT SELECT ON TABLE orders TO ecom_readonly;
GRANT SELECT, INSERT ON TABLE orders TO ecom_api_user;

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE products TO ecom_admin;
GRANT SELECT ON TABLE products TO ecom_user;
GRANT SELECT ON TABLE products TO ecom_readonly;
GRANT SELECT, INSERT ON TABLE products TO ecom_api_user;

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE order_items TO ecom_admin;
GRANT SELECT, INSERT ON TABLE order_items TO ecom_user;
GRANT SELECT ON TABLE order_items TO ecom_readonly;
GRANT SELECT, INSERT ON TABLE order_items TO ecom_api_user;

GRANT SELECT, INSERT, DELETE ON TABLE reviews TO ecom_admin;
GRANT SELECT, INSERT ON TABLE reviews TO ecom_user;
GRANT SELECT ON TABLE reviews TO ecom_readonly;

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE categories TO ecom_admin;
GRANT SELECT ON TABLE categories TO ecom_user;
GRANT SELECT ON TABLE categories TO ecom_readonly;

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE payments TO ecom_admin;
GRANT SELECT ON TABLE payments TO ecom_user;
GRANT SELECT ON TABLE payments TO ecom_readonly;

GRANT SELECT ON TABLE shipping_addresses TO ecom_admin;
GRANT SELECT, INSERT ON TABLE shipping_addresses TO ecom_user;
GRANT SELECT ON TABLE shipping_addresses TO ecom_readonly;

GRANT SELECT, INSERT, UPDATE ON TABLE departments TO ecom_admin;
GRANT SELECT ON TABLE departments TO ecom_user;
GRANT SELECT ON TABLE departments TO ecom_readonly;

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE employees TO ecom_admin;
GRANT SELECT, INSERT ON TABLE employees TO ecom_user;
GRANT SELECT ON TABLE employees TO ecom_readonly;

GRANT SELECT ON customer_order_summary TO ecom_admin, ecom_user, ecom_readonly;
GRANT SELECT ON employee_hierarchy TO ecom_admin, ecom_user, ecom_readonly;

GRANT USAGE, SELECT ON SEQUENCE seq_customers_id TO ecom_admin, ecom_user;
GRANT USAGE ON SEQUENCE seq_products_id TO ecom_admin, ecom_user;
GRANT USAGE ON SEQUENCE seq_orders_id TO ecom_admin, ecom_user;
GRANT USAGE ON SEQUENCE seq_order_items_id TO ecom_admin, ecom_user;
GRANT USAGE ON SEQUENCE seq_reviews_id TO ecom_admin, ecom_user;
GRANT USAGE ON SEQUENCE seq_categories_id TO ecom_admin, ecom_user;
GRANT USAGE ON SEQUENCE seq_departments_id TO ecom_admin, ecom_user;
GRANT USAGE ON SEQUENCE seq_employees_id TO ecom_admin, ecom_user;

-- End of migration script