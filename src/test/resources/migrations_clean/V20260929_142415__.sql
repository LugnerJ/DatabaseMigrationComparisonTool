DROP VIEW IF EXISTS view_asset_financial_summary;
DROP VIEW IF EXISTS view_employee_audit_performance;
DROP TABLE IF EXISTS depreciation_records;
DROP TABLE IF EXISTS maintenance_schedules;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS assets;
DROP TABLE IF EXISTS asset_categories;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS audit_admin;
DROP USER IF EXISTS audit_reader;

CREATE USER audit_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER audit_reader WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(150) NOT NULL UNIQUE,
    cost_center_code VARCHAR(50) NOT NULL DEFAULT ('CC-' || upper(substring(md5(random()::text) from 1 for 4)) || '-' || extract(year from current_date)::text),
    budget NUMERIC(15, 2) NOT NULL DEFAULT 100000.00,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    department_id INTEGER NOT NULL,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    job_title VARCHAR(100) NOT NULL,
    hire_date DATE NOT NULL DEFAULT CURRENT_DATE,
    salary NUMERIC(12, 2) NOT NULL,
    system_access_token VARCHAR(64) DEFAULT (upper(substring(md5(random()::text || clock_timestamp()::text) from 1 for 32) || substring(md5(random()::text || clock_timestamp()::text) from 1 for 32))),
    CONSTRAINT fk_employee_department FOREIGN KEY (department_id) REFERENCES departments(department_id)
);

CREATE TABLE asset_categories (
    category_id SERIAL PRIMARY KEY,
    category_name VARCHAR(100) NOT NULL UNIQUE,
    depreciation_rate NUMERIC(5, 4) NOT NULL DEFAULT 0.1000,
    requires_audit BOOLEAN NOT NULL DEFAULT TRUE,
    description TEXT
);

CREATE TABLE assets (
    asset_id SERIAL PRIMARY KEY,
    asset_tag VARCHAR(100) NOT NULL UNIQUE,
    category_id INTEGER NOT NULL,
    assigned_employee_id INTEGER,
    purchase_date DATE NOT NULL,
    purchase_cost NUMERIC(15, 2) NOT NULL,
    current_value NUMERIC(15, 2) NOT NULL,
    status VARCHAR(50) NOT NULL DEFAULT 'Active',
    serial_number VARCHAR(100),
    specs TEXT,
    last_tracked_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_asset_category FOREIGN KEY (category_id) REFERENCES asset_categories(category_id),
    CONSTRAINT fk_asset_employee FOREIGN KEY (assigned_employee_id) REFERENCES employees(employee_id) ON DELETE CASCADE
);

CREATE TABLE audit_logs (
    audit_id SERIAL PRIMARY KEY,
    asset_id INTEGER NOT NULL,
    auditor_employee_id INTEGER NOT NULL,
    audit_date TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    verification_status VARCHAR(50) NOT NULL,
    physical_condition VARCHAR(100) NOT NULL,
    notes TEXT,
    anomaly_detected BOOLEAN DEFAULT FALSE,
    discrepancy_amount NUMERIC(15, 2) DEFAULT 0.00,
    CONSTRAINT fk_audit_asset FOREIGN KEY (asset_id) REFERENCES assets(asset_id) ON DELETE CASCADE,
    CONSTRAINT fk_audit_employee FOREIGN KEY (auditor_employee_id) REFERENCES employees(employee_id) ON DELETE CASCADE
);

CREATE TABLE maintenance_schedules (
    schedule_id SERIAL PRIMARY KEY,
    asset_id INTEGER NOT NULL,
    assigned_technician_id INTEGER NOT NULL,
    scheduled_date DATE NOT NULL,
    completion_date DATE,
    maintenance_type VARCHAR(100) NOT NULL,
    cost_estimate NUMERIC(12, 2) NOT NULL,
    actual_cost NUMERIC(12, 2),
    status VARCHAR(50) NOT NULL DEFAULT 'Scheduled',
    service_report TEXT,
    CONSTRAINT fk_maintenance_asset FOREIGN KEY (asset_id) REFERENCES assets(asset_id) ON DELETE CASCADE,
    CONSTRAINT fk_maintenance_employee FOREIGN KEY (assigned_technician_id) REFERENCES employees(employee_id) ON DELETE CASCADE
);

CREATE TABLE depreciation_records (
    record_id SERIAL PRIMARY KEY,
    asset_id INTEGER NOT NULL,
    calculation_date DATE NOT NULL DEFAULT CURRENT_DATE,
    depreciation_amount NUMERIC(15, 2) NOT NULL,
    accumulated_depreciation NUMERIC(15, 2) NOT NULL,
    book_value_post_depreciation NUMERIC(15, 2) NOT NULL,
    depreciation_method VARCHAR(50) DEFAULT 'Straight-Line',
    fiscal_year INTEGER NOT NULL,
    is_tax_deductible BOOLEAN NOT NULL DEFAULT TRUE,
    CONSTRAINT fk_depreciation_asset FOREIGN KEY (asset_id) REFERENCES assets(asset_id) ON DELETE CASCADE
);

ALTER TABLE departments ADD COLUMN description TEXT;

CREATE VIEW view_asset_financial_summary AS
SELECT 
    a.asset_id,
    a.asset_tag,
    ac.category_name,
    a.purchase_cost,
    a.current_value,
    (a.purchase_cost - a.current_value) AS total_depreciated_amount,
    CASE 
        WHEN a.purchase_cost > 0 
        THEN round(((a.purchase_cost - a.current_value) / a.purchase_cost) * 100, 2)
        ELSE 0.00
    END AS depreciation_percentage,
    coalesce(sum(dr.depreciation_amount), 0.00) AS recorded_depreciation_sum,
    coalesce(sum(ms.actual_cost), 0.00) AS total_maintenance_spent,
    (a.purchase_cost + coalesce(sum(ms.actual_cost), 0.00)) AS total_cost_of_ownership,
    CASE 
        WHEN coalesce(sum(ms.actual_cost), 0.00) > (a.purchase_cost * 0.5) THEN 'HIGH_MAINTENANCE'
        WHEN coalesce(sum(ms.actual_cost), 0.00) > (a.purchase_cost * 0.2) THEN 'MODERATE_MAINTENANCE'
        ELSE 'LOW_MAINTENANCE'
    END AS maintenance_intensity_status
FROM assets a
JOIN asset_categories ac ON a.category_id = ac.category_id
LEFT JOIN depreciation_records dr ON a.asset_id = dr.asset_id
LEFT JOIN maintenance_schedules ms ON a.asset_id = ms.asset_id AND ms.status = 'Completed'
GROUP BY a.asset_id, a.asset_tag, ac.category_name, a.purchase_cost, a.current_value;

CREATE VIEW view_employee_audit_performance AS
SELECT 
    e.employee_id,
    e.first_name || ' ' || e.last_name AS employee_full_name,
    d.department_name,
    count(al.audit_id) AS total_audits_conducted,
    sum(CASE WHEN al.anomaly_detected = TRUE THEN 1 ELSE 0 END) AS anomalies_found,
    coalesce(sum(al.discrepancy_amount), 0.00) AS total_discrepancy_value_uncovered,
    CASE 
        WHEN count(al.audit_id) > 0 
        THEN round((sum(CASE WHEN al.anomaly_detected = TRUE THEN 1.0 ELSE 0.0 END) / count(al.audit_id)) * 100, 2)
        ELSE 0.00
    END AS anomaly_detection_rate_pct
FROM employees e
JOIN departments d ON e.department_id = d.department_id
LEFT JOIN audit_logs al ON e.employee_id = al.auditor_employee_id
GROUP BY e.employee_id, e.first_name, e.last_name, d.department_name;

INSERT INTO departments (department_name, budget, is_active, description)
SELECT 
    'Department ' || g.id,
    (100000.00 + (g.id * 25000.50)),
    TRUE,
    'Enterprise divisional management office for department group ' || g.id
FROM generate_series(1, 5) AS g(id);

INSERT INTO employees (department_id, first_name, last_name, email, job_title, salary)
SELECT 
    d.department_id,
    case when g.id % 3 = 0 then 'Alice' when g.id % 3 = 1 then 'Bob' else 'Charlie' end,
    'Employee_' || g.id,
    'corporate_staff_' || g.id || '@enterprise-network.net',
    case when g.id % 5 = 0 then 'Lead Architect' when g.id % 5 = 1 then 'Senior Auditor' else 'Support Specialist' end,
    (55000.00 + (g.id * 4100.25))
FROM generate_series(1, 15) AS g(id)
CROSS JOIN LATERAL (
    SELECT department_id 
    FROM departments 
    ORDER BY department_id 
    LIMIT 1 OFFSET (g.id % 5)
) d;

INSERT INTO asset_categories (category_name, depreciation_rate, requires_audit, description) VALUES
('IT Systems & Servers', 0.2500, TRUE, 'High-end rack servers, virtualization physical nodes'),
('Workstation Equipment', 0.2000, TRUE, 'Corporate developer machines, testing devices'),
('Logistics Vehicles', 0.1200, FALSE, 'Fleet transportation assets, electric utility vans'),
('Mechanical Machinery', 0.1500, TRUE, 'High precision industrial machinery and automation platforms');

INSERT INTO assets (asset_tag, category_id, assigned_employee_id, purchase_date, purchase_cost, current_value, status, serial_number, specs)
SELECT 
    'AST-SYS-' || upper(substring(md5(g.id::text || 'asset_salt') from 1 for 6)) || '-' || (5000 + g.id),
    (g.id % 4) + 1,
    e.employee_id,
    CURRENT_DATE - (g.id * 12),
    (1200.00 + (g.id * 255.00)),
    (1200.00 + (g.id * 255.00)) * (1.0 - ((g.id % 4) * 0.08)),
    case when g.id % 9 = 0 then 'Under Repair' else 'Active' end,
    upper(substring(md5(random()::text) from 1 for 16)),
    'System Configuration Specification Matrix #' || g.id || ': High performance execution setup.'
FROM generate_series(1, 40) AS g(id)
LEFT JOIN LATERAL (
    SELECT employee_id 
    FROM employees 
    ORDER BY employee_id 
    LIMIT 1 OFFSET (g.id % 15)
) e ON TRUE;

INSERT INTO audit_logs (asset_id, auditor_employee_id, audit_date, verification_status, physical_condition, notes, anomaly_detected, discrepancy_amount)
SELECT 
    a.asset_id,
    e.employee_id,
    CURRENT_TIMESTAMP - (g.id * interval '3 days'),
    case when g.id % 8 = 0 then 'Investigation Required' else 'Passed' end,
    case when g.id % 5 = 0 then 'Degraded' when g.id % 3 = 0 then 'Acceptable' else 'Excellent' end,
    'Periodic structural verification process execute ID ' || g.id,
    case when g.id % 8 = 0 then TRUE else FALSE end,
    case when g.id % 8 = 0 then (a.purchase_cost * 0.22) else 0.00 end
FROM generate_series(1, 25) AS g(id)
JOIN LATERAL (
    SELECT asset_id, purchase_cost 
    FROM assets 
    ORDER BY asset_id 
    LIMIT 1 OFFSET (g.id % 40)
) a ON TRUE
JOIN LATERAL (
    SELECT employee_id 
    FROM employees 
    ORDER BY employee_id 
    LIMIT 1 OFFSET ((g.id + 4) % 15)
) e ON TRUE;

INSERT INTO maintenance_schedules (asset_id, assigned_technician_id, scheduled_date, completion_date, maintenance_type, cost_estimate, actual_cost, status, service_report)
SELECT 
    a.asset_id,
    e.employee_id,
    CURRENT_DATE - (g.id * 8),
    case when g.id % 2 = 0 then CURRENT_DATE - (g.id * 8) + 3 else NULL end,
    case when g.id % 3 = 0 then 'Component Replacement' when g.id % 2 = 0 then 'Calibration' else 'Emergency Intervention' end,
    (150.00 + (g.id * 22.50)),
    case when g.id % 2 = 0 then (165.00 + (g.id * 22.50)) else NULL end,
    case when g.id % 2 = 0 then 'Completed' else 'Scheduled' end,
    case when g.id % 2 = 0 then 'Detailed restoration routine finished successfully. Tested system parameters.' else NULL end
FROM generate_series(1, 20) AS g(id)
JOIN LATERAL (
    SELECT asset_id 
    FROM assets 
    ORDER BY asset_id 
    LIMIT 1 OFFSET ((g.id * 3) % 40)
) a ON TRUE
JOIN LATERAL (
    SELECT employee_id 
    FROM employees 
    ORDER BY employee_id 
    LIMIT 1 OFFSET ((g.id * 5) % 15)
) e ON TRUE;

INSERT INTO depreciation_records (asset_id, calculation_date, depreciation_amount, accumulated_depreciation, book_value_post_depreciation, fiscal_year)
SELECT 
    a.asset_id,
    CURRENT_DATE - 365,
    a.purchase_cost * ac.depreciation_rate,
    a.purchase_cost * ac.depreciation_rate,
    a.purchase_cost * (1.0 - ac.depreciation_rate),
    extract(year from CURRENT_DATE)::integer - 1
FROM assets a
JOIN asset_categories ac ON a.category_id = ac.category_id;

REVOKE ALL PRIVILEGES ON ALL TABLES IN SCHEMA public FROM audit_admin;
REVOKE ALL PRIVILEGES ON ALL TABLES IN SCHEMA public FROM audit_reader;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO audit_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO audit_admin;

GRANT SELECT ON TABLE assets TO audit_reader;
GRANT SELECT ON TABLE asset_categories TO audit_reader;
GRANT SELECT ON TABLE audit_logs TO audit_reader;
GRANT SELECT ON TABLE view_asset_financial_summary TO audit_reader;
GRANT SELECT ON TABLE view_employee_audit_performance TO audit_reader;