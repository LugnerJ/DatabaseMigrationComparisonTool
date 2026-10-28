DROP DATABASE IF EXISTS advanced_analytics_db;
CREATE DATABASE advanced_analytics_db;

DROP USER IF EXISTS analytics_admin;
DROP USER IF EXISTS analytics_user;
DROP USER IF EXISTS analytics_readonly;

CREATE USER analytics_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analytics_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analytics_readonly WITH PASSWORD 'iAmAHighlySecure!Password!1';

DROP TABLE IF EXISTS department_hierarchy;
DROP TABLE IF EXISTS employee_performance;
DROP TABLE IF EXISTS sales_transactions;
DROP TABLE IF EXISTS customer_demographics;
DROP TABLE IF EXISTS product_inventory;
DROP TABLE IF EXISTS quarterly_revenue;
DROP TABLE IF EXISTS audit_logs;

CREATE TABLE department_hierarchy (
  department_id BIGSERIAL PRIMARY KEY,
  department_name VARCHAR(255) NOT NULL UNIQUE,
  parent_department_id BIGINT REFERENCES department_hierarchy(department_id),
  budget_allocation NUMERIC(15, 2) NOT NULL DEFAULT 0.00,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE customer_demographics (
  customer_id BIGSERIAL PRIMARY KEY,
  first_name VARCHAR(128) NOT NULL,
  last_name VARCHAR(128) NOT NULL,
  email_address VARCHAR(256) UNIQUE NOT NULL,
  phone_number VARCHAR(20),
  street_address VARCHAR(512),
  city_name VARCHAR(128),
  state_province VARCHAR(64),
  postal_code VARCHAR(20),
  country_code CHAR(2),
  birth_date DATE,
  customer_segment VARCHAR(64),
  registration_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  last_activity_date TIMESTAMP WITH TIME ZONE,
  total_lifetime_value NUMERIC(18, 2) DEFAULT 0.00,
  preferred_contact_method VARCHAR(32)
);

CREATE TABLE product_inventory (
  product_id BIGSERIAL PRIMARY KEY,
  product_name VARCHAR(512) NOT NULL,
  product_category VARCHAR(128),
  product_subcategory VARCHAR(128),
  sku_code VARCHAR(64) UNIQUE NOT NULL,
  unit_cost_price NUMERIC(12, 2) NOT NULL,
  retail_selling_price NUMERIC(12, 2) NOT NULL,
  current_stock_quantity INTEGER NOT NULL DEFAULT 0,
  reorder_point_level INTEGER DEFAULT 10,
  supplier_id BIGINT,
  warehouse_location VARCHAR(256),
  last_restock_date TIMESTAMP WITH TIME ZONE,
  expiration_date DATE,
  is_discontinued BOOLEAN DEFAULT FALSE
);

CREATE TABLE sales_transactions (
  transaction_id BIGSERIAL PRIMARY KEY,
  customer_id BIGINT NOT NULL REFERENCES customer_demographics(customer_id),
  product_id BIGINT NOT NULL REFERENCES product_inventory(product_id),
  department_id BIGINT NOT NULL REFERENCES department_hierarchy(department_id),
  sales_person_name VARCHAR(256),
  transaction_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  quantity_sold INTEGER NOT NULL,
  unit_selling_price NUMERIC(12, 2) NOT NULL,
  total_sale_amount NUMERIC(15, 2) NOT NULL,
  discount_percentage NUMERIC(5, 2) DEFAULT 0.00,
  discounted_amount NUMERIC(15, 2) DEFAULT 0.00,
  final_amount_after_discount NUMERIC(15, 2) NOT NULL,
  tax_rate_percentage NUMERIC(5, 2) DEFAULT 0.00,
  total_tax_amount NUMERIC(12, 2) DEFAULT 0.00,
  final_invoice_total NUMERIC(15, 2) NOT NULL,
  payment_method VARCHAR(64),
  payment_status VARCHAR(32) DEFAULT 'PENDING',
  transaction_status VARCHAR(32) DEFAULT 'COMPLETED'
);

CREATE TABLE employee_performance (
  performance_id BIGSERIAL PRIMARY KEY,
  employee_id BIGINT NOT NULL,
  employee_name VARCHAR(256) NOT NULL,
  department_id BIGINT NOT NULL REFERENCES department_hierarchy(department_id),
  evaluation_period_start DATE NOT NULL,
  evaluation_period_end DATE NOT NULL,
  sales_target_amount NUMERIC(15, 2),
  actual_sales_achieved NUMERIC(15, 2),
  performance_rating NUMERIC(3, 1),
  attendance_percentage NUMERIC(5, 2),
  training_hours_completed INTEGER,
  customer_satisfaction_score NUMERIC(3, 1),
  quality_score NUMERIC(3, 1),
  productivity_index NUMERIC(5, 2),
  bonus_amount NUMERIC(12, 2),
  evaluation_comments TEXT,
  evaluated_by_manager_id BIGINT,
  evaluation_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  next_review_scheduled_date DATE
);

CREATE TABLE quarterly_revenue (
  revenue_record_id BIGSERIAL PRIMARY KEY,
  fiscal_year INTEGER NOT NULL,
  quarter_number INTEGER NOT NULL,
  department_id BIGINT NOT NULL REFERENCES department_hierarchy(department_id),
  total_revenue_generated NUMERIC(18, 2) NOT NULL,
  total_expenses_incurred NUMERIC(18, 2) NOT NULL,
  gross_profit_margin NUMERIC(18, 2),
  operating_expenses NUMERIC(18, 2),
  net_profit_margin NUMERIC(18, 2),
  revenue_growth_percentage NUMERIC(8, 2),
  customer_acquisition_cost NUMERIC(12, 2),
  customer_retention_rate NUMERIC(5, 2),
  market_share_percentage NUMERIC(5, 2),
  forecast_next_quarter_revenue NUMERIC(18, 2),
  record_created_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  last_updated_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_logs (
  audit_log_id BIGSERIAL PRIMARY KEY,
  table_name VARCHAR(128) NOT NULL,
  operation_type VARCHAR(32) NOT NULL,
  record_id BIGINT,
  user_name VARCHAR(128),
  change_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  previous_values_json TEXT,
  new_values_json TEXT,
  ip_address_of_user VARCHAR(45),
  session_identifier VARCHAR(256)
);

CREATE INDEX idx_customer_email ON customer_demographics(email_address);
CREATE INDEX idx_customer_segment ON customer_demographics(customer_segment);
CREATE INDEX idx_product_category ON product_inventory(product_category, product_subcategory);
CREATE INDEX idx_sales_date ON sales_transactions(transaction_date);
CREATE INDEX idx_sales_customer ON sales_transactions(customer_id);
CREATE INDEX idx_sales_department ON sales_transactions(department_id);
CREATE INDEX idx_employee_department ON employee_performance(department_id);
CREATE INDEX idx_revenue_quarter ON quarterly_revenue(fiscal_year, quarter_number);
CREATE INDEX idx_audit_timestamp ON audit_logs(change_timestamp);

GRANT CONNECT ON DATABASE advanced_analytics_db TO analytics_admin;
GRANT CONNECT ON DATABASE advanced_analytics_db TO analytics_user;
GRANT CONNECT ON DATABASE advanced_analytics_db TO analytics_readonly;

GRANT USAGE ON SCHEMA public TO analytics_admin;
GRANT USAGE ON SCHEMA public TO analytics_user;
GRANT USAGE ON SCHEMA public TO analytics_readonly;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO analytics_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO analytics_admin;

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO analytics_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO analytics_user;

GRANT SELECT ON ALL TABLES IN SCHEMA public TO analytics_readonly;

GRANT ALL PRIVILEGES ON department_hierarchy TO analytics_admin;
GRANT ALL PRIVILEGES ON customer_demographics TO analytics_admin;
GRANT ALL PRIVILEGES ON product_inventory TO analytics_admin;
GRANT ALL PRIVILEGES ON sales_transactions TO analytics_admin;
GRANT ALL PRIVILEGES ON employee_performance TO analytics_admin;
GRANT ALL PRIVILEGES ON quarterly_revenue TO analytics_admin;
GRANT ALL PRIVILEGES ON audit_logs TO analytics_admin;

GRANT SELECT, INSERT, UPDATE ON department_hierarchy TO analytics_user;
GRANT SELECT, INSERT, UPDATE ON customer_demographics TO analytics_user;
GRANT SELECT, INSERT, UPDATE ON product_inventory TO analytics_user;
GRANT SELECT, INSERT, UPDATE ON sales_transactions TO analytics_user;
GRANT SELECT, INSERT, UPDATE ON employee_performance TO analytics_user;
GRANT SELECT, INSERT, UPDATE ON quarterly_revenue TO analytics_user;

GRANT SELECT ON department_hierarchy TO analytics_readonly;
GRANT SELECT ON customer_demographics TO analytics_readonly;
GRANT SELECT ON product_inventory TO analytics_readonly;
GRANT SELECT ON sales_transactions TO analytics_readonly;
GRANT SELECT ON employee_performance TO analytics_readonly;
GRANT SELECT ON quarterly_revenue TO analytics_readonly;
GRANT SELECT ON audit_logs TO analytics_readonly;

INSERT INTO department_hierarchy (department_name, parent_department_id, budget_allocation) VALUES ('Executive Management', NULL, 500000.00);
INSERT INTO department_hierarchy (department_name, parent_department_id, budget_allocation) VALUES ('Sales Division', 1, 1500000.00);
INSERT INTO department_hierarchy (department_name, parent_department_id, budget_allocation) VALUES ('Operations', 1, 1200000.00);
INSERT INTO department_hierarchy (department_name, parent_department_id, budget_allocation) VALUES ('Finance Department', 1, 800000.00);
INSERT INTO department_hierarchy (department_name, parent_department_id, budget_allocation) VALUES ('Human Resources', 1, 600000.00);

INSERT INTO customer_demographics (first_name, last_name, email_address, phone_number, street_address, city_name, state_province, postal_code, country_code, customer_segment) VALUES ('John', 'Anderson', 'john.anderson@email.com', '+1-555-0101', '123 Main Street', 'New York', 'NY', '10001', 'US', 'Premium');

INSERT INTO product_inventory (product_name, product_category, product_subcategory, sku_code, unit_cost_price, retail_selling_price, current_stock_quantity, reorder_point_level) VALUES ('Professional Laptop Computer', 'Electronics', 'Computers', 'SKU-LAPTOP-001', 599.99, 1299.99, 45, 15);

INSERT INTO sales_transactions (customer_id, product_id, department_id, sales_person_name, quantity_sold, unit_selling_price, total_sale_amount, final_amount_after_discount, final_invoice_total) VALUES (1, 1, 2, 'Sarah Johnson', 2, 1299.99, 2599.98, 2599.98, 2599.98);

ALTER TABLE department_hierarchy OWNER TO analytics_admin;
ALTER TABLE customer_demographics OWNER TO analytics_admin;
ALTER TABLE product_inventory OWNER TO analytics_admin;
ALTER TABLE sales_transactions OWNER TO analytics_admin;
ALTER TABLE employee_performance OWNER TO analytics_admin;
ALTER TABLE quarterly_revenue OWNER TO analytics_admin;
ALTER TABLE audit_logs OWNER TO analytics_admin;