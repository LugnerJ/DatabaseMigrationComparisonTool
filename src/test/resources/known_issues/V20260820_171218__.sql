DROP DATABASE IF EXISTS complex_migration_db;
CREATE DATABASE complex_migration_db;

DO $$ BEGIN
  IF NOT EXISTS (SELECT FROM pg_user WHERE usename = 'app_admin') THEN
    CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
  END IF;
END $$;

DO $$ BEGIN
  IF NOT EXISTS (SELECT FROM pg_user WHERE usename = 'app_readonly') THEN
    CREATE USER app_readonly WITH PASSWORD 'iAmAHighlySecure!Password!1';
  END IF;
END $$;

DO $$ BEGIN
  IF NOT EXISTS (SELECT FROM pg_user WHERE usename = 'app_developer') THEN
    CREATE USER app_developer WITH PASSWORD 'iAmAHighlySecure!Password!1';
  END IF;
END $$;

GRANT CONNECT ON DATABASE complex_migration_db TO app_admin;
GRANT CONNECT ON DATABASE complex_migration_db TO app_readonly;
GRANT CONNECT ON DATABASE complex_migration_db TO app_developer;

CREATE SCHEMA IF NOT EXISTS application_schema;
CREATE SCHEMA IF NOT EXISTS reporting_schema;
CREATE SCHEMA IF NOT EXISTS audit_schema;

GRANT USAGE ON SCHEMA application_schema TO app_admin;
GRANT USAGE ON SCHEMA application_schema TO app_readonly;
GRANT USAGE ON SCHEMA application_schema TO app_developer;
GRANT USAGE ON SCHEMA reporting_schema TO app_admin;
GRANT USAGE ON SCHEMA reporting_schema TO app_readonly;
GRANT USAGE ON SCHEMA audit_schema TO app_admin;

DROP TABLE IF EXISTS application_schema.users CASCADE;
CREATE TABLE application_schema.users (
  user_id BIGSERIAL PRIMARY KEY,
  username VARCHAR(255) NOT NULL UNIQUE,
  email VARCHAR(255) NOT NULL UNIQUE,
  first_name VARCHAR(100),
  last_name VARCHAR(100),
  password_hash VARCHAR(512) NOT NULL,
  is_active BOOLEAN DEFAULT TRUE,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  last_login_at TIMESTAMP WITH TIME ZONE
);

DROP TABLE IF EXISTS application_schema.roles CASCADE;
CREATE TABLE application_schema.roles (
  role_id BIGSERIAL PRIMARY KEY,
  role_name VARCHAR(100) NOT NULL UNIQUE,
  role_description TEXT,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

DROP TABLE IF EXISTS application_schema.permissions CASCADE;
CREATE TABLE application_schema.permissions (
  permission_id BIGSERIAL PRIMARY KEY,
  permission_name VARCHAR(150) NOT NULL UNIQUE,
  permission_description TEXT,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

DROP TABLE IF EXISTS application_schema.role_permissions CASCADE;
CREATE TABLE application_schema.role_permissions (
  role_permission_id BIGSERIAL PRIMARY KEY,
  role_id BIGINT NOT NULL REFERENCES application_schema.roles(role_id),
  permission_id BIGINT NOT NULL REFERENCES application_schema.permissions(permission_id),
  created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  UNIQUE(role_id, permission_id)
);

DROP TABLE IF EXISTS application_schema.user_roles CASCADE;
CREATE TABLE application_schema.user_roles (
  user_role_id BIGSERIAL PRIMARY KEY,
  user_id BIGINT NOT NULL REFERENCES application_schema.users(user_id),
  role_id BIGINT NOT NULL REFERENCES application_schema.roles(role_id),
  assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  assigned_by BIGINT,
  UNIQUE(user_id, role_id)
);

DROP TABLE IF EXISTS application_schema.products CASCADE;
CREATE TABLE application_schema.products (
  product_id BIGSERIAL PRIMARY KEY,
  product_name VARCHAR(255) NOT NULL,
  product_sku VARCHAR(100) NOT NULL UNIQUE,
  product_description TEXT,
  category VARCHAR(100),
  base_price NUMERIC(10, 2) NOT NULL,
  stock_quantity INTEGER DEFAULT 0,
  is_available BOOLEAN DEFAULT TRUE,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

DROP TABLE IF EXISTS application_schema.orders CASCADE;
CREATE TABLE application_schema.orders (
  order_id BIGSERIAL PRIMARY KEY,
  user_id BIGINT NOT NULL REFERENCES application_schema.users(user_id),
  order_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  total_amount NUMERIC(12, 2) NOT NULL,
  order_status VARCHAR(50) DEFAULT 'pending',
  shipping_address TEXT,
  billing_address TEXT,
  notes TEXT,
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

DROP TABLE IF EXISTS application_schema.order_items CASCADE;
CREATE TABLE application_schema.order_items (
  order_item_id BIGSERIAL PRIMARY KEY,
  order_id BIGINT NOT NULL REFERENCES application_schema.orders(order_id),
  product_id BIGINT NOT NULL REFERENCES application_schema.products(product_id),
  quantity INTEGER NOT NULL,
  unit_price NUMERIC(10, 2) NOT NULL,
  line_total NUMERIC(12, 2) GENERATED ALWAYS AS (quantity * unit_price) STORED,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

DROP TABLE IF EXISTS application_schema.inventory_logs CASCADE;
CREATE TABLE application_schema.inventory_logs (
  log_id BIGSERIAL PRIMARY KEY,
  product_id BIGINT NOT NULL REFERENCES application_schema.products(product_id),
  quantity_changed INTEGER NOT NULL,
  log_reason VARCHAR(255),
  created_by BIGINT,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

DROP TABLE IF EXISTS audit_schema.audit_logs CASCADE;
CREATE TABLE audit_schema.audit_logs (
  audit_id BIGSERIAL PRIMARY KEY,
  table_name VARCHAR(100) NOT NULL,
  operation VARCHAR(20) NOT NULL,
  user_id BIGINT,
  changed_data JSONB,
  audit_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  ip_address VARCHAR(45)
);

DROP TABLE IF EXISTS reporting_schema.sales_summary CASCADE;
CREATE TABLE reporting_schema.sales_summary (
  summary_id BIGSERIAL PRIMARY KEY,
  summary_date DATE NOT NULL UNIQUE,
  total_sales NUMERIC(14, 2) DEFAULT 0,
  total_orders INTEGER DEFAULT 0,
  total_items_sold INTEGER DEFAULT 0,
  average_order_value NUMERIC(10, 2) DEFAULT 0,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

DROP TABLE IF EXISTS reporting_schema.product_performance CASCADE;
CREATE TABLE reporting_schema.product_performance (
  performance_id BIGSERIAL PRIMARY KEY,
  product_id BIGINT NOT NULL REFERENCES application_schema.products(product_id),
  report_month DATE NOT NULL,
  units_sold INTEGER DEFAULT 0,
  revenue NUMERIC(12, 2) DEFAULT 0,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  UNIQUE(product_id, report_month)
);

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA application_schema TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA reporting_schema TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA audit_schema TO app_admin;

GRANT SELECT ON ALL TABLES IN SCHEMA application_schema TO app_readonly;
GRANT SELECT ON ALL TABLES IN SCHEMA reporting_schema TO app_readonly;

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA application_schema TO app_developer;
GRANT SELECT ON ALL TABLES IN SCHEMA reporting_schema TO app_developer;

GRANT USAGE ON ALL SEQUENCES IN SCHEMA application_schema TO app_admin;
GRANT USAGE ON ALL SEQUENCES IN SCHEMA reporting_schema TO app_admin;
GRANT USAGE ON ALL SEQUENCES IN SCHEMA audit_schema TO app_admin;

GRANT USAGE ON ALL SEQUENCES IN SCHEMA application_schema TO app_developer;
GRANT USAGE ON ALL SEQUENCES IN SCHEMA reporting_schema TO app_developer;

ALTER TABLE application_schema.users OWNER TO app_admin;
ALTER TABLE application_schema.roles OWNER TO app_admin;
ALTER TABLE application_schema.permissions OWNER TO app_admin;
ALTER TABLE application_schema.role_permissions OWNER TO app_admin;
ALTER TABLE application_schema.user_roles OWNER TO app_admin;
ALTER TABLE application_schema.products OWNER TO app_admin;
ALTER TABLE application_schema.orders OWNER TO app_admin;
ALTER TABLE application_schema.order_items OWNER TO app_admin;
ALTER TABLE application_schema.inventory_logs OWNER TO app_admin;
ALTER TABLE audit_schema.audit_logs OWNER TO app_admin;
ALTER TABLE reporting_schema.sales_summary OWNER TO app_admin;
ALTER TABLE reporting_schema.product_performance OWNER TO app_admin;

CREATE INDEX idx_users_username ON application_schema.users(username);
CREATE INDEX idx_users_email ON application_schema.users(email);
CREATE INDEX idx_users_created_at ON application_schema.users(created_at);
CREATE INDEX idx_orders_user_id ON application_schema.orders(user_id);
CREATE INDEX idx_orders_order_date ON application_schema.orders(order_date);
CREATE INDEX idx_orders_status ON application_schema.orders(order_status);
CREATE INDEX idx_order_items_order_id ON application_schema.order_items(order_id);
CREATE INDEX idx_order_items_product_id ON application_schema.order_items(product_id);
CREATE INDEX idx_products_category ON application_schema.products(category);
CREATE INDEX idx_products_sku ON application_schema.products(product_sku);
CREATE INDEX idx_inventory_logs_product_id ON application_schema.inventory_logs(product_id);
CREATE INDEX idx_inventory_logs_created_at ON application_schema.inventory_logs(created_at);
CREATE INDEX idx_audit_logs_table_name ON audit_schema.audit_logs(table_name);
CREATE INDEX idx_audit_logs_timestamp ON audit_schema.audit_logs(audit_timestamp);
CREATE INDEX idx_sales_summary_date ON reporting_schema.sales_summary(summary_date);
CREATE INDEX idx_product_performance_product ON reporting_schema.product_performance(product_id);

COMMIT;