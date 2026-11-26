DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_performance;
DROP TABLE IF EXISTS inventory_logs;
DROP TABLE IF EXISTS product_stock;
DROP TABLE IF EXISTS employee_records;
DROP TABLE IF EXISTS company_projects;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget_limit NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE company_projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    start_date DATE,
    end_date DATE,
    priority_level SMALLINT
);

CREATE TABLE employee_records (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary_grade SMALLINT,
    contract_type VARCHAR(50)
);

CREATE TABLE product_stock (
    product_id SERIAL PRIMARY KEY,
    sku VARCHAR(50) UNIQUE,
    product_name TEXT,
    quantity_on_hand INTEGER,
    reorder_level INTEGER,
    warehouse_zone VARCHAR(10)
);

CREATE TABLE inventory_logs (
    log_id SERIAL PRIMARY KEY,
    product_id INTEGER REFERENCES product_stock(product_id),
    change_amount INTEGER,
    transaction_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    reason_code VARCHAR(50)
);

CREATE TABLE employee_performance (
    review_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employee_records(emp_id),
    review_date DATE,
    performance_score INTEGER,
    reviewer_name VARCHAR(255),
    comments TEXT
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES company_projects(project_id),
    emp_id INTEGER REFERENCES employee_records(emp_id),
    role_description VARCHAR(255),
    hours_allocated NUMERIC(10, 2)
);

CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON company_projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employee_records TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employee_performance TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_user;

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON company_projects TO analyst_user;
GRANT SELECT ON product_stock TO analyst_user;
GRANT SELECT ON inventory_logs TO analyst_user;
GRANT SELECT ON employee_performance TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN division_head VARCHAR(100);
ALTER TABLE departments ADD COLUMN remote_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN annual_tax_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN site_manager VARCHAR(100);

ALTER TABLE company_projects ADD COLUMN project_manager VARCHAR(100);
ALTER TABLE company_projects ADD COLUMN funding_source VARCHAR(100);
ALTER TABLE company_projects ADD COLUMN description TEXT;
ALTER TABLE company_projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE company_projects ADD COLUMN project_uuid UUID;

ALTER TABLE employee_records ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employee_records ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE employee_records ADD COLUMN job_title VARCHAR(100);
ALTER TABLE employee_records ADD COLUMN office_building VARCHAR(50);
ALTER TABLE employee_records ADD COLUMN security_clearance_level SMALLINT;

ALTER TABLE product_stock ADD COLUMN supplier_name VARCHAR(200);
ALTER TABLE product_stock ADD COLUMN last_audit_date DATE;
ALTER TABLE product_stock ADD COLUMN storage_temp_celsius NUMERIC(5, 2);
ALTER TABLE product_stock ADD COLUMN shelf_life_days INTEGER;
ALTER TABLE product_stock ADD COLUMN manufacturing_country VARCHAR(100);

ALTER TABLE inventory_logs ADD COLUMN verified_by VARCHAR(100);
ALTER TABLE inventory_logs ADD COLUMN warehouse_aisle VARCHAR(10);
ALTER TABLE inventory_logs ADD COLUMN pallet_id VARCHAR(50);
ALTER TABLE inventory_logs ADD COLUMN shipping_method VARCHAR(50);
ALTER TABLE inventory_logs ADD COLUMN batch_number VARCHAR(50);

ALTER TABLE employee_performance ADD COLUMN training_hours_completed INTEGER;
ALTER TABLE employee_performance ADD COLUMN peer_review_score NUMERIC(3, 2);
ALTER TABLE employee_performance ADD COLUMN career_path_notes TEXT;
ALTER TABLE employee_performance ADD COLUMN goal_achievement_percentage NUMERIC(5, 2);
ALTER TABLE employee_performance ADD COLUMN certification_acquired VARCHAR(255);

ALTER TABLE project_assignments ADD COLUMN phase_name VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN cost_center_code VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN time_zone_offset INTERVAL;
ALTER TABLE project_assignments ADD COLUMN billable_hours BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN approval_status VARCHAR(20);