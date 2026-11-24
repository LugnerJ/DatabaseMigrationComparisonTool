DROP DATABASE IF EXISTS migration_db;
CREATE DATABASE migration_db;

CREATE USER migration_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analytics_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT CONNECT ON DATABASE migration_db TO migration_user;
GRANT CONNECT ON DATABASE migration_db TO analytics_user;
GRANT CONNECT ON DATABASE migration_db TO reporting_user;

CREATE SCHEMA IF NOT EXISTS application_schema;
CREATE SCHEMA IF NOT EXISTS analytics_schema;
CREATE SCHEMA IF NOT EXISTS reporting_schema;

DROP TABLE IF EXISTS application_schema.users CASCADE;
CREATE TABLE application_schema.users (
  user_id BIGSERIAL PRIMARY KEY,
  username VARCHAR(255) NOT NULL UNIQUE,
  email VARCHAR(255) NOT NULL UNIQUE,
  first_name VARCHAR(100),
  last_name VARCHAR(100),
  is_active BOOLEAN DEFAULT TRUE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  last_login TIMESTAMP,
  password_hash VARCHAR(512) NOT NULL,
  account_status VARCHAR(50) DEFAULT 'active'
);

DROP TABLE IF EXISTS application_schema.organizations CASCADE;
CREATE TABLE application_schema.organizations (
  organization_id BIGSERIAL PRIMARY KEY,
  organization_name VARCHAR(255) NOT NULL,
  industry VARCHAR(100),
  country VARCHAR(100),
  city VARCHAR(100),
  established_year INTEGER,
  employee_count INTEGER,
  website_url VARCHAR(500),
  contact_email VARCHAR(255),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  is_verified BOOLEAN DEFAULT FALSE
);

DROP TABLE IF EXISTS application_schema.user_organization_mapping CASCADE;
CREATE TABLE application_schema.user_organization_mapping (
  mapping_id BIGSERIAL PRIMARY KEY,
  user_id BIGINT NOT NULL REFERENCES application_schema.users(user_id),
  organization_id BIGINT NOT NULL REFERENCES application_schema.organizations(organization_id),
  role VARCHAR(50) NOT NULL,
  permissions VARCHAR(500),
  assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  is_active BOOLEAN DEFAULT TRUE
);

DROP TABLE IF EXISTS application_schema.products CASCADE;
CREATE TABLE application_schema.products (
  product_id BIGSERIAL PRIMARY KEY,
  product_name VARCHAR(255) NOT NULL,
  product_description TEXT,
  organization_id BIGINT NOT NULL REFERENCES application_schema.organizations(organization_id),
  category VARCHAR(100),
  price NUMERIC(12, 2),
  stock_quantity INTEGER DEFAULT 0,
  sku VARCHAR(100) UNIQUE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  is_available BOOLEAN DEFAULT TRUE
);

DROP TABLE IF EXISTS application_schema.transactions CASCADE;
CREATE TABLE application_schema.transactions (
  transaction_id BIGSERIAL PRIMARY KEY,
  user_id BIGINT NOT NULL REFERENCES application_schema.users(user_id),
  product_id BIGINT NOT NULL REFERENCES application_schema.products(product_id),
  organization_id BIGINT NOT NULL REFERENCES application_schema.organizations(organization_id),
  transaction_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  quantity INTEGER NOT NULL,
  unit_price NUMERIC(12, 2) NOT NULL,
  total_amount NUMERIC(12, 2) NOT NULL,
  transaction_type VARCHAR(50),
  payment_method VARCHAR(50),
  transaction_status VARCHAR(50) DEFAULT 'completed'
);

DROP TABLE IF EXISTS analytics_schema.daily_metrics CASCADE;
CREATE TABLE analytics_schema.daily_metrics (
  metric_id BIGSERIAL PRIMARY KEY,
  organization_id BIGINT NOT NULL,
  metric_date DATE NOT NULL,
  total_transactions BIGINT DEFAULT 0,
  total_revenue NUMERIC(15, 2) DEFAULT 0.00,
  unique_users BIGINT DEFAULT 0,
  average_transaction_value NUMERIC(12, 2) DEFAULT 0.00,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

DROP TABLE IF EXISTS analytics_schema.product_performance CASCADE;
CREATE TABLE analytics_schema.product_performance (
  performance_id BIGSERIAL PRIMARY KEY,
  product_id BIGINT NOT NULL,
  organization_id BIGINT NOT NULL,
  total_units_sold BIGINT DEFAULT 0,
  total_revenue_generated NUMERIC(15, 2) DEFAULT 0.00,
  average_rating NUMERIC(3, 2),
  last_sale_date TIMESTAMP,
  performance_rank INTEGER,
  calculated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

DROP TABLE IF EXISTS reporting_schema.monthly_reports CASCADE;
CREATE TABLE reporting_schema.monthly_reports (
  report_id BIGSERIAL PRIMARY KEY,
  organization_id BIGINT NOT NULL,
  report_month DATE NOT NULL,
  total_revenue NUMERIC(15, 2) NOT NULL,
  total_expenses NUMERIC(15, 2),
  net_profit NUMERIC(15, 2),
  customer_count BIGINT,
  transaction_count BIGINT,
  average_order_value NUMERIC(12, 2),
  growth_percentage NUMERIC(5, 2),
  generated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

DROP TABLE IF EXISTS reporting_schema.user_activity_logs CASCADE;
CREATE TABLE reporting_schema.user_activity_logs (
  log_id BIGSERIAL PRIMARY KEY,
  user_id BIGINT NOT NULL REFERENCES application_schema.users(user_id),
  organization_id BIGINT NOT NULL,
  activity_type VARCHAR(100),
  activity_description TEXT,
  ip_address VARCHAR(50),
  user_agent TEXT,
  activity_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  status_code INTEGER
);

GRANT USAGE ON SCHEMA application_schema TO migration_user;
GRANT USAGE ON SCHEMA analytics_schema TO analytics_user;
GRANT USAGE ON SCHEMA reporting_schema TO reporting_user;
GRANT USAGE ON SCHEMA application_schema TO analytics_user;
GRANT USAGE ON SCHEMA application_schema TO reporting_user;

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA application_schema TO migration_user;
GRANT SELECT ON ALL TABLES IN SCHEMA application_schema TO analytics_user;
GRANT SELECT ON ALL TABLES IN SCHEMA application_schema TO reporting_user;

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA analytics_schema TO analytics_user;
GRANT SELECT ON ALL TABLES IN SCHEMA analytics_schema TO reporting_user;

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA reporting_schema TO reporting_user;
GRANT SELECT ON ALL TABLES IN SCHEMA reporting_schema TO analytics_user;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA application_schema TO migration_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA analytics_schema TO analytics_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA reporting_schema TO reporting_user;

CREATE INDEX IF NOT EXISTS idx_users_email ON application_schema.users(email);
CREATE INDEX IF NOT EXISTS idx_users_username ON application_schema.users(username);
CREATE INDEX IF NOT EXISTS idx_organizations_name ON application_schema.organizations(organization_name);
CREATE INDEX IF NOT EXISTS idx_products_organization_id ON application_schema.products(organization_id);
CREATE INDEX IF NOT EXISTS idx_transactions_user_id ON application_schema.transactions(user_id);
CREATE INDEX IF NOT EXISTS idx_transactions_organization_id ON application_schema.transactions(organization_id);
CREATE INDEX IF NOT EXISTS idx_transactions_date ON application_schema.transactions(transaction_date);
CREATE INDEX IF NOT EXISTS idx_daily_metrics_org_date ON analytics_schema.daily_metrics(organization_id, metric_date);
CREATE INDEX IF NOT EXISTS idx_monthly_reports_org_month ON reporting_schema.monthly_reports(organization_id, report_month);
CREATE INDEX IF NOT EXISTS idx_activity_logs_user_id ON reporting_schema.user_activity_logs(user_id);

GRANT SELECT ON application_schema.users TO analytics_user;
GRANT SELECT ON application_schema.organizations TO analytics_user;
GRANT SELECT ON application_schema.products TO analytics_user;
GRANT SELECT ON application_schema.transactions TO analytics_user;

GRANT SELECT ON application_schema.users TO reporting_user;
GRANT SELECT ON application_schema.organizations TO reporting_user;
GRANT SELECT ON application_schema.products TO reporting_user;
GRANT SELECT ON application_schema.transactions TO reporting_user;

CREATE INDEX IF NOT EXISTS idx_user_org_mapping_user_id ON application_schema.user_organization_mapping(user_id);
CREATE INDEX IF NOT EXISTS idx_user_org_mapping_org_id ON application_schema.user_organization_mapping(organization_id);
CREATE INDEX IF NOT EXISTS idx_products_sku ON application_schema.products(sku);
CREATE INDEX IF NOT EXISTS idx_products_category ON application_schema.products(category);
CREATE INDEX IF NOT EXISTS idx_transactions_product_id ON application_schema.transactions(product_id);
CREATE INDEX IF NOT EXISTS idx_transactions_status ON application_schema.transactions(transaction_status);
CREATE INDEX IF NOT EXISTS idx_daily_metrics_date ON analytics_schema.daily_metrics(metric_date);
CREATE INDEX IF NOT EXISTS idx_product_perf_product_id ON analytics_schema.product_performance(product_id);
CREATE INDEX IF NOT EXISTS idx_monthly_reports_date ON reporting_schema.monthly_reports(report_month);
CREATE INDEX IF NOT EXISTS idx_activity_logs_org_id ON reporting_schema.user_activity_logs(organization_id);
CREATE INDEX IF NOT EXISTS idx_activity_logs_timestamp ON reporting_schema.user_activity_logs(activity_timestamp);

GRANT SELECT ON application_schema.user_organization_mapping TO analytics_user;
GRANT SELECT ON application_schema.user_organization_mapping TO reporting_user;
GRANT SELECT ON analytics_schema.daily_metrics TO analytics_user;
GRANT SELECT ON analytics_schema.daily_metrics TO reporting_user;
GRANT SELECT ON analytics_schema.product_performance TO analytics_user;
GRANT SELECT ON analytics_schema.product_performance TO reporting_user;
GRANT SELECT ON reporting_schema.monthly_reports TO reporting_user;
GRANT SELECT ON reporting_schema.monthly_reports TO analytics_user