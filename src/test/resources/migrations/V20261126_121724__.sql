DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_tasks;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS analyst_user;
DROP ROLE IF EXISTS manager_user;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    budget NUMERIC(15, 2) DEFAULT 0.00,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    salary NUMERIC(12, 2),
    hire_date DATE,
    metadata_info TEXT
);
CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(50),
    action_type VARCHAR(20),
    user_performed VARCHAR(100),
    log_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);
CREATE TABLE employee_tasks (
    task_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(id),
    task_description TEXT,
    priority INTEGER,
    start_date DATE,
    due_date DATE,
    status VARCHAR(50)
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255),
    employee_id INTEGER REFERENCES employees(id),
    allocation_percentage NUMERIC(5, 2),
    is_lead BOOLEAN
);
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employee_tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_user;
INSERT INTO departments (name, code, budget) VALUES ('Engineering', 'ENG', 500000.00);
INSERT INTO departments (name, code, budget) VALUES ('Human Resources', 'HR', 150000.00);
INSERT INTO departments (name, code, budget) VALUES ('Finance', 'FIN', 300000.00);
INSERT INTO departments (name, code, budget) VALUES ('Marketing', 'MKT', 250000.00);
INSERT INTO departments (name, code, budget) VALUES ('Sales', 'SLS', 400000.00);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('John', 'Doe', 'john.doe@corp.com', 1, 85000.00);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 1, 92000.00);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Alice', 'Brown', 'alice.brown@corp.com', 2, 65000.00);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Bob', 'White', 'bob.white@corp.com', 3, 75000.00);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Charlie', 'Davis', 'charlie.davis@corp.com', 4, 70000.00);
INSERT INTO employee_tasks (employee_id, task_description, priority, status) VALUES (1, 'Optimize database queries', 1, 'In Progress');
INSERT INTO employee_tasks (employee_id, task_description, priority, status) VALUES (2, 'Migrate cloud infrastructure', 2, 'Pending');
INSERT INTO employee_tasks (employee_id, task_description, priority, status) VALUES (3, 'Review benefits package', 3, 'Completed');
INSERT INTO employee_tasks (employee_id, task_description, priority, status) VALUES (4, 'Prepare quarterly reports', 1, 'In Progress');
INSERT INTO employee_tasks (employee_id, task_description, priority, status) VALUES (5, 'Update social media assets', 4, 'Pending');
INSERT INTO project_assignments (project_name, employee_id, allocation_percentage, is_lead) VALUES ('Project Alpha', 1, 100.00, TRUE);
INSERT INTO project_assignments (project_name, employee_id, allocation_percentage, is_lead) VALUES ('Project Alpha', 2, 50.00, FALSE);
INSERT INTO project_assignments (project_name, employee_id, allocation_percentage, is_lead) VALUES ('Project Beta', 4, 100.00, TRUE);
INSERT INTO project_assignments (project_name, employee_id, allocation_percentage, is_lead) VALUES ('Project Gamma', 3, 75.00, TRUE);
INSERT INTO project_assignments (project_name, employee_id, allocation_percentage, is_lead) VALUES ('Project Delta', 5, 100.00, TRUE);
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE departments ADD COLUMN location VARCHAR(255);
ALTER TABLE departments ADD COLUMN head_of_department VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE employee_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE employee_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE audit_logs ADD COLUMN severity_level INTEGER;
ALTER TABLE audit_logs ADD COLUMN request_id VARCHAR(50);
ALTER TABLE employees ALTER COLUMN first_name SET DATA TYPE VARCHAR(150);
ALTER TABLE employees ALTER COLUMN last_name SET DATA TYPE VARCHAR(150);
ALTER TABLE departments ALTER COLUMN name SET DATA TYPE VARCHAR(300);
ALTER TABLE project_assignments ALTER COLUMN project_name SET DATA TYPE VARCHAR(300);
ALTER TABLE employee_tasks ALTER COLUMN status SET DATA TYPE VARCHAR(100);
ALTER TABLE audit_logs ALTER COLUMN action_type SET DATA TYPE VARCHAR(50);
ALTER TABLE employees RENAME COLUMN metadata_info TO notes;
ALTER TABLE departments RENAME COLUMN name TO dept_name;
ALTER TABLE employee_tasks RENAME COLUMN task_description TO description;
ALTER TABLE project_assignments RENAME COLUMN allocation_percentage TO effort_percent;
ALTER TABLE audit_logs RENAME COLUMN log_timestamp TO created_at;
ALTER TABLE employees ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN clearance_level INTEGER DEFAULT 1;
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE departments ADD COLUMN cost_center VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN phase VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN client_name VARCHAR(255);
ALTER TABLE employee_tasks ADD COLUMN is_recurring BOOLEAN DEFAULT FALSE;
ALTER TABLE employee_tasks ADD COLUMN assigned_by INTEGER;
ALTER TABLE audit_logs ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE audit_logs ADD COLUMN device_info TEXT;
ALTER TABLE employees ALTER COLUMN email SET DEFAULT 'not-set@corp.com';
ALTER TABLE departments ALTER COLUMN budget SET DEFAULT 0;
ALTER TABLE employee_tasks ALTER COLUMN priority SET DEFAULT 3;
ALTER TABLE project_assignments ALTER COLUMN effort_percent SET DEFAULT 0.00;
ALTER TABLE audit_logs ALTER COLUMN severity_level SET DEFAULT 0;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN profile_picture_url TEXT;
ALTER TABLE departments ADD COLUMN office_building VARCHAR(100);
ALTER TABLE departments ADD COLUMN office_floor INTEGER;
ALTER TABLE project_assignments ADD COLUMN milestone_due_date DATE;
ALTER TABLE project_assignments ADD COLUMN budget_impact NUMERIC(12, 2);
ALTER TABLE employee_tasks ADD COLUMN dependencies TEXT;
ALTER TABLE employee_tasks ADD COLUMN completion_percentage INTEGER;
ALTER TABLE audit_logs ADD COLUMN error_code VARCHAR(20);
ALTER TABLE audit_logs ADD COLUMN trace_id VARCHAR(100);
ALTER TABLE employees RENAME TO staff_directory;
ALTER TABLE staff_directory RENAME TO staff_records;
ALTER TABLE departments RENAME TO organizational_units;
ALTER TABLE organizational_units RENAME TO org_departments;
ALTER TABLE employee_tasks RENAME TO work_queue;
ALTER TABLE work_queue RENAME TO task_manager;
ALTER TABLE project_assignments RENAME TO resource_allocation;
ALTER TABLE resource_allocation RENAME TO project_load;
ALTER TABLE audit_logs RENAME TO system_audit_trail;
ALTER TABLE system_audit_trail RENAME TO ops_logs;