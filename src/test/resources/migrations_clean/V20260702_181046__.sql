DROP SCHEMA IF EXISTS analytics CASCADE;
DROP SCHEMA IF EXISTS company CASCADE;
DROP SCHEMA IF EXISTS hr CASCADE;

DROP USER IF EXISTS api_reader;
DROP USER IF EXISTS api_writer;
DROP USER IF EXISTS internal_user;

CREATE SCHEMA hr;
CREATE SCHEMA company;
CREATE SCHEMA analytics;

CREATE TABLE hr.departments (
  id serial PRIMARY KEY,
  name varchar(100) NOT NULL UNIQUE,
  created_at timestamp with time zone NOT NULL DEFAULT now(),
  budget numeric(15,2) NOT NULL DEFAULT 0.00
);

CREATE TABLE hr.employees (
  id serial PRIMARY KEY,
  department_id int NOT NULL REFERENCES hr.departments(id) ON DELETE CASCADE,
  first_name varchar(50) NOT NULL,
  last_name varchar(50) NOT NULL,
  email varchar(200) NOT NULL UNIQUE,
  salary numeric(12,2) NOT NULL,
  hired_on date NOT NULL DEFAULT current_date,
  full_time boolean NOT NULL DEFAULT true
);

CREATE TABLE hr.projects (
  id serial PRIMARY KEY,
  name varchar(150) NOT NULL UNIQUE,
  start_date date NOT NULL,
  end_date date,
  budget numeric(18,2) NOT NULL DEFAULT 100000.00
);

CREATE TABLE hr.project_assignments (
  project_id int NOT NULL REFERENCES hr.projects(id) ON DELETE CASCADE,
  employee_id int NOT NULL REFERENCES hr.employees(id) ON DELETE CASCADE,
  assigned_on timestamp with time zone NOT NULL DEFAULT now(),
  role varchar(100) NOT NULL,
  PRIMARY KEY (project_id, employee_id)
);

CREATE TABLE company.customers (
  id bigserial PRIMARY KEY,
  name varchar(200) NOT NULL,
  email varchar(200) UNIQUE,
  phone varchar(20),
  address text,
  created_at timestamp with time zone NOT NULL DEFAULT now()
);

CREATE TABLE company.products (
  id bigserial PRIMARY KEY,
  sku varchar(50) NOT NULL UNIQUE,
  name varchar(200) NOT NULL,
  description text,
  price numeric(12,4) NOT NULL,
  available boolean NOT NULL DEFAULT true,
  created_at timestamp with time zone NOT NULL DEFAULT now()
);

CREATE TABLE company.orders (
  id bigserial PRIMARY KEY,
  customer_id bigint NOT NULL REFERENCES company.customers(id) ON DELETE CASCADE,
  order_status varchar(50) NOT NULL DEFAULT 'pending',
  total_amount numeric(14,4) NOT NULL DEFAULT 0.00,
  placed_at timestamp with time zone NOT NULL DEFAULT now(),
  updated_at timestamp with time zone NOT NULL DEFAULT now()
);

CREATE TABLE company.order_items (
  order_id bigint NOT NULL REFERENCES company.orders(id) ON DELETE CASCADE,
  product_id bigint NOT NULL REFERENCES company.products(id) ON DELETE CASCADE,
  quantity int NOT NULL CHECK (quantity > 0),
  unit_price numeric(12,4) NOT NULL,
  discount numeric(5,2) NOT NULL DEFAULT 0.00,
  PRIMARY KEY (order_id, product_id)
);

CREATE TABLE company.audit_logs (
  id bigserial PRIMARY KEY,
  table_name varchar(100) NOT NULL,
  record_id bigint NOT NULL,
  changed_by varchar(100),
  changed_at timestamp with time zone NOT NULL DEFAULT now(),
  change_details json NOT NULL
);

CREATE TABLE company.session_tokens (
  token varchar(255) PRIMARY KEY,
  user_id bigint NOT NULL,
  issued_at timestamp with time zone NOT NULL DEFAULT now(),
  expires_at timestamp with time zone NOT NULL
);

CREATE TABLE company.api_keys (
  key_id uuid PRIMARY KEY,
  service_name varchar(100) NOT NULL,
  created_at timestamp with time zone NOT NULL DEFAULT now(),
  expires_at timestamp with time zone,
  is_active boolean NOT NULL DEFAULT true
);

CREATE TABLE analytics.session_summary (
  summary_date date NOT NULL,
  total_sessions bigint NOT NULL,
  unique_users bigint NOT NULL,
  avg_duration interval,
  PRIMARY KEY (summary_date)
);

CREATE TABLE analytics.stock_levels (
  product_id bigint NOT NULL REFERENCES company.products(id),
  warehouse varchar(100) NOT NULL,
  quantity_in_stock int NOT NULL,
  last_updated timestamp with time zone NOT NULL DEFAULT now(),
  PRIMARY KEY (product_id, warehouse)
);

CREATE TABLE analytics.customer_activity (
  customer_id bigint NOT NULL REFERENCES company.customers(id),
  activity_date date NOT NULL,
  orders_count int NOT NULL,
  total_spent numeric(14,4) NOT NULL,
  PRIMARY KEY (customer_id, activity_date)
);

CREATE USER api_reader WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER api_writer WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER internal_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT USAGE ON SCHEMA hr TO api_reader;
GRANT USAGE ON SCHEMA hr TO api_writer;
GRANT USAGE ON SCHEMA company TO api_reader;
GRANT USAGE ON SCHEMA company TO api_writer;
GRANT USAGE ON SCHEMA analytics TO api_reader;
GRANT USAGE ON SCHEMA analytics TO internal_user;

GRANT SELECT ON ALL TABLES IN SCHEMA company TO api_reader;
GRANT SELECT ON ALL TABLES IN SCHEMA hr TO api_reader;
GRANT SELECT ON ALL TABLES IN SCHEMA analytics TO api_reader;

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA company TO api_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA hr TO api_writer;

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA analytics TO internal_user;