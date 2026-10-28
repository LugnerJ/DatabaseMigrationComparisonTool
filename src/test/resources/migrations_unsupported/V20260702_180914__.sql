DROP USER IF EXISTS reporting_user;
DROP USER IF EXISTS analytics_user;
DROP USER IF EXISTS app_user;
DROP SCHEMA IF EXISTS ecommerce CASCADE;

CREATE SCHEMA ecommerce;

CREATE USER app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analytics_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TYPE ecommerce.order_status AS ENUM (
    'pending',
    'processing',
    'shipped',
    'delivered',
    'cancelled'
);

CREATE TABLE ecommerce.customers (
    customer_id BIGSERIAL PRIMARY KEY,
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    email TEXT NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (email)
);

CREATE INDEX IF NOT EXISTS idx_customers_lower_email ON ecommerce.customers ((lower(email)));

CREATE TABLE ecommerce.products (
    product_id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    description TEXT,
    price NUMERIC(10,2) NOT NULL CHECK (price >= 0),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (name)
);

CREATE INDEX IF NOT EXISTS idx_products_name_lower ON ecommerce.products ((lower(name)));

CREATE TABLE ecommerce.staff (
    staff_id BIGSERIAL PRIMARY KEY,
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    email TEXT NOT NULL,
    role TEXT NOT NULL,
    hire_date DATE NOT NULL,
    salary NUMERIC(12,2) NOT NULL CHECK (salary >= 0),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (email)
);

CREATE INDEX IF NOT EXISTS idx_staff_email_lower ON ecommerce.staff ((lower(email)));

CREATE TABLE ecommerce.warehouses (
    warehouse_id SERIAL PRIMARY KEY,
    location TEXT NOT NULL,
    capacity INT NOT NULL CHECK (capacity >= 0),
    manager_id BIGINT REFERENCES ecommerce.staff (staff_id),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE ecommerce.categories (
    category_id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    parent_category_id INT REFERENCES ecommerce.categories (category_id),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (name)
);

CREATE TABLE ecommerce.suppliers (
    supplier_id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    contact_email TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (name)
);

CREATE TABLE ecommerce.orders (
    order_id BIGSERIAL PRIMARY KEY,
    customer_id BIGINT NOT NULL REFERENCES ecommerce.customers (customer_id),
    status ecommerce.order_status NOT NULL DEFAULT 'pending',
    total_amount NUMERIC(12,2) NOT NULL CHECK (total_amount >= 0),
    order_date DATE NOT NULL DEFAULT CURRENT_DATE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX IF NOT EXISTS idx_orders_customer_id ON ecommerce.orders (customer_id);

CREATE TABLE ecommerce.order_items (
    order_id BIGINT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL CHECK (quantity > 0),
    unit_price NUMERIC(10,2) NOT NULL CHECK (unit_price >= 0),
    discount NUMERIC(5,2) DEFAULT 0 CHECK (discount >= 0 AND discount <= 100),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (order_id, product_id),
    FOREIGN KEY (order_id) REFERENCES ecommerce.orders (order_id),
    FOREIGN KEY (product_id) REFERENCES ecommerce.products (product_id)
);

CREATE INDEX IF NOT EXISTS idx_order_items_order_id ON ecommerce.order_items (order_id);
CREATE INDEX IF NOT EXISTS idx_order_items_product_id ON ecommerce.order_items (product_id);

CREATE TABLE ecommerce.inventory (
    inventory_id SERIAL PRIMARY KEY,
    product_id INT NOT NULL REFERENCES ecommerce.products (product_id),
    warehouse_id INT NOT NULL REFERENCES ecommerce.warehouses (warehouse_id),
    stock INT NOT NULL CHECK (stock >= 0),
    last_restocked TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX IF NOT EXISTS idx_inventory_product_warehouse ON ecommerce.inventory (product_id, warehouse_id);

CREATE TABLE ecommerce.product_categories (
    product_id INT NOT NULL REFERENCES ecommerce.products (product_id),
    category_id INT NOT NULL REFERENCES ecommerce.categories (category_id),
    PRIMARY KEY (product_id, category_id)
);

CREATE TABLE ecommerce.supplier_products (
    supplier_id INT NOT NULL REFERENCES ecommerce.suppliers (supplier_id),
    product_id INT NOT NULL REFERENCES ecommerce.products (product_id),
    supply_price NUMERIC(10,2) NOT NULL CHECK (supply_price >= 0),
    available_since DATE NOT NULL DEFAULT CURRENT_DATE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (supplier_id, product_id)
);

REVOKE ALL ON SCHEMA ecommerce FROM PUBLIC;
GRANT USAGE ON SCHEMA ecommerce TO app_user, analytics_user, reporting_user;
REVOKE ALL ON ALL TABLES IN SCHEMA ecommerce FROM PUBLIC;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA ecommerce TO app_user;
GRANT SELECT ON ALL TABLES IN SCHEMA ecommerce TO analytics_user, reporting_user;
REVOKE ALL ON ALL SEQUENCES IN SCHEMA ecommerce FROM PUBLIC;
GRANT USAGE ON ALL SEQUENCES IN SCHEMA ecommerce TO app_user;

REVOKE ALL ON TYPE ecommerce.order_status FROM PUBLIC;
GRANT USAGE ON TYPE ecommerce.order_status TO app_user, analytics_user, reporting_user;