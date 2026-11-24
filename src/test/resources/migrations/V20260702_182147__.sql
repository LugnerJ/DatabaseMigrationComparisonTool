DROP SCHEMA IF EXISTS ecommerce CASCADE;
CREATE SCHEMA ecommerce;
DROP USER IF EXISTS reporting_user;
DROP USER IF EXISTS app_user;
DROP USER IF EXISTS admin_user;
CREATE USER admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
REVOKE ALL ON SCHEMA ecommerce FROM PUBLIC;
GRANT USAGE ON SCHEMA ecommerce TO admin_user;
GRANT USAGE ON SCHEMA ecommerce TO app_user;
GRANT USAGE ON SCHEMA ecommerce TO reporting_user;
CREATE TYPE ecommerce.order_status AS ENUM (
    'pending',
    'processed',
    'shipped',
    'delivered',
    'cancelled'
);
CREATE TABLE ecommerce.departments (
    department_id BIGSERIAL PRIMARY KEY,
    name TEXT NOT NULL UNIQUE,
    location TEXT NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT now()
);
CREATE TABLE ecommerce.employees (
    employee_id BIGSERIAL PRIMARY KEY,
    department_id BIGINT NOT NULL,
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    email TEXT NOT NULL UNIQUE,
    hire_date DATE NOT NULL DEFAULT CURRENT_DATE,
    salary NUMERIC(10,2) NOT NULL DEFAULT 0.00,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    manager_id BIGINT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    CONSTRAINT fk_employees_department FOREIGN KEY(department_id) REFERENCES ecommerce.departments(department_id),
    CONSTRAINT fk_employees_manager FOREIGN KEY(manager_id) REFERENCES ecommerce.employees(employee_id)
);
CREATE TABLE ecommerce.salary_history (
    history_id BIGSERIAL PRIMARY KEY,
    employee_id BIGINT NOT NULL,
    changed_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    old_salary NUMERIC(10,2),
    new_salary NUMERIC(10,2),
    changed_by BIGINT NOT NULL,
    CONSTRAINT fk_salary_history_employee FOREIGN KEY(employee_id) REFERENCES ecommerce.employees(employee_id),
    CONSTRAINT fk_salary_history_changer FOREIGN KEY(changed_by) REFERENCES ecommerce.employees(employee_id)
);
CREATE TABLE ecommerce.customers (
    customer_id BIGSERIAL PRIMARY KEY,
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    email TEXT NOT NULL UNIQUE,
    phone TEXT,
    address TEXT,
    city TEXT,
    country TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT now()
);
CREATE TABLE ecommerce.products (
    product_id BIGSERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    description TEXT,
    price NUMERIC(12,2) NOT NULL DEFAULT 0.00,
    sku TEXT NOT NULL UNIQUE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT now()
);
CREATE TABLE ecommerce.warehouses (
    warehouse_id BIGSERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    location TEXT NOT NULL,
    capacity INTEGER NOT NULL DEFAULT 0,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT now()
);
CREATE TABLE ecommerce.stock_levels (
    stock_level_id BIGSERIAL PRIMARY KEY,
    product_id BIGINT NOT NULL,
    warehouse_id BIGINT NOT NULL,
    quantity INTEGER NOT NULL DEFAULT 0,
    last_updated TIMESTAMPTZ NOT NULL DEFAULT now(),
    CONSTRAINT fk_stock_product FOREIGN KEY(product_id) REFERENCES ecommerce.products(product_id),
    CONSTRAINT fk_stock_warehouse FOREIGN KEY(warehouse_id) REFERENCES ecommerce.warehouses(warehouse_id)
);
CREATE TABLE ecommerce.orders (
    order_id BIGSERIAL PRIMARY KEY,
    customer_id BIGINT NOT NULL,
    order_date DATE NOT NULL DEFAULT CURRENT_DATE,
    status ecommerce.order_status NOT NULL DEFAULT 'pending',
    total_amount NUMERIC(12,2) NOT NULL DEFAULT 0.00,
    created_by BIGINT NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    CONSTRAINT fk_orders_customer FOREIGN KEY(customer_id) REFERENCES ecommerce.customers(customer_id),
    CONSTRAINT fk_orders_creator FOREIGN KEY(created_by) REFERENCES ecommerce.employees(employee_id)
);
CREATE TABLE ecommerce.order_items (
    order_item_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT NOT NULL,
    product_id BIGINT NOT NULL,
    quantity INTEGER NOT NULL DEFAULT 1,
    unit_price NUMERIC(12,2) NOT NULL DEFAULT 0.00,
    discount NUMERIC(5,2) NOT NULL DEFAULT 0.00,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    CONSTRAINT fk_order_items_order FOREIGN KEY(order_id) REFERENCES ecommerce.orders(order_id),
    CONSTRAINT fk_order_items_product FOREIGN KEY(product_id) REFERENCES ecommerce.products(product_id)
);
CREATE TABLE ecommerce.shipments (
    shipment_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT NOT NULL,
    shipped_date DATE,
    estimated_arrival DATE,
    carrier TEXT,
    tracking_number TEXT,
    status TEXT NOT NULL DEFAULT 'pending',
    created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    CONSTRAINT fk_shipments_order FOREIGN KEY(order_id) REFERENCES ecommerce.orders(order_id)
);
CREATE TABLE ecommerce.logs (
    log_id BIGSERIAL PRIMARY KEY,
    table_name TEXT NOT NULL,
    operation TEXT NOT NULL,
    record_id BIGINT,
    changed_data TEXT NOT NULL,
    changed_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    changed_by BIGINT,
    CONSTRAINT fk_logs_changer FOREIGN KEY(changed_by) REFERENCES ecommerce.employees(employee_id)
);
CREATE TABLE ecommerce.invoices (
    invoice_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT NOT NULL,
    invoice_date DATE NOT NULL DEFAULT CURRENT_DATE,
    due_date DATE NOT NULL,
    total_amount NUMERIC(12,2) NOT NULL DEFAULT 0.00,
    status TEXT NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    CONSTRAINT fk_invoices_order FOREIGN KEY(order_id) REFERENCES ecommerce.orders(order_id)
);
CREATE TABLE ecommerce.payments (
    payment_id BIGSERIAL PRIMARY KEY,
    invoice_id BIGINT NOT NULL,
    payment_date DATE NOT NULL DEFAULT CURRENT_DATE,
    amount NUMERIC(12,2) NOT NULL DEFAULT 0.00,
    method TEXT NOT NULL,
    reference TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    CONSTRAINT fk_payments_invoice FOREIGN KEY(invoice_id) REFERENCES ecommerce.invoices(invoice_id)
);
CREATE TABLE ecommerce.categories (
    category_id BIGSERIAL PRIMARY KEY,
    name TEXT NOT NULL UNIQUE,
    description TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT now()
);
CREATE TABLE ecommerce.product_categories (
    product_id BIGINT NOT NULL,
    category_id BIGINT NOT NULL,
    assigned_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    CONSTRAINT pk_product_categories PRIMARY KEY(product_id,category_id),
    CONSTRAINT fk_prod_cat_product FOREIGN KEY(product_id) REFERENCES ecommerce.products(product_id),
    CONSTRAINT fk_prod_cat_category FOREIGN KEY(category_id) REFERENCES ecommerce.categories(category_id)
);
CREATE TABLE ecommerce.promotions (
    promotion_id BIGSERIAL PRIMARY KEY,
    code TEXT NOT NULL UNIQUE,
    discount_percent NUMERIC(5,2) NOT NULL DEFAULT 0.00,
    active BOOLEAN NOT NULL DEFAULT TRUE,
    start_date DATE NOT NULL,
    end_date DATE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT now()
);
CREATE TABLE ecommerce.order_promotions (
    order_id BIGINT NOT NULL,
    promotion_id BIGINT NOT NULL,
    applied_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    CONSTRAINT pk_order_promotions PRIMARY KEY(order_id,promotion_id),
    CONSTRAINT fk_order_promotions_order FOREIGN KEY(order_id) REFERENCES ecommerce.orders(order_id),
    CONSTRAINT fk_order_promotions_promo FOREIGN KEY(promotion_id) REFERENCES ecommerce.promotions(promotion_id)
);
CREATE INDEX idx_departments_name ON ecommerce.departments(name);
CREATE INDEX idx_employees_department ON ecommerce.employees(department_id);
CREATE INDEX idx_employees_manager ON ecommerce.employees(manager_id);
CREATE INDEX idx_salary_history_employee ON ecommerce.salary_history(employee_id);
CREATE INDEX idx_customers_email ON ecommerce.customers(email);
CREATE INDEX idx_products_sku ON ecommerce.products(sku);
CREATE INDEX idx_stock_levels_product ON ecommerce.stock_levels(product_id);
CREATE INDEX idx_stock_levels_warehouse ON ecommerce.stock_levels(warehouse_id);
CREATE INDEX idx_orders_customer ON ecommerce.orders(customer_id);
CREATE INDEX idx_orders_creator ON ecommerce.orders(created_by);
CREATE INDEX idx_order_items_order ON ecommerce.order_items(order_id);
CREATE INDEX idx_order_items_product ON ecommerce.order_items(product_id);
CREATE INDEX idx_shipments_order ON ecommerce.shipments(order_id);
CREATE INDEX idx_logs_table ON ecommerce.logs(table_name);
CREATE INDEX idx_invoices_order ON ecommerce.invoices(order_id);
CREATE INDEX idx_payments_invoice ON ecommerce.payments(invoice_id);
CREATE INDEX idx_product_categories_cat ON ecommerce.product_categories(category_id);
CREATE INDEX idx_order_promotions_promo ON ecommerce.order_promotions(promotion_id);
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA ecommerce TO admin_user;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA ecommerce TO admin_user;
GRANT SELECT,INSERT,UPDATE,DELETE ON ALL TABLES IN SCHEMA ecommerce TO app_user;
GRANT USAGE,SELECT ON ALL SEQUENCES IN SCHEMA ecommerce TO app_user;
GRANT SELECT ON ALL TABLES IN SCHEMA ecommerce TO reporting_user;
GRANT USAGE,SELECT ON ALL SEQUENCES IN SCHEMA ecommerce TO reporting_user;