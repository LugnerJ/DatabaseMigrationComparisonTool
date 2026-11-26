DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_data;
DROP TABLE IF EXISTS employee_records;
DROP TABLE IF EXISTS department_directory;
DROP TABLE IF EXISTS company_assets;
DROP USER IF EXISTS hr_manager;
DROP USER IF EXISTS data_analyst;

CREATE USER hr_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE company_assets (
    asset_id INTEGER PRIMARY KEY,
    asset_name TEXT NOT NULL,
    asset_value NUMERIC(15, 2),
    purchase_date DATE,
    maintenance_interval INTEGER,
    assigned_to_id INTEGER,
    status_flag BOOLEAN DEFAULT TRUE,
    warranty_expiry DATE
);

CREATE TABLE department_directory (
    dept_id INTEGER PRIMARY KEY,
    dept_name TEXT NOT NULL,
    dept_location TEXT,
    budget_allocation NUMERIC(15, 2),
    head_count INTEGER,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN
);

CREATE TABLE employee_records (
    emp_id INTEGER PRIMARY KEY,
    first_name TEXT,
    last_name TEXT,
    email_address TEXT UNIQUE,
    hire_date DATE,
    salary_grade INTEGER,
    dept_id INTEGER REFERENCES department_directory(dept_id),
    years_of_service INTEGER,
    performance_rating INTEGER
);

CREATE TABLE project_data (
    project_id INTEGER PRIMARY KEY,
    project_title TEXT,
    start_date DATE,
    end_date DATE,
    total_budget NUMERIC(15, 2),
    priority_level INTEGER,
    is_completed BOOLEAN
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES project_data(project_id),
    task_description TEXT,
    estimated_hours NUMERIC(10, 2),
    actual_hours NUMERIC(10, 2),
    assigned_employee_id INTEGER REFERENCES employee_records(emp_id),
    deadline DATE
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    employee_id INTEGER REFERENCES employee_records(emp_id),
    role_name TEXT,
    assignment_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    billing_rate NUMERIC(10, 2)
);

ALTER TABLE company_assets ADD COLUMN depreciation_rate NUMERIC(5, 2);
ALTER TABLE company_assets ADD COLUMN asset_type TEXT;
ALTER TABLE company_assets ADD COLUMN last_audit_date DATE;
ALTER TABLE company_assets ADD COLUMN insurance_provider TEXT;
ALTER TABLE company_assets ADD COLUMN storage_location TEXT;
ALTER TABLE company_assets ADD COLUMN technical_specs TEXT;
ALTER TABLE department_directory ADD COLUMN region_code TEXT;
ALTER TABLE department_directory ADD COLUMN office_phone TEXT;
ALTER TABLE department_directory ADD COLUMN floor_number INTEGER;
ALTER TABLE department_directory ADD COLUMN is_remote_enabled BOOLEAN;
ALTER TABLE employee_records ADD COLUMN middle_name TEXT;
ALTER TABLE employee_records ADD COLUMN home_address TEXT;
ALTER TABLE employee_records ADD COLUMN emergency_contact_name TEXT;
ALTER TABLE employee_records ADD COLUMN emergency_contact_phone TEXT;
ALTER TABLE employee_records ADD COLUMN skill_set TEXT;
ALTER TABLE project_data ADD COLUMN client_name TEXT;
ALTER TABLE project_data ADD COLUMN contract_number TEXT;
ALTER TABLE project_data ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE project_data ADD COLUMN project_manager_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN priority_weight INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_billable BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN task_category TEXT;
ALTER TABLE project_tasks ADD COLUMN completion_percentage INTEGER;
ALTER TABLE project_assignments ADD COLUMN approved_by_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN comments TEXT;
ALTER TABLE project_assignments ADD COLUMN internal_reference_code TEXT;

GRANT SELECT, INSERT, UPDATE ON company_assets TO hr_manager;
GRANT SELECT, INSERT, UPDATE ON department_directory TO hr_manager;
GRANT SELECT, INSERT, UPDATE ON employee_records TO hr_manager;
GRANT SELECT ON project_data TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;
GRANT SELECT ON project_assignments TO data_analyst;

INSERT INTO department_directory (dept_id, dept_name, budget_allocation, is_active) VALUES (1, 'Engineering', 500000.00, TRUE);
INSERT INTO department_directory (dept_id, dept_name, budget_allocation, is_active) VALUES (2, 'Human Resources', 200000.00, TRUE);
INSERT INTO department_directory (dept_id, dept_name, budget_allocation, is_active) VALUES (3, 'Finance', 300000.00, TRUE);

INSERT INTO employee_records (emp_id, first_name, last_name, email_address, dept_id) VALUES (101, 'John', 'Doe', 'john.doe@corp.com', 1);
INSERT INTO employee_records (emp_id, first_name, last_name, email_address, dept_id) VALUES (102, 'Jane', 'Smith', 'jane.smith@corp.com', 2);
INSERT INTO employee_records (emp_id, first_name, last_name, email_address, dept_id) VALUES (103, 'Alice', 'Brown', 'alice.brown@corp.com', 1);

INSERT INTO project_data (project_id, project_title, total_budget) VALUES (1001, 'Cloud Migration', 150000.00);
INSERT INTO project_data (project_id, project_title, total_budget) VALUES (1002, 'Data Warehouse', 250000.00);

INSERT INTO project_tasks (task_id, project_id, task_description) VALUES (5001, 1001, 'Setup Instances');
INSERT INTO project_tasks (task_id, project_id, task_description) VALUES (5002, 1001, 'Migrate Databases');
INSERT INTO project_tasks (task_id, project_id, task_description) VALUES (5003, 1002, 'Define Schema');

INSERT INTO project_assignments (assignment_id, task_id, employee_id, role_name) VALUES (9001, 5001, 101, 'Lead Engineer');
INSERT INTO project_assignments (assignment_id, task_id, employee_id, role_name) VALUES (9002, 5002, 103, 'DBA');
INSERT INTO project_assignments (assignment_id, task_id, employee_id, role_name) VALUES (9003, 5003, 101, 'Architect');

INSERT INTO company_assets (asset_id, asset_name, asset_value) VALUES (8001, 'Laptop X1', 1200.00);
INSERT INTO company_assets (asset_id, asset_name, asset_value) VALUES (8002, 'Monitor 4K', 450.00);
INSERT INTO company_assets (asset_id, asset_name, asset_value) VALUES (8003, 'Workstation Pro', 2500.00);
INSERT INTO company_assets (asset_id, asset_name, asset_value) VALUES (8004, 'Server Rack', 8000.00);
INSERT INTO company_assets (asset_id, asset_name, asset_value) VALUES (8005, 'Network Switch', 3000.00);
INSERT INTO company_assets (asset_id, asset_name, asset_value) VALUES (8006, 'Office Chair', 250.00);
INSERT INTO company_assets (asset_id, asset_name, asset_value) VALUES (8007, 'Desk Lamp', 50.00);
INSERT INTO company_assets (asset_id, asset_name, asset_value) VALUES (8008, 'Projector', 600.00);
INSERT INTO company_assets (asset_id, asset_name, asset_value) VALUES (8009, 'Headset', 120.00);
INSERT INTO company_assets (asset_id, asset_name, asset_value) VALUES (8010, 'Router', 350.00);