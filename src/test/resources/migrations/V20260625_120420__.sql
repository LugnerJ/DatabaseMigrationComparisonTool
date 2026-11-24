CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analytics_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE SCHEMA sales;
CREATE SCHEMA hr;
CREATE SEQUENCE sales.customer_id_seq START WITH 1000 INCREMENT BY 1 NO MINVALUE NO MAXVALUE CACHE 1;
CREATE TABLE sales.customers (
    customer_id integer NOT NULL DEFAULT nextval('sales.customer_id_seq'),
    first_name varchar(50) NOT NULL,
    last_name varchar(50) NOT NULL,
    email varchar(100) UNIQUE NOT NULL,
    created_at timestamptz NOT NULL DEFAULT now(),
    PRIMARY KEY (customer_id)
);
CREATE TABLE hr.departments (
    department_id serial PRIMARY KEY,
    department_name varchar(100) NOT NULL UNIQUE
);
CREATE TABLE hr.employees (
    employee_id serial PRIMARY KEY,
    first_name varchar(50) NOT NULL,
    last_name varchar(50) NOT NULL,
    email varchar(100) UNIQUE NOT NULL,
    department_id integer NOT NULL REFERENCES hr.departments(department_id) ON UPDATE CASCADE ON DELETE RESTRICT,
    hire_date date NOT NULL CHECK (hire_date <= CURRENT_DATE)
);
CREATE TABLE sales.orders (
    order_id bigserial PRIMARY KEY,
    customer_id integer NOT NULL REFERENCES sales.customers(customer_id) ,
    order_total numeric(10,2) NOT NULL CHECK (order_total >= 0),
    order_date date NOT NULL DEFAULT CURRENT_DATE,
    status varchar(20) NOT NULL CHECK (status IN ('pending','shipped','delivered','cancelled'))
);
CREATE INDEX idx_sales_orders_customer_id ON sales.orders(customer_id);
CREATE INDEX idx_hr_employees_department_id ON hr.employees(department_id);
CREATE VIEW sales.monthly_sales AS
    SELECT date_trunc('month', order_date) AS month, SUM(order_total) AS total_sales
    FROM sales.orders
    GROUP BY month;
REVOKE ALL ON SCHEMA sales FROM PUBLIC;
REVOKE ALL ON SCHEMA hr FROM PUBLIC;
GRANT USAGE ON SCHEMA sales TO app_user, analytics_user;
GRANT USAGE ON SCHEMA hr TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA sales TO app_user;
GRANT SELECT ON ALL TABLES IN SCHEMA sales TO analytics_user;
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA hr TO app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA sales TO app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA hr TO app_user;
GRANT SELECT ON sales.monthly_sales TO analytics_user;