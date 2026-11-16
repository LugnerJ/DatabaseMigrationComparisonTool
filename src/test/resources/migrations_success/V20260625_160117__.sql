CREATE SCHEMA sales;
CREATE SCHEMA hr;
CREATE USER sales_manager PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER hr_manager PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE sales.customers (
    customer_id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT now()
);
CREATE TABLE sales.products (
    product_id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    description TEXT,
    price NUMERIC(10,2) NOT NULL CHECK (price >= 0),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT now()
);
CREATE TABLE sales.orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INTEGER NOT NULL REFERENCES sales.customers(customer_id) ON DELETE CASCADE,
    order_date DATE NOT NULL,
    status TEXT NOT NULL
);
CREATE TABLE sales.order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INTEGER NOT NULL REFERENCES sales.orders(order_id) ON DELETE CASCADE,
    product_id INTEGER NOT NULL REFERENCES sales.products(product_id) ON DELETE RESTRICT,
    quantity INTEGER NOT NULL CHECK (quantity > 0),
    price NUMERIC(10,2) NOT NULL CHECK (price >= 0)
);
CREATE TABLE hr.departments (
    department_id SERIAL PRIMARY KEY,
    name TEXT NOT NULL UNIQUE
);
CREATE TABLE hr.employees (
    employee_id SERIAL PRIMARY KEY,
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL,
    department_id INTEGER NOT NULL REFERENCES hr.departments(department_id) ON DELETE RESTRICT,
    hired_on DATE NOT NULL,
    salary NUMERIC(12,2) CHECK (salary >= 0)
);
CREATE INDEX idx_sales_orders_customer_id ON sales.orders(customer_id);
CREATE INDEX idx_sales_order_items_product_id ON sales.order_items(product_id);
CREATE INDEX idx_hr_employees_department_id ON hr.employees(department_id);
GRANT USAGE ON SCHEMA sales TO sales_manager, app_user;
GRANT USAGE ON SCHEMA hr TO hr_manager, app_user;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA sales TO sales_manager;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA sales TO sales_manager;
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA sales TO app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA sales TO app_user;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA hr TO hr_manager;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA hr TO hr_manager;
GRANT SELECT ON ALL TABLES IN SCHEMA hr TO app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA hr TO app_user;