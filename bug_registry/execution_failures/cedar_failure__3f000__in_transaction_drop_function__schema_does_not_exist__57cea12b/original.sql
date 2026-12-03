DROP VIEW IF EXISTS app_migration.v_department_headcount;
DROP VIEW IF EXISTS app_migration.v_customer_order_summary;
DROP VIEW IF EXISTS app_migration.v_project_staffing;
DROP FUNCTION IF EXISTS app_migration.fn_order_total(bigint);
DROP FUNCTION IF EXISTS app_migration.fn_discounted_price(numeric, numeric);
DROP TABLE IF EXISTS app_migration.audit_log;
DROP TABLE IF EXISTS app_migration.order_items;
DROP TABLE IF EXISTS app_migration.orders;
DROP TABLE IF EXISTS app_migration.project_assignments;
DROP TABLE IF EXISTS app_migration.projects;
DROP TABLE IF EXISTS app_migration.products;
DROP TABLE IF EXISTS app_migration.customers;
DROP TABLE IF EXISTS app_migration.employees;
DROP TABLE IF EXISTS app_migration.departments;
DROP TYPE IF EXISTS app_migration.order_status;
DROP TYPE IF EXISTS app_migration.project_state;
DROP SCHEMA IF EXISTS app_migration;
DROP ROLE IF EXISTS alice_app;
DROP ROLE IF EXISTS bob_app;
DROP ROLE IF EXISTS carol_report;
DROP ROLE IF EXISTS app_admin_role;
DROP ROLE IF EXISTS app_writer_role;
DROP ROLE IF EXISTS app_reader_role;

CREATE SCHEMA app_migration;

CREATE ROLE app_admin_role NOLOGIN;
CREATE ROLE app_writer_role NOLOGIN;
CREATE ROLE app_reader_role NOLOGIN;
CREATE ROLE alice_app LOGIN PASSWORD 'iAmAHighlySecure!Password!1' IN ROLE app_admin_role;
CREATE ROLE bob_app LOGIN PASSWORD 'iAmAHighlySecure!Password!1' IN ROLE app_writer_role;
CREATE ROLE carol_report LOGIN PASSWORD 'iAmAHighlySecure!Password!1' IN ROLE app_reader_role;

CREATE TYPE app_migration.order_status AS ENUM ('pending', 'paid', 'shipped', 'delivered', 'cancelled', 'refunded');
CREATE TYPE app_migration.project_state AS ENUM ('planned', 'active', 'on_hold', 'completed', 'archived');

CREATE TABLE app_migration.departments (
    department_id serial PRIMARY KEY,
    name varchar(100) NOT NULL UNIQUE,
    cost_center varchar(20) NOT NULL,
    manager_id integer,
    budget numeric(14,2) NOT NULL DEFAULT 0 CHECK (budget >= 0),
    created_at timestamptz NOT NULL DEFAULT now()
);

CREATE TABLE app_migration.employees (
    employee_id serial PRIMARY KEY,
    department_id integer NOT NULL REFERENCES app_migration.departments (department_id) ON DELETE CASCADE,
    first_name varchar(80) NOT NULL,
    last_name varchar(80) NOT NULL,
    email varchar(255) NOT NULL UNIQUE,
    salary numeric(12,2) NOT NULL CHECK (salary > 0),
    hired_on date NOT NULL DEFAULT current_date,
    is_active boolean NOT NULL DEFAULT true,
    skills text[] NOT NULL DEFAULT ARRAY[]::text[],
    profile json,
    CONSTRAINT employees_email_format CHECK (position('@' in email) > 1)
);

ALTER TABLE app_migration.departments
    ADD CONSTRAINT fk_departments_manager FOREIGN KEY (manager_id)
    REFERENCES app_migration.employees (employee_id);

CREATE TABLE app_migration.projects (
    project_id serial PRIMARY KEY,
    department_id integer NOT NULL REFERENCES app_migration.departments (department_id) ON DELETE CASCADE,
    title varchar(200) NOT NULL,
    state app_migration.project_state NOT NULL DEFAULT 'planned',
    starts_on date NOT NULL,
    ends_on date,
    budget numeric(14,2) NOT NULL DEFAULT 0,
    CONSTRAINT projects_dates_valid CHECK (ends_on IS NULL OR ends_on >= starts_on)
);

CREATE TABLE app_migration.project_assignments (
    project_id integer NOT NULL REFERENCES app_migration.projects (project_id) ON DELETE CASCADE,
    employee_id integer NOT NULL REFERENCES app_migration.employees (employee_id) ON DELETE CASCADE,
    role_name varchar(60) NOT NULL,
    allocation_percent smallint NOT NULL CHECK (allocation_percent BETWEEN 1 AND 100),
    assigned_at timestamptz NOT NULL DEFAULT now(),
    PRIMARY KEY (project_id, employee_id)
);

CREATE TABLE app_migration.customers (
    customer_id serial PRIMARY KEY,
    company_name varchar(150) NOT NULL,
    contact_email varchar(255) NOT NULL UNIQUE,
    country_code char(2) NOT NULL,
    credit_limit numeric(12,2) NOT NULL DEFAULT 5000,
    registered_at timestamptz NOT NULL DEFAULT now(),
    notes text
);

CREATE TABLE app_migration.products (
    product_id serial PRIMARY KEY,
    sku varchar(40) NOT NULL UNIQUE,
    product_name varchar(200) NOT NULL,
    unit_price numeric(10,2) NOT NULL CHECK (unit_price >= 0),
    stock_quantity integer NOT NULL DEFAULT 0 CHECK (stock_quantity >= 0),
    attributes json,
    discontinued boolean NOT NULL DEFAULT false
);

CREATE TABLE app_migration.orders (
    order_id bigserial PRIMARY KEY,
    customer_id integer NOT NULL REFERENCES app_migration.customers (customer_id) ON DELETE CASCADE,
    status app_migration.order_status NOT NULL DEFAULT 'pending',
    ordered_at timestamptz NOT NULL DEFAULT now(),
    shipped_at timestamptz,
    discount_percent numeric(5,2) NOT NULL DEFAULT 0 CHECK (discount_percent BETWEEN 0 AND 100),
    CONSTRAINT orders_shipping_after_order CHECK (shipped_at IS NULL OR shipped_at >= ordered_at)
);

CREATE TABLE app_migration.order_items (
    order_id bigint NOT NULL REFERENCES app_migration.orders (order_id) ON DELETE CASCADE,
    line_number integer NOT NULL,
    product_id integer NOT NULL REFERENCES app_migration.products (product_id),
    quantity integer NOT NULL CHECK (quantity > 0),
    unit_price numeric(10,2) NOT NULL CHECK (unit_price >= 0),
    PRIMARY KEY (order_id, line_number)
);

CREATE TABLE app_migration.audit_log (
    audit_id bigserial PRIMARY KEY,
    table_name varchar(100) NOT NULL,
    action varchar(20) NOT NULL,
    performed_by varchar(100) NOT NULL DEFAULT current_user,
    performed_at timestamptz NOT NULL DEFAULT now(),
    details json
);

ALTER TABLE app_migration.employees ADD COLUMN phone varchar(40);
ALTER TABLE app_migration.customers ADD COLUMN loyalty_points integer NOT NULL DEFAULT 0;
ALTER TABLE app_migration.products ADD COLUMN category varchar(80) NOT NULL DEFAULT 'general';

CREATE INDEX idx_employees_department ON app_migration.employees (department_id);
CREATE INDEX idx_employees_lower_name ON app_migration.employees (lower(last_name), lower(first_name));
CREATE INDEX idx_projects_active ON app_migration.projects (department_id, starts_on) WHERE state = 'active';
CREATE INDEX idx_orders_customer_date ON app_migration.orders (customer_id, ordered_at DESC);
CREATE INDEX idx_order_items_product ON app_migration.order_items (product_id);
CREATE INDEX idx_audit_log_table_time ON app_migration.audit_log (table_name, performed_at DESC);

CREATE FUNCTION app_migration.fn_discounted_price(p_price numeric, p_discount numeric)
RETURNS numeric
LANGUAGE sql
IMMUTABLE
AS $$
    SELECT round(p_price * (1 - coalesce(p_discount, 0) / 100.0), 2)
$$;

CREATE FUNCTION app_migration.fn_order_total(p_order_id bigint)
RETURNS numeric
LANGUAGE sql
STABLE
AS $$
    SELECT coalesce(
        round(
            sum(oi.quantity * oi.unit_price) * (1 - max(o.discount_percent) / 100.0),
            2
        ),
        0
    )
    FROM app_migration.orders o
    JOIN app_migration.order_items oi ON oi.order_id = o.order_id
    WHERE o.order_id = p_order_id
$$;

INSERT INTO app_migration.departments (department_id, name, cost_center, budget) VALUES
    (1, 'Engineering', 'CC-100', 1500000.00),
    (2, 'Sales', 'CC-200', 800000.00),
    (3, 'Human Resources', 'CC-300', 300000.00),
    (4, 'Finance', 'CC-400', 450000.00);

INSERT INTO app_migration.employees (employee_id, department_id, first_name, last_name, email, salary, hired_on, skills, profile) VALUES
    (1, 1, 'Ada', 'Lovelace', 'ada@example.com', 125000.00, DATE '2020-02-01', ARRAY['sql','math'], '{"level":"principal"}'),
    (2, 1, 'Linus', 'Torvalds', 'linus@example.com', 118000.00, DATE '2021-05-15', ARRAY['c','kernel'], '{"level":"senior"}'),
    (3, 2, 'Grace', 'Hopper', 'grace@example.com', 98000.00, DATE '2019-09-30', ARRAY['negotiation'], '{"level":"lead"}'),
    (4, 3, 'Mary', 'Poppins', 'mary@example.com', 72000.00, DATE '2022-01-10', ARRAY['recruiting','mediation'], '{"level":"mid"}'),
    (5, 4, 'Alan', 'Turing', 'alan@example.com', 105000.00, DATE '2018-11-03', ARRAY['accounting','crypto'], '{"level":"senior"}');

SELECT setval(pg_get_serial_sequence('app_migration.departments', 'department_id'), (SELECT max(department_id) FROM app_migration.departments));
SELECT setval(pg_get_serial_sequence('app_migration.employees', 'employee_id'), (SELECT max(employee_id) FROM app_migration.employees));

INSERT INTO app_migration.projects (project_id, department_id, title, state, starts_on, ends_on, budget) VALUES
    (1, 1, 'Platform Rewrite', 'active', DATE '2026-01-05', NULL, 400000.00),
    (2, 2, 'EMEA Expansion', 'planned', DATE '2026-03-01', DATE '2026-12-31', 150000.00),
    (3, 4, 'Audit Automation', 'completed', DATE '2025-02-01', DATE '2025-10-15', 90000.00);

INSERT INTO app_migration.project_assignments (project_id, employee_id, role_name, allocation_percent) VALUES
    (1, 1, 'Architect', 60),
    (1, 2, 'Lead Developer', 80),
    (2, 3, 'Sponsor', 25),
    (3, 5, 'Owner', 50);

INSERT INTO app_migration.customers (customer_id, company_name, contact_email, country_code, credit_limit) VALUES
    (1, 'Acme Corp', 'buyer@acme.example', 'US', 20000.00),
    (2, 'Globex GmbH', 'einkauf@globex.example', 'DE', 15000.00),
    (3, 'Initech Ltd', 'orders@initech.example', 'GB', 7500.00);

INSERT INTO app_migration.products (product_id, sku, product_name, unit_price, stock_quantity, attributes, category) VALUES
    (1, 'SKU-001', 'Mechanical Keyboard', 89.90, 250, '{"layout":"ISO"}', 'peripherals'),
    (2, 'SKU-002', 'Ultrawide Monitor', 549.00, 60, '{"size":34}', 'displays'),
    (3, 'SKU-003', 'USB-C Dock', 129.50, 140, '{"ports":12}', 'accessories');

INSERT INTO app_migration.orders (order_id, customer_id, status, ordered_at, discount_percent) VALUES
    (1, 1, 'paid', TIMESTAMPTZ '2026-02-10 09:30:00+00', 5.00),
    (2, 2, 'shipped', TIMESTAMPTZ '2026-02-12 14:00:00+00', 0.00),
    (3, 3, 'pending', TIMESTAMPTZ '2026-02-20 11:15:00+00', 10.00);

INSERT INTO app_migration.order_items (order_id, line_number, product_id, quantity, unit_price) VALUES
    (1, 1, 1, 10, 89.90),
    (1, 2, 3, 5, 129.50),
    (2, 1, 2, 3, 549.00),
    (3, 1, 1, 2, 89.90),
    (3, 2, 2, 1, 549.00);

SELECT setval(pg_get_serial_sequence('app_migration.projects', 'project_id'), (SELECT max(project_id) FROM app_migration.projects));
SELECT setval(pg_get_serial_sequence('app_migration.customers', 'customer_id'), (SELECT max(customer_id) FROM app_migration.customers));
SELECT setval(pg_get_serial_sequence('app_migration.products', 'product_id'), (SELECT max(product_id) FROM app_migration.products));
SELECT setval(pg_get_serial_sequence('app_migration.orders', 'order_id'), (SELECT max(order_id) FROM app_migration.orders));

INSERT INTO app_migration.audit_log (table_name, action, details) VALUES
    ('departments', 'seed', '{"rows":4}'),
    ('employees', 'seed', '{"rows":5}'),
    ('orders', 'seed', '{"rows":3}');

CREATE VIEW app_migration.v_department_headcount AS
SELECT d.department_id,
       d.name AS department_name,
       count(e.employee_id) FILTER (WHERE e.is_active) AS active_employees,
       coalesce(round(avg(e.salary), 2), 0) AS average_salary,
       coalesce(sum(e.salary), 0) AS payroll_total,
       round(coalesce(sum(e.salary), 0) / nullif(d.budget, 0) * 100, 2) AS payroll_budget_percent
FROM app_migration.departments d
LEFT JOIN app_migration.employees e ON e.department_id = d.department_id
GROUP BY d.department_id, d.name, d.budget;

CREATE VIEW app_migration.v_customer_order_summary AS
WITH order_totals AS (
    SELECT o.order_id,
           o.customer_id,
           o.status,
           app_migration.fn_order_total(o.order_id) AS total_amount
    FROM app_migration.orders o
)
SELECT c.customer_id,
       c.company_name,
       count(ot.order_id) AS order_count,
       coalesce(sum(ot.total_amount) FILTER (WHERE ot.status <> 'cancelled'), 0) AS lifetime_value,
       rank() OVER (ORDER BY coalesce(sum(ot.total_amount), 0) DESC) AS value_rank
FROM app_migration.customers c
LEFT JOIN order_totals ot ON ot.customer_id = c.customer_id
GROUP BY c.customer_id, c.company_name;

CREATE VIEW app_migration.v_project_staffing AS
SELECT p.project_id,
       p.title,
       p.state,
       count(pa.employee_id) AS staff_count,
       coalesce(sum(pa.allocation_percent), 0) AS total_allocation,
       string_agg(e.last_name || ' (' || pa.role_name || ')', ', ' ORDER BY e.last_name) AS team
FROM app_migration.projects p
LEFT JOIN app_migration.project_assignments pa ON pa.project_id = p.project_id
LEFT JOIN app_migration.employees e ON e.employee_id = pa.employee_id
GROUP BY p.project_id, p.title, p.state;

ALTER TABLE app_migration.orders ENABLE ROW LEVEL SECURITY;
ALTER TABLE app_migration.audit_log ENABLE ROW LEVEL SECURITY;

CREATE POLICY orders_admin_all ON app_migration.orders FOR ALL TO app_admin_role USING (true) WITH CHECK (true);
CREATE POLICY orders_writer_rw ON app_migration.orders FOR ALL TO app_writer_role USING (status <> 'refunded') WITH CHECK (status <> 'refunded');
CREATE POLICY orders_reader_select ON app_migration.orders FOR SELECT TO app_reader_role USING (status IN ('paid', 'shipped', 'delivered'));
CREATE POLICY audit_admin_all ON app_migration.audit_log FOR ALL TO app_admin_role USING (true) WITH CHECK (true);
CREATE POLICY audit_writer_insert ON app_migration.audit_log FOR INSERT TO app_writer_role WITH CHECK (performed_by = current_user);

REVOKE ALL ON SCHEMA app_migration FROM PUBLIC;
REVOKE ALL ON ALL TABLES IN SCHEMA app_migration FROM PUBLIC;
REVOKE ALL ON ALL SEQUENCES IN SCHEMA app_migration FROM PUBLIC;
REVOKE ALL ON ALL FUNCTIONS IN SCHEMA app_migration FROM PUBLIC;

GRANT USAGE, CREATE ON SCHEMA app_migration TO app_admin_role;
GRANT USAGE ON SCHEMA app_migration TO app_writer_role, app_reader_role;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA app_migration TO app_admin_role;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA app_migration TO app_admin_role;
GRANT EXECUTE ON ALL FUNCTIONS IN SCHEMA app_migration TO app_admin_role, app_writer_role, app_reader_role;

GRANT SELECT, INSERT, UPDATE, DELETE ON app_migration.customers, app_migration.orders, app_migration.order_items, app_migration.products TO app_writer_role;
GRANT SELECT ON app_migration.departments, app_migration.employees, app_migration.projects, app_migration.project_assignments TO app_writer_role;
GRANT INSERT ON app_migration.audit_log TO app_writer_role;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA app_migration TO app_writer_role;

GRANT SELECT ON app_migration.v_department_headcount, app_migration.v_customer_order_summary, app_migration.v_project_staffing TO app_writer_role, app_reader_role;
GRANT SELECT ON app_migration.products, app_migration.orders, app_migration.order_items, app_migration.customers TO app_reader_role;
GRANT SELECT (employee_id, department_id, first_name, last_name, hired_on, is_active) ON app_migration.employees TO app_reader_role;

REVOKE DELETE ON app_migration.orders FROM app_writer_role;
REVOKE UPDATE (credit_limit) ON app_migration.customers FROM app_writer_role;

GRANT app_reader_role TO app_writer_role;