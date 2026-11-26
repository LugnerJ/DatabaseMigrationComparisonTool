DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS employee_user;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE,
    salary NUMERIC(15, 2),
    active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    department_id INTEGER REFERENCES departments(department_id)
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    description TEXT,
    priority INTEGER,
    status VARCHAR(50),
    deadline TIMESTAMP WITH TIME ZONE
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description VARCHAR(255),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE employee_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_user;

GRANT SELECT ON departments TO employee_user;
GRANT SELECT ON employees TO employee_user;
GRANT SELECT ON projects TO employee_user;
GRANT SELECT, UPDATE(status) ON tasks TO employee_user;
GRANT SELECT ON project_assignments TO employee_user;

INSERT INTO departments (department_id, name, location) VALUES (1, 'Engineering', 'Building A');
INSERT INTO departments (department_id, name, location) VALUES (2, 'Marketing', 'Building B');
INSERT INTO departments (department_id, name, location) VALUES (3, 'Human Resources', 'Building C');
INSERT INTO departments (department_id, name, location) VALUES (4, 'Sales', 'Building D');
INSERT INTO departments (department_id, name, location) VALUES (5, 'Support', 'Building E');

INSERT INTO employees (employee_id, first_name, last_name, email, department_id, salary) VALUES (101, 'Alice', 'Smith', 'alice@example.com', 1, 95000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, salary) VALUES (102, 'Bob', 'Johnson', 'bob@example.com', 1, 85000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, salary) VALUES (103, 'Charlie', 'Brown', 'charlie@example.com', 2, 75000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, salary) VALUES (104, 'Diana', 'Prince', 'diana@example.com', 3, 80000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, salary) VALUES (105, 'Eve', 'Davis', 'eve@example.com', 4, 70000.00);

INSERT INTO projects (project_id, title, budget, department_id) VALUES (501, 'Database Migration', 50000.00, 1);
INSERT INTO projects (project_id, title, budget, department_id) VALUES (502, 'Web Portal Update', 30000.00, 1);
INSERT INTO projects (project_id, title, budget, department_id) VALUES (503, 'Summer Campaign', 20000.00, 2);
INSERT INTO projects (project_id, title, budget, department_id) VALUES (504, 'Employee Training', 15000.00, 3);
INSERT INTO projects (project_id, title, budget, department_id) VALUES (505, 'Lead Gen System', 40000.00, 4);

INSERT INTO tasks (task_id, project_id, description, priority, status) VALUES (1001, 501, 'Setup PG16', 1, 'In Progress');
INSERT INTO tasks (task_id, project_id, description, priority, status) VALUES (1002, 501, 'Data Backup', 1, 'Pending');
INSERT INTO tasks (task_id, project_id, description, priority, status) VALUES (1003, 502, 'CSS Refactor', 2, 'Pending');
INSERT INTO tasks (task_id, project_id, description, priority, status) VALUES (1004, 503, 'Social Media Post', 3, 'Completed');
INSERT INTO tasks (task_id, project_id, description, priority, status) VALUES (1005, 505, 'Lead Enrichment', 2, 'In Progress');

INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_description) VALUES (1, 501, 101, 'Lead Architect');
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_description) VALUES (2, 501, 102, 'Developer');
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_description) VALUES (3, 502, 102, 'Front-end Lead');
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_description) VALUES (4, 503, 103, 'Campaign Manager');
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_description) VALUES (5, 505, 105, 'Sales Liaison');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN budget_cap NUMERIC(15,2);
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE project_assignments ADD COLUMN is_primary_role BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE departments ADD COLUMN manager_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN project_type VARCHAR(100);
ALTER TABLE tasks ADD COLUMN completion_percentage INTEGER;
ALTER TABLE project_assignments ADD COLUMN allocation_pct INTEGER;
ALTER TABLE employees ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN region VARCHAR(100);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN notes TEXT;
ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE departments ADD COLUMN office_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN risk_assessment TEXT;
ALTER TABLE tasks ADD COLUMN reviewer_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN security_clearance VARCHAR(50);
ALTER TABLE employees ADD COLUMN bank_account VARCHAR(50);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE tasks ADD COLUMN log_entry TEXT;
ALTER TABLE project_assignments ADD COLUMN review_cycle_days INTEGER;
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN has_parking BOOLEAN;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE tasks ADD COLUMN quality_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN access_level VARCHAR(20);
ALTER TABLE employees ADD COLUMN job_title VARCHAR(100);
ALTER TABLE departments ADD COLUMN cleaning_crew VARCHAR(100);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN;
ALTER TABLE tasks ADD COLUMN resolution_notes TEXT;
ALTER TABLE project_assignments ADD COLUMN project_role_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN current_manager_id INTEGER;
ALTER TABLE departments ADD COLUMN access_card_required BOOLEAN;
ALTER TABLE projects ADD COLUMN q1_goal VARCHAR(255);
ALTER TABLE tasks ADD COLUMN archive_status VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN compliance_check_date DATE;
ALTER TABLE employees ADD COLUMN years_of_service INTEGER;
ALTER TABLE departments ADD COLUMN cafeteria_available BOOLEAN;
ALTER TABLE projects ADD COLUMN legacy_system_id VARCHAR(50);
ALTER TABLE tasks ADD COLUMN recurring_event_id VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN contract_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN employment_type VARCHAR(50);
ALTER TABLE departments ADD COLUMN fire_safety_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN regulatory_body VARCHAR(100);
ALTER TABLE tasks ADD COLUMN blocker_status VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN overtime_eligible BOOLEAN;
ALTER TABLE employees ADD COLUMN base_hours_per_week INTEGER;
ALTER TABLE departments ADD COLUMN noise_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN feasibility_score INTEGER;
ALTER TABLE tasks ADD COLUMN validation_code VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN vendor_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN remote_work_status VARCHAR(20);
ALTER TABLE departments ADD COLUMN ventilation_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN cloud_infrastructure_id VARCHAR(50);
ALTER TABLE tasks ADD COLUMN automated_testing_enabled BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN time_zone_offset INTEGER;
ALTER TABLE employees ADD COLUMN office_desk_id VARCHAR(20);
ALTER TABLE departments ADD COLUMN water_coolers_count INTEGER;
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(50);
ALTER TABLE tasks ADD COLUMN data_security_label VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN supervisor_comment TEXT;