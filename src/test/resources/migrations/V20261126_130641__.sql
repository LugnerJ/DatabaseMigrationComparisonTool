DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS staff_user;
CREATE ROLE manager_role;
CREATE ROLE staff_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    established_date DATE,
    department_head_id INTEGER,
    status_code CHAR(5),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP
);
CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    hire_date DATE,
    department_id INTEGER REFERENCES departments(department_id),
    salary INTEGER,
    job_title VARCHAR(50),
    phone_number VARCHAR(20),
    is_manager BOOLEAN DEFAULT FALSE,
    date_of_birth DATE,
    address TEXT,
    city VARCHAR(50),
    postal_code VARCHAR(20),
    country VARCHAR(50),
    emergency_contact VARCHAR(100),
    notes TEXT
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER,
    project_manager_id INTEGER REFERENCES employees(employee_id),
    department_id INTEGER REFERENCES departments(department_id),
    description TEXT,
    budget_allocated INTEGER,
    is_completed BOOLEAN DEFAULT FALSE,
    phase VARCHAR(20),
    external_reference_id VARCHAR(50),
    metadata_info TEXT
);
CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(employee_id),
    task_description TEXT,
    deadline TIMESTAMP,
    is_urgent BOOLEAN DEFAULT FALSE,
    status VARCHAR(20),
    estimated_hours INTEGER,
    actual_hours INTEGER,
    creation_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_modified_timestamp TIMESTAMP,
    review_required BOOLEAN DEFAULT TRUE,
    category_label VARCHAR(50)
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_in_project VARCHAR(50),
    allocation_percentage INTEGER,
    start_date DATE,
    end_date DATE,
    is_active BOOLEAN DEFAULT TRUE,
    comments TEXT,
    performance_rating INTEGER,
    approved_by_manager INTEGER
);
GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;
GRANT SELECT ON departments TO staff_user;
GRANT SELECT ON employees TO staff_user;
GRANT SELECT ON projects TO staff_user;
GRANT SELECT, UPDATE ON tasks TO staff_user;
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN internal_rank INTEGER;
ALTER TABLE employees ADD COLUMN clearance_level INTEGER;
ALTER TABLE employees ADD COLUMN skill_set TEXT;
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER;
ALTER TABLE projects ADD COLUMN archive_status BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN visibility_setting VARCHAR(20);
ALTER TABLE projects ADD COLUMN compliance_flag BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN technical_debt_score INTEGER;
ALTER TABLE tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE tasks ADD COLUMN recurrence_rule VARCHAR(100);
ALTER TABLE tasks ADD COLUMN client_notification_sent BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN quality_assurance_passed BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN resource_allocation_id INTEGER;
ALTER TABLE departments ADD COLUMN regional_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER;
ALTER TABLE departments ADD COLUMN primary_system_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN operational_hours VARCHAR(50);
ALTER TABLE departments ADD COLUMN public_contact_email VARCHAR(100);
INSERT INTO departments (department_id, department_name, location) VALUES (1, 'Engineering', 'Building A');
INSERT INTO departments (department_id, department_name, location) VALUES (2, 'Operations', 'Building B');
INSERT INTO employees (employee_id, first_name, last_name, email, department_id) VALUES (101, 'John', 'Doe', 'jdoe@corp.com', 1);
INSERT INTO employees (employee_id, first_name, last_name, email, department_id) VALUES (102, 'Jane', 'Smith', 'jsmith@corp.com', 2);
INSERT INTO projects (project_id, project_name, department_id) VALUES (500, 'Migration Project', 1);
INSERT INTO tasks (task_id, project_id, task_description) VALUES (9001, 500, 'Review SQL');
INSERT INTO project_assignments (assignment_id, project_id, employee_id) VALUES (1001, 500, 101);
UPDATE employees SET job_title = 'Senior Developer' WHERE employee_id = 101;
UPDATE projects SET phase = 'Planning' WHERE project_id = 500;
UPDATE tasks SET status = 'In Progress' WHERE task_id = 9001;
UPDATE departments SET budget = 500000.00 WHERE department_id = 1;
UPDATE project_assignments SET role_in_project = 'Lead' WHERE assignment_id = 1001;
DELETE FROM tasks WHERE task_id = 9001 AND status = 'Invalid';
DELETE FROM project_assignments WHERE assignment_id = 1001 AND is_active = FALSE;
DELETE FROM employees WHERE employee_id = -1;
DELETE FROM projects WHERE project_id = -1;
DELETE FROM departments WHERE department_id = -1