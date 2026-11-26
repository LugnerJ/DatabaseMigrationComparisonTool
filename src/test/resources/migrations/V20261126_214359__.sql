DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS intern_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget_code VARCHAR(50),
    office_floor INTEGER,
    building_id INTEGER,
    head_employee_id INTEGER
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    dept_id INTEGER REFERENCES departments(dept_id),
    job_title VARCHAR(50),
    phone_number VARCHAR(20),
    work_status VARCHAR(20)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER,
    manager_id INTEGER REFERENCES employees(emp_id),
    status VARCHAR(20),
    budget_estimate NUMERIC(15, 2),
    description TEXT
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(150),
    assigned_to INTEGER REFERENCES employees(emp_id),
    deadline DATE,
    complexity_score INTEGER,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    notes TEXT
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    assignment_date DATE,
    role_description VARCHAR(100),
    percentage_allocation INTEGER,
    is_active BOOLEAN
);

CREATE ROLE manager_role;
CREATE ROLE intern_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;

GRANT SELECT ON departments TO intern_user;
GRANT SELECT ON employees TO intern_user;
GRANT SELECT ON projects TO intern_user;

INSERT INTO departments (dept_id, dept_name, location, budget_code, office_floor, building_id, head_employee_id) VALUES (1, 'Engineering', 'New York', 'B100', 5, 10, 101);
INSERT INTO departments (dept_id, dept_name, location, budget_code, office_floor, building_id, head_employee_id) VALUES (2, 'Marketing', 'London', 'M200', 2, 5, 102);
INSERT INTO departments (dept_id, dept_name, location, budget_code, office_floor, building_id, head_employee_id) VALUES (3, 'HR', 'Paris', 'H300', 1, 2, 103);

INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id, job_title, phone_number, work_status) VALUES (101, 'John', 'Doe', 'j.doe@company.com', '2020-01-10', 95000, 1, 'Manager', '555-0101', 'Full-time');
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id, job_title, phone_number, work_status) VALUES (102, 'Jane', 'Smith', 'j.smith@company.com', '2021-02-15', 85000, 2, 'Lead', '555-0102', 'Full-time');
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id, job_title, phone_number, work_status) VALUES (103, 'Alice', 'Brown', 'a.brown@company.com', '2019-05-20', 70000, 3, 'Specialist', '555-0103', 'Full-time');

INSERT INTO projects (project_id, project_name, start_date, end_date, priority_level, manager_id, status, budget_estimate, description) VALUES (1001, 'Cloud Migration', '2023-01-01', '2023-12-31', 1, 101, 'Active', 500000, 'Migrating on-prem servers to cloud infrastructure');
INSERT INTO projects (project_id, project_name, start_date, end_date, priority_level, manager_id, status, budget_estimate, description) VALUES (1002, 'Brand Overhaul', '2023-03-01', '2023-09-01', 2, 102, 'Active', 200000, 'Updating company brand assets and messaging');

INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, deadline, complexity_score, is_completed, estimated_hours, actual_hours, notes) VALUES (5001, 1001, 'Define Architecture', 101, '2023-02-01', 8, TRUE, 40, 45, 'Initial design finalized');
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, deadline, complexity_score, is_completed, estimated_hours, actual_hours, notes) VALUES (5002, 1001, 'Database Migration', 101, '2023-04-01', 9, FALSE, 120, 0, 'Pending extraction');
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, deadline, complexity_score, is_completed, estimated_hours, actual_hours, notes) VALUES (5003, 1002, 'Graphic Design', 102, '2023-05-01', 7, FALSE, 80, 20, 'In progress');

INSERT INTO project_assignments (assignment_id, project_id, emp_id, assignment_date, role_description, percentage_allocation, is_active) VALUES (9001, 1001, 101, '2023-01-01', 'Project Lead', 100, TRUE);
INSERT INTO project_assignments (assignment_id, project_id, emp_id, assignment_date, role_description, percentage_allocation, is_active) VALUES (9002, 1002, 102, '2023-03-01', 'Creative Lead', 50, TRUE);
INSERT INTO project_assignments (assignment_id, project_id, emp_id, assignment_date, role_description, percentage_allocation, is_active) VALUES (9003, 1001, 103, '2023-02-01', 'HR Support', 20, TRUE);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN years_experience INTEGER;
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE employees ADD COLUMN personal_email VARCHAR(100);
ALTER TABLE employees ADD COLUMN home_address VARCHAR(200);
ALTER TABLE employees ADD COLUMN city VARCHAR(50);
ALTER TABLE employees ADD COLUMN state VARCHAR(50);
ALTER TABLE employees ADD COLUMN zip_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN contract_value NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN language_preference VARCHAR(20);
ALTER TABLE projects ADD COLUMN storage_bucket_url VARCHAR(255);
ALTER TABLE projects ADD COLUMN audit_log_active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN version_major INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN version_minor INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN is_public BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN sub_task_count INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN flag_color VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN recurrence_rule VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN last_updated TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN created_by VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN modified_by VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN verification_status VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN feedback_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN work_type VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN effort_estimate_days INTEGER;
ALTER TABLE project_tasks ADD COLUMN quality_assurance_passed BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN environment_target VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN deployment_frequency VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN support_ticket_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN time_zone_offset INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN billing_rate_multiplier NUMERIC(5, 2);
ALTER TABLE project_tasks ADD COLUMN project_phase VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN business_unit_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN team_owner_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN approval_date DATE;
ALTER TABLE project_tasks ADD COLUMN approved_by VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN review_comments TEXT;
ALTER TABLE project_tasks ADD COLUMN next_review_date DATE;
ALTER TABLE project_tasks ADD COLUMN historical_data_archive_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN external_reference_number VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN meeting_id_link VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN file_attachment_count INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN platform_source VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN sync_status VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN migration_batch_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN validation_rules_version VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN encryption_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN access_scope VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN hardware_requirements TEXT;
ALTER TABLE project_tasks ADD COLUMN software_dependencies TEXT;
ALTER TABLE project_tasks ADD COLUMN performance_benchmark_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN cache_duration_minutes INTEGER;
ALTER TABLE project_tasks ADD COLUMN database_schema_version VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN compliance_standard VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN data_classification_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN retention_policy_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN audit_retention_years INTEGER;
ALTER TABLE project_tasks ADD COLUMN disaster_recovery_group_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN backup_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN failover_priority INTEGER;
ALTER TABLE project_tasks ADD COLUMN resource_group_tag VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN security_zone_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN traffic_source_analysis_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN marketing_campaign_reference VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN sales_lead_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN accounting_ledger_code VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN currency_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN tax_rate_applied NUMERIC(5, 4);
ALTER TABLE project_tasks ADD COLUMN net_amount NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN gross_amount NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN discount_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN shipping_method_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN tracking_number VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN warehouse_location_code VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN unit_of_measure VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN batch_number VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN expiration_date DATE;
ALTER TABLE project_tasks ADD COLUMN shelf_life_days INTEGER;
ALTER TABLE project_tasks ADD COLUMN reorder_point_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN vendor_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN procurement_order_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN shipping_status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN return_policy_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN warranty_period_months INTEGER;
ALTER TABLE project_tasks ADD COLUMN product_category_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN manufacturer_code VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN serial_number VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN item_condition VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN asset_tag_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN procurement_date DATE;
ALTER TABLE project_tasks ADD COLUMN retirement_date DATE;
ALTER TABLE project_tasks ADD COLUMN disposal_method VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN insurance_policy_number VARCHAR(100)