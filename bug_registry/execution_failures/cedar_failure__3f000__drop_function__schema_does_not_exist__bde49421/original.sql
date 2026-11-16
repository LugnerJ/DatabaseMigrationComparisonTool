DROP VIEW IF EXISTS app_core.v_order_totals;
DROP VIEW IF EXISTS app_core.v_employee_overview;
DROP FUNCTION IF EXISTS app_core.fn_order_total(bigint);
DROP FUNCTION IF EXISTS app_core.fn_employee_tenure_years(date);
DROP TABLE IF EXISTS app_core.audit_log;
DROP TABLE IF EXISTS app_core.order_items;
DROP TABLE IF EXISTS app_core.orders;
DROP TABLE IF EXISTS app_core.customers;
DROP TABLE IF EXISTS app_core.project_assignments;
DROP TABLE IF EXISTS app_core.projects;
DROP TABLE IF EXISTS app_core.employees;
DROP TABLE IF EXISTS app_core.departments;
DROP TYPE IF EXISTS app_core.order_status;
DROP TYPE IF EXISTS app_core.employment_type;
DROP SCHEMA IF EXISTS app_core;
DROP ROLE IF EXISTS app_user_alice;
DROP ROLE IF EXISTS app_user_bob;
DROP ROLE IF EXISTS app_user_reporting;
DROP ROLE IF EXISTS app_readonly;
DROP ROLE IF EXISTS app_readwrite;
DROP ROLE IF EXISTS app_admin;

CREATE ROLE app_readonly NOLOGIN;
CREATE ROLE app_readwrite NOLOGIN;
CREATE ROLE app_admin NOLOGIN;
CREATE ROLE app_user_alice LOGIN PASSWORD 'iAmAHighlySecure!Password!1' NOSUPERUSER NOCREATEDB NOCREATEROLE;
CREATE ROLE app_user_bob LOGIN PASSWORD 'iAmAHighlySecure!Password!1' NOSUPERUSER NOCREATEDB NOCREATEROLE;
CREATE ROLE app_user_reporting LOGIN PASSWORD 'iAmAHighlySecure!Password!1' NOSUPERUSER NOCREATEDB NOCREATEROLE;

GRANT app_readonly TO app_readwrite;
GRANT app_readwrite TO app_admin;
GRANT app_admin TO app_user_alice;
GRANT app_readwrite TO app_user_bob;
GRANT app_readonly TO app_user_reporting;

CREATE SCHEMA app_core;

CREATE TYPE app_core.order_status AS ENUM ('pending', 'paid', 'shipped', 'delivered', 'cancelled', 'refunded');
CREATE TYPE app_core.employment_type AS ENUM ('full_time', 'part_time', 'contractor', 'intern');

CREATE TABLE app_core.departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE,
    cost_center VARCHAR(20) NOT NULL UNIQUE,
    budget NUMERIC(14,2) NOT NULL DEFAULT 0 CHECK (budget >= 0),
    created_at TIMESTAMPTZ NOT NULL DEFAULT now()
);

CREATE TABLE app_core.employees (
    employee_id BIGSERIAL PRIMARY KEY,
    department_id INTEGER NOT NULL REFERENCES app_core.departments(department_id) ON DELETE RESTRICT,
    manager_id BIGINT REFERENCES app_core.employees(employee_id) ON DELETE RESTRICT,
    first_name VARCHAR(80) NOT NULL,
    last_name VARCHAR(80) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    hire_date DATE NOT NULL DEFAULT CURRENT_DATE,
    salary NUMERIC(12,2) NOT NULL CHECK (salary > 0),
    employment_type app_core.employment_type NOT NULL DEFAULT 'full_time',
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    profile JSONB NOT NULL DEFAULT '{}'::jsonb,
    CONSTRAINT chk_employee_email_format CHECK (email LIKE '%_@_%._%'),
    CONSTRAINT chk_employee_not_own_manager CHECK (manager_id IS NULL OR manager_id <> employee_id)
);

CREATE TABLE app_core.projects (
    project_id SERIAL PRIMARY KEY,
    department_id INTEGER NOT NULL REFERENCES app_core.departments(department_id) ON DELETE RESTRICT,
    title VARCHAR(200) NOT NULL,
    description TEXT,
    start_date DATE NOT NULL,
    end_date DATE,
    budget NUMERIC(14,2) NOT NULL DEFAULT 0,
    CONSTRAINT chk_project_dates CHECK (end_date IS NULL OR end_date >= start_date)
);

CREATE TABLE app_core.project_assignments (
    project_id INTEGER NOT NULL REFERENCES app_core.projects(project_id) ON DELETE CASCADE,
    employee_id BIGINT NOT NULL REFERENCES app_core.employees(employee_id) ON DELETE CASCADE,
    role_name VARCHAR(80) NOT NULL,
    allocation_pct NUMERIC(5,2) NOT NULL CHECK (allocation_pct > 0 AND allocation_pct <= 100),
    assigned_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    PRIMARY KEY (project_id, employee_id)
);

CREATE TABLE app_core.customers (
    customer_id BIGSERIAL PRIMARY KEY,
    company_name VARCHAR(200) NOT NULL,
    contact_email VARCHAR(255) NOT NULL UNIQUE,
    country_code CHAR(2) NOT NULL,
    credit_limit NUMERIC(12,2) NOT NULL DEFAULT 1000 CHECK (credit_limit >= 0),
    created_at TIMESTAMPTZ NOT NULL DEFAULT now()
);

CREATE TABLE app_core.orders (
    order_id BIGSERIAL PRIMARY KEY,
    customer_id BIGINT NOT NULL REFERENCES app_core.customers(customer_id) ON DELETE RESTRICT,
    sales_employee_id BIGINT REFERENCES app_core.employees(employee_id) ON DELETE RESTRICT,
    status app_core.order_status NOT NULL DEFAULT 'pending',
    ordered_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    shipped_at TIMESTAMPTZ,
    created_by VARCHAR(100) NOT NULL DEFAULT current_user,
    notes TEXT,
    CONSTRAINT chk_order_ship_after_order CHECK (shipped_at IS NULL OR shipped_at >= ordered_at)
);

CREATE TABLE app_core.order_items (
    order_item_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT NOT NULL REFERENCES app_core.orders(order_id) ON DELETE CASCADE,
    sku VARCHAR(50) NOT NULL,
    description VARCHAR(255) NOT NULL,
    quantity INTEGER NOT NULL CHECK (quantity > 0),
    unit_price NUMERIC(12,2) NOT NULL CHECK (unit_price >= 0),
    discount_pct NUMERIC(5,2) NOT NULL DEFAULT 0 CHECK (discount_pct >= 0 AND discount_pct <= 100)
);

CREATE TABLE app_core.audit_log (
    audit_id BIGSERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    action VARCHAR(20) NOT NULL CHECK (action IN ('INSERT', 'UPDATE', 'DELETE')),
    changed_by VARCHAR(100) NOT NULL DEFAULT current_user,
    changed_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    old_data JSONB,
    new_data JSONB
);

CREATE INDEX idx_employees_department ON app_core.employees (department_id);
CREATE INDEX idx_employees_manager ON app_core.employees (manager_id);
CREATE INDEX idx_employees_active_lastname ON app_core.employees (last_name, first_name) WHERE is_active;
CREATE INDEX idx_projects_department ON app_core.projects (department_id);
CREATE INDEX idx_orders_customer_status ON app_core.orders (customer_id, status);
CREATE INDEX idx_orders_ordered_at ON app_core.orders (ordered_at DESC);
CREATE INDEX idx_order_items_order ON app_core.order_items (order_id);
CREATE INDEX idx_audit_log_table_time ON app_core.audit_log (table_name, changed_at DESC);
CREATE INDEX idx_employees_profile_gin ON app_core.employees USING gin (profile);

CREATE FUNCTION app_core.fn_order_total(p_order_id bigint)
RETURNS numeric
LANGUAGE sql
STABLE
AS $$
    SELECT COALESCE(ROUND(SUM(oi.quantity * oi.unit_price * (1 - oi.discount_pct / 100.0)), 2), 0)
    FROM app_core.order_items oi
    WHERE oi.order_id = p_order_id
$$;

CREATE FUNCTION app_core.fn_employee_tenure_years(p_hire_date date)
RETURNS numeric
LANGUAGE sql
IMMUTABLE
AS $$
    SELECT ROUND((CURRENT_DATE - p_hire_date) / 365.25, 1)
$$;

INSERT INTO app_core.departments (name, cost_center, budget) VALUES
    ('Engineering', 'CC-100', 2500000.00),
    ('Sales', 'CC-200', 1200000.00),
    ('Human Resources', 'CC-300', 450000.00),
    ('Finance', 'CC-400', 800000.00);

INSERT INTO app_core.employees (department_id, manager_id, first_name, last_name, email, hire_date, salary, employment_type, profile) VALUES
    (1, NULL, 'Alice', 'Anderson', 'alice.anderson@example.com', '2015-03-01', 165000.00, 'full_time', '{"skills": ["sql", "architecture"], "remote": true}'),
    (1, 1, 'Bob', 'Baker', 'bob.baker@example.com', '2018-07-15', 120000.00, 'full_time', '{"skills": ["python"], "remote": false}'),
    (2, NULL, 'Carla', 'Cruz', 'carla.cruz@example.com', '2017-01-10', 110000.00, 'full_time', '{"skills": ["negotiation"], "remote": true}'),
    (2, 3, 'Dan', 'Doyle', 'dan.doyle@example.com', '2021-09-20', 70000.00, 'part_time', '{"skills": ["crm"], "remote": true}'),
    (3, NULL, 'Eva', 'Evans', 'eva.evans@example.com', '2019-05-05', 95000.00, 'full_time', '{}'),
    (4, NULL, 'Frank', 'Fischer', 'frank.fischer@example.com', '2023-02-01', 45000.00, 'intern', '{"skills": ["excel"]}');

INSERT INTO app_core.projects (department_id, title, description, start_date, end_date, budget) VALUES
    (1, 'Platform Rewrite', 'Rewrite of the core platform services', '2024-01-01', '2025-06-30', 900000.00),
    (2, 'CRM Rollout', 'Introduce a new CRM system for sales', '2024-03-01', NULL, 150000.00),
    (4, 'Audit Automation', 'Automate yearly audit workflows', '2024-05-15', '2024-12-31', 80000.00);

INSERT INTO app_core.project_assignments (project_id, employee_id, role_name, allocation_pct) VALUES
    (1, 1, 'Tech Lead', 50.00),
    (1, 2, 'Developer', 100.00),
    (2, 3, 'Sponsor', 20.00),
    (2, 4, 'Key User', 40.00),
    (3, 6, 'Analyst', 75.00);

INSERT INTO app_core.customers (company_name, contact_email, country_code, credit_limit) VALUES
    ('Acme Corp', 'orders@acme.example', 'US', 50000.00),
    ('Globex GmbH', 'einkauf@globex.example', 'DE', 25000.00),
    ('Initech Ltd', 'buy@initech.example', 'GB', 10000.00);

INSERT INTO app_core.orders (customer_id, sales_employee_id, status, ordered_at, shipped_at, created_by, notes) VALUES
    (1, 3, 'delivered', now() - interval '30 days', now() - interval '27 days', 'app_user_alice', 'First big order'),
    (2, 4, 'paid', now() - interval '5 days', NULL, 'app_user_bob', 'Awaiting shipment'),
    (3, 4, 'pending', now() - interval '1 day', NULL, 'app_user_bob', NULL);

INSERT INTO app_core.order_items (order_id, sku, description, quantity, unit_price, discount_pct) VALUES
    (1, 'SKU-001', 'Industrial Widget', 100, 12.50, 10.00),
    (1, 'SKU-002', 'Heavy Gadget', 20, 89.99, 5.00),
    (2, 'SKU-003', 'Precision Sprocket', 500, 2.35, 0.00),
    (3, 'SKU-001', 'Industrial Widget', 10, 12.50, 0.00);

INSERT INTO app_core.audit_log (table_name, action, new_data) VALUES
    ('departments', 'INSERT', '{"note": "initial seed"}'::jsonb),
    ('employees', 'INSERT', '{"note": "initial seed"}'::jsonb);

CREATE VIEW app_core.v_employee_overview AS
SELECT
    e.employee_id,
    e.first_name || ' ' || e.last_name AS full_name,
    d.name AS department_name,
    COALESCE(m.first_name || ' ' || m.last_name, 'No manager') AS manager_name,
    e.salary,
    ROUND(AVG(e.salary) OVER (PARTITION BY e.department_id), 2) AS department_avg_salary,
    RANK() OVER (PARTITION BY e.department_id ORDER BY e.salary DESC) AS salary_rank_in_department,
    app_core.fn_employee_tenure_years(e.hire_date) AS tenure_years,
    CASE
        WHEN e.employment_type = 'intern' THEN 'Trainee'
        WHEN e.salary >= 150000 THEN 'Executive band'
        WHEN e.salary >= 100000 THEN 'Senior band'
        WHEN e.salary >= 60000 THEN 'Standard band'
        ELSE 'Entry band'
    END AS salary_band,
    COALESCE(e.profile ->> 'remote', 'false')::boolean AS works_remote,
    (SELECT COUNT(*) FROM app_core.project_assignments pa WHERE pa.employee_id = e.employee_id) AS project_count
FROM app_core.employees e
JOIN app_core.departments d ON d.department_id = e.department_id
LEFT JOIN app_core.employees m ON m.employee_id = e.manager_id
WHERE e.is_active;

CREATE VIEW app_core.v_order_totals AS
SELECT
    o.order_id,
    c.company_name,
    o.status,
    o.ordered_at,
    COUNT(oi.order_item_id) AS line_count,
    COALESCE(SUM(oi.quantity), 0) AS total_units,
    app_core.fn_order_total(o.order_id) AS order_total,
    CASE
        WHEN app_core.fn_order_total(o.order_id) > c.credit_limit THEN 'OVER LIMIT'
        WHEN app_core.fn_order_total(o.order_id) > c.credit_limit * 0.8 THEN 'NEAR LIMIT'
        ELSE 'OK'
    END AS credit_check,
    SUM(app_core.fn_order_total(o.order_id)) OVER (PARTITION BY o.customer_id ORDER BY o.ordered_at) AS running_customer_total
FROM app_core.orders o
JOIN app_core.customers c ON c.customer_id = o.customer_id
LEFT JOIN app_core.order_items oi ON oi.order_id = o.order_id
GROUP BY o.order_id, c.company_name, c.credit_limit, o.status, o.ordered_at, o.customer_id;

REVOKE ALL ON SCHEMA app_core FROM PUBLIC;
REVOKE ALL ON ALL TABLES IN SCHEMA app_core FROM PUBLIC;
REVOKE ALL ON ALL SEQUENCES IN SCHEMA app_core FROM PUBLIC;

GRANT USAGE ON SCHEMA app_core TO app_readonly, app_readwrite, app_admin;
GRANT SELECT ON ALL TABLES IN SCHEMA app_core TO app_readonly;
REVOKE ALL ON app_core.audit_log FROM app_readonly;
GRANT SELECT (employee_id, department_id, first_name, last_name, hire_date, is_active) ON app_core.employees TO app_user_reporting;
GRANT INSERT, UPDATE, DELETE ON app_core.customers, app_core.orders, app_core.order_items, app_core.project_assignments TO app_readwrite;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA app_core TO app_readwrite;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA app_core TO app_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA app_core TO app_admin;
GRANT EXECUTE ON FUNCTION app_core.fn_order_total(bigint) TO app_readonly;
GRANT EXECUTE ON FUNCTION app_core.fn_employee_tenure_years(date) TO app_readonly;
REVOKE SELECT ON app_core.employees FROM app_readonly;
GRANT SELECT ON app_core.v_employee_overview TO app_readwrite;

ALTER TABLE app_core.orders ENABLE ROW LEVEL SECURITY;

CREATE POLICY orders_select_policy ON app_core.orders
    FOR SELECT
    TO app_readonly
    USING (created_by = current_user OR pg_has_role(current_user, 'app_readwrite', 'member'));

CREATE POLICY orders_modify_policy ON app_core.orders
    FOR ALL
    TO app_readwrite
    USING (created_by = current_user OR pg_has_role(current_user, 'app_admin', 'member'))
    WITH CHECK (created_by = current_user OR pg_has_role(current_user, 'app_admin', 'member'));

COMMENT ON SCHEMA app_core IS 'Core application schema created by complex migration';
COMMENT ON TABLE app_core.orders IS 'Customer orders protected by row level security';
COMMENT ON COLUMN app_core.employees.salary IS 'Gross annual salary in EUR';