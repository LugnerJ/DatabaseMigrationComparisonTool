DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS employee_projects;
DROP TABLE IF EXISTS project_phases;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS lead_developer;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    department_id INTEGER REFERENCES departments(id),
    salary INTEGER,
    hire_date DATE,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(500) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(id)
);

CREATE TABLE project_phases (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    phase_name VARCHAR(100),
    order_index INTEGER,
    status VARCHAR(50)
);

CREATE TABLE employee_projects (
    id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(id),
    project_id INTEGER REFERENCES projects(id),
    role_description VARCHAR(200),
    allocation_percentage INTEGER
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    phase_id INTEGER REFERENCES project_phases(id),
    title VARCHAR(255),
    estimated_hours INTEGER,
    actual_hours INTEGER,
    priority INTEGER,
    due_date DATE
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER lead_developer WITH PASSWORD 'iAmAHighlySecure!Password!1';

ALTER TABLE departments ADD COLUMN internal_notes TEXT;
ALTER TABLE departments ADD COLUMN office_location VARCHAR(200);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(200);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN assignee_id INTEGER REFERENCES employees(id);
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_phases TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employee_projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager;

GRANT SELECT ON departments TO lead_developer;
GRANT SELECT ON employees TO lead_developer;
GRANT SELECT, UPDATE ON project_tasks TO lead_developer;
GRANT SELECT ON projects TO lead_developer;

INSERT INTO departments (name, code, office_location) VALUES ('Engineering', 'ENG', 'Building A');
INSERT INTO departments (name, code, office_location) VALUES ('Human Resources', 'HR', 'Building B');
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Alice', 'Smith', 'alice@company.com', 1, 95000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Bob', 'Jones', 'bob@company.com', 1, 85000);
INSERT INTO projects (title, budget, start_date) VALUES ('Database Migration', 50000, '2023-01-01');

UPDATE employees SET salary = salary + 5000 WHERE department_id = 1;
UPDATE projects SET budget = budget * 1.1 WHERE id = 1;
UPDATE project_tasks SET priority = 1 WHERE estimated_hours > 40;

INSERT INTO project_phases (project_id, phase_name, order_index, status) VALUES (1, 'Planning', 1, 'Completed');
INSERT INTO project_phases (project_id, phase_name, order_index, status) VALUES (1, 'Execution', 2, 'In Progress');
INSERT INTO project_tasks (phase_id, title, estimated_hours, priority) VALUES (2, 'Schema Design', 20, 1);
INSERT INTO project_tasks (phase_id, title, estimated_hours, priority) VALUES (2, 'Data Cleaning', 50, 2);

INSERT INTO employee_projects (employee_id, project_id, role_description, allocation_percentage) VALUES (1, 1, 'Lead', 100);
INSERT INTO employee_projects (employee_id, project_id, role_description, allocation_percentage) VALUES (2, 1, 'Developer', 50);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN security_clearance_required INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_blocked BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN blocker_reason TEXT;
ALTER TABLE departments ADD COLUMN department_head_id INTEGER REFERENCES employees(id);
ALTER TABLE project_phases ADD COLUMN description TEXT;
ALTER TABLE employee_projects ADD COLUMN start_date DATE;
ALTER TABLE employees ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN sponsor_department VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN qa_passed BOOLEAN DEFAULT FALSE;
ALTER TABLE project_phases ADD COLUMN manager_approval BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN operating_budget NUMERIC(20,2);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE projects ADD COLUMN completion_percentage INTEGER;
ALTER TABLE project_tasks ADD COLUMN tags VARCHAR(255);
ALTER TABLE employee_projects ADD COLUMN end_date DATE;
ALTER TABLE project_phases ADD COLUMN internal_deadline DATE;
ALTER TABLE projects ADD COLUMN external_client_name VARCHAR(255);
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER REFERENCES departments(id);
ALTER TABLE employees ADD COLUMN profile_summary TEXT;