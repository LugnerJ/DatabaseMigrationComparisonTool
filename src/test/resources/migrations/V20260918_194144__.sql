DROP TABLE IF EXISTS public.order_items CASCADE;
DROP TABLE IF EXISTS public.orders CASCADE;
DROP TABLE IF EXISTS public.inventory CASCADE;
DROP TABLE IF EXISTS public.product_categories CASCADE;
DROP TABLE IF EXISTS public.products CASCADE;
DROP TABLE IF EXISTS public.customers CASCADE;
DROP TABLE IF EXISTS public.audit_logs CASCADE;
DROP ROLE IF EXISTS app_admin;
DROP ROLE IF EXISTS app_user;
DROP ROLE IF EXISTS app_readonly;

CREATE ROLE app_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' SUPERUSER CREATEROLE CREATEDB;
CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' NOSUPERUSER NOCREATEROLE NOCREATEDB;
CREATE ROLE app_readonly WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' NOSUPERUSER NOCREATEROLE NOCREATEDB;

CREATE TABLE public.customers (
  customer_id SERIAL PRIMARY KEY,
  first_name VARCHAR(100) NOT NULL,
  last_name VARCHAR(100) NOT NULL,
  email VARCHAR(150) UNIQUE NOT NULL,
  phone_number VARCHAR(20),
  street_address VARCHAR(255),
  city VARCHAR(100),
  state_province VARCHAR(100),
  postal_code VARCHAR(20),
  country VARCHAR(100),
  date_of_birth DATE,
  registration_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  is_active BOOLEAN DEFAULT TRUE,
  customer_tier VARCHAR(50) DEFAULT 'standard'
);

CREATE TABLE public.product_categories (
  category_id SERIAL PRIMARY KEY,
  category_name VARCHAR(100) UNIQUE NOT NULL,
  category_description TEXT,
  parent_category_id INTEGER REFERENCES public.product_categories(category_id),
  is_active BOOLEAN DEFAULT TRUE,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE public.products (
  product_id SERIAL PRIMARY KEY,
  product_name VARCHAR(200) NOT NULL,
  product_description TEXT,
  category_id INTEGER NOT NULL REFERENCES public.product_categories(category_id),
  sku VARCHAR(50) UNIQUE NOT NULL,
  base_price NUMERIC(12, 2) NOT NULL,
  discount_percentage NUMERIC(5, 2) DEFAULT 0,
  tax_rate NUMERIC(5, 2) DEFAULT 0,
  is_available BOOLEAN DEFAULT TRUE,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE public.inventory (
  inventory_id SERIAL PRIMARY KEY,
  product_id INTEGER NOT NULL REFERENCES public.products(product_id),
  warehouse_location VARCHAR(100),
  quantity_on_hand INTEGER DEFAULT 0,
  reorder_level INTEGER DEFAULT 10,
  reorder_quantity INTEGER DEFAULT 50,
  last_restocked TIMESTAMP WITH TIME ZONE,
  is_discontinued BOOLEAN DEFAULT FALSE,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE public.orders (
  order_id SERIAL PRIMARY KEY,
  customer_id INTEGER NOT NULL REFERENCES public.customers(customer_id),
  order_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  shipping_address VARCHAR(500),
  billing_address VARCHAR(500),
  order_status VARCHAR(50) DEFAULT 'pending',
  subtotal NUMERIC(14, 2) DEFAULT 0,
  tax_amount NUMERIC(14, 2) DEFAULT 0,
  shipping_cost NUMERIC(14, 2) DEFAULT 0,
  total_amount NUMERIC(14, 2) DEFAULT 0,
  payment_method VARCHAR(50),
  tracking_number VARCHAR(100),
  estimated_delivery_date DATE,
  actual_delivery_date DATE,
  notes TEXT,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE public.order_items (
  order_item_id SERIAL PRIMARY KEY,
  order_id INTEGER NOT NULL REFERENCES public.orders(order_id),
  product_id INTEGER NOT NULL REFERENCES public.products(product_id),
  quantity_ordered INTEGER NOT NULL,
  unit_price NUMERIC(12, 2) NOT NULL,
  line_discount_percentage NUMERIC(5, 2) DEFAULT 0,
  line_tax_rate NUMERIC(5, 2) DEFAULT 0,
  line_total NUMERIC(14, 2) NOT NULL,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE public.audit_logs (
  log_id SERIAL PRIMARY KEY,
  table_name VARCHAR(100) NOT NULL,
  record_id INTEGER,
  action VARCHAR(20) NOT NULL,
  old_values JSON,
  new_values JSON,
  modified_by VARCHAR(100),
  modification_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  ip_address VARCHAR(45),
  user_agent TEXT
);

CREATE INDEX idx_customers_email ON public.customers(email);
CREATE INDEX idx_customers_registration_date ON public.customers(registration_date);
CREATE INDEX idx_products_category ON public.products(category_id);
CREATE INDEX idx_products_sku ON public.products(sku);
CREATE INDEX idx_inventory_product ON public.inventory(product_id);
CREATE INDEX idx_orders_customer ON public.orders(customer_id);
CREATE INDEX idx_orders_order_date ON public.orders(order_date);
CREATE INDEX idx_orders_status ON public.orders(order_status);
CREATE INDEX idx_order_items_order ON public.order_items(order_id);
CREATE INDEX idx_order_items_product ON public.order_items(product_id);
CREATE INDEX idx_audit_logs_table_record ON public.audit_logs(table_name, record_id);
CREATE INDEX idx_audit_logs_timestamp ON public.audit_logs(modification_timestamp);

GRANT USAGE ON SCHEMA public TO app_admin, app_user, app_readonly;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO app_admin;
GRANT SELECT, INSERT, UPDATE ON public.customers TO app_user;
GRANT SELECT, INSERT, UPDATE ON public.products TO app_user;
GRANT SELECT, INSERT, UPDATE ON public.product_categories TO app_user;
GRANT SELECT, INSERT, UPDATE ON public.orders TO app_user;
GRANT SELECT, INSERT, UPDATE ON public.order_items TO app_user;
GRANT SELECT, INSERT ON public.audit_logs TO app_user;
GRANT SELECT ON public.customers TO app_readonly;
GRANT SELECT ON public.products TO app_readonly;
GRANT SELECT ON public.product_categories TO app_readonly;
GRANT SELECT ON public.inventory TO app_readonly;
GRANT SELECT ON public.orders TO app_readonly;
GRANT SELECT ON public.order_items TO app_readonly;
GRANT SELECT ON public.audit_logs TO app_readonly;
GRANT USAGE ON ALL SEQUENCES IN SCHEMA public TO app_user;
GRANT USAGE ON ALL SEQUENCES IN SCHEMA public TO app_readonly;

ALTER TABLE public.customers OWNER TO app_admin;
ALTER TABLE public.products OWNER TO app_admin;
ALTER TABLE public.product_categories OWNER TO app_admin;
ALTER TABLE public.inventory OWNER TO app_admin;
ALTER TABLE public.orders OWNER TO app_admin;
ALTER TABLE public.order_items OWNER TO app_admin;
ALTER TABLE public.audit_logs OWNER TO app_admin;