DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS audit_logs;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    office_location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE NOT NULL,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(150) NOT NULL,
    start_date DATE,
    end_date DATE,
    department_id INTEGER REFERENCES departments(department_id),
    priority_level INTEGER
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    estimated_hours INTEGER,
    status VARCHAR(20) DEFAULT 'pending'
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    project_id INTEGER REFERENCES projects(project_id),
    assigned_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    role_description VARCHAR(100)
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(50),
    entity_name VARCHAR(50),
    entity_id INTEGER,
    changed_by VARCHAR(50),
    change_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;

GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;
GRANT SELECT ON project_assignments TO data_analyst;
GRANT SELECT ON audit_logs TO data_analyst;

INSERT INTO departments (department_id, department_name, office_location, budget) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (department_id, department_name, office_location, budget) VALUES (2, 'Marketing', 'Building B', 250000.00);
INSERT INTO departments (department_id, department_name, office_location, budget) VALUES (3, 'HR', 'Building C', 100000.00);

INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, salary) VALUES (101, 'Alice', 'Smith', 'alice@company.com', 1, '2020-01-15', 85000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, salary) VALUES (102, 'Bob', 'Jones', 'bob@company.com', 1, '2021-03-10', 78000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, salary) VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', 2, '2019-11-05', 65000.00);

INSERT INTO projects (project_id, project_name, start_date, end_date, department_id, priority_level) VALUES (501, 'Cloud Migration', '2023-01-01', '2023-12-31', 1, 1);
INSERT INTO projects (project_id, project_name, start_date, end_date, department_id, priority_level) VALUES (502, 'Brand Refresh', '2023-02-01', '2023-06-01', 2, 2);

INSERT INTO project_tasks (task_id, project_id, task_description, estimated_hours, status) VALUES (1001, 501, 'Database Schema Design', 40, 'completed');
INSERT INTO project_tasks (task_id, project_id, task_description, estimated_hours, status) VALUES (1002, 501, 'API Integration', 80, 'in_progress');
INSERT INTO project_tasks (task_id, project_id, task_description, estimated_hours, status) VALUES (1003, 502, 'Logo Redesign', 20, 'pending');

INSERT INTO project_assignments (assignment_id, employee_id, project_id, role_description) VALUES (9001, 101, 501, 'Lead Developer');
INSERT INTO project_assignments (assignment_id, employee_id, project_id, role_description) VALUES (9002, 102, 501, 'Backend Engineer');
INSERT INTO project_assignments (assignment_id, employee_id, project_id, role_description) VALUES (9003, 103, 502, 'Creative Director');

INSERT INTO audit_logs (event_type, entity_name, entity_id, changed_by) VALUES ('INSERT', 'department', 1, 'admin');
INSERT INTO audit_logs (event_type, entity_name, entity_id, changed_by) VALUES ('INSERT', 'employee', 101, 'admin');
INSERT INTO audit_logs (event_type, entity_name, entity_id, changed_by) VALUES ('INSERT', 'project', 501, 'admin');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN due_date DATE;

UPDATE employees SET middle_name = 'Ann' WHERE employee_id = 101;
UPDATE employees SET phone_number = '555-0101' WHERE employee_id = 101;
UPDATE departments SET internal_code = 'ENG-01' WHERE department_id = 1;
UPDATE projects SET progress_percentage = 25 WHERE project_id = 501;
UPDATE project_tasks SET due_date = '2023-12-01' WHERE task_id = 1002;

ALTER TABLE employees ADD COLUMN tax_id_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE departments ADD COLUMN head_of_department_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN is_primary_role BOOLEAN DEFAULT TRUE;
ALTER TABLE audit_logs ADD COLUMN raw_data TEXT;

UPDATE projects SET budget_estimate = 150000.00 WHERE project_id = 501;
UPDATE departments SET head_of_department_id = 101 WHERE department_id = 1;

ALTER TABLE employees RENAME TO staff_directory;
ALTER TABLE staff_directory RENAME COLUMN employee_id TO staff_id;
ALTER TABLE staff_directory RENAME COLUMN first_name TO given_name;
ALTER TABLE staff_directory RENAME COLUMN last_name TO family_name;
ALTER TABLE staff_directory RENAME COLUMN email TO contact_email;

ALTER TABLE departments RENAME TO company_units;
ALTER TABLE company_units RENAME COLUMN department_id TO unit_id;
ALTER TABLE company_units RENAME COLUMN department_name TO unit_name;

ALTER TABLE project_tasks RENAME TO work_items;
ALTER TABLE work_items RENAME COLUMN task_id TO item_id;
ALTER TABLE work_items RENAME COLUMN task_description TO item_desc;

ALTER TABLE projects RENAME TO initiative_list;
ALTER TABLE initiative_list RENAME COLUMN project_id TO initiative_id;
ALTER TABLE initiative_list RENAME COLUMN project_name TO initiative_title;

ALTER TABLE project_assignments RENAME TO effort_tracking;
ALTER TABLE effort_tracking RENAME COLUMN assignment_id TO effort_id;