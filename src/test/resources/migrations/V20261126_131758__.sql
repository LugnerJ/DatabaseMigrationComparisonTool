DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS analyst_user;

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    department_id INTEGER REFERENCES departments(department_id),
    is_active BOOLEAN DEFAULT TRUE,
    access_level INTEGER
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    deadline DATE,
    priority INTEGER DEFAULT 1,
    status VARCHAR(50) DEFAULT 'planned',
    manager_id INTEGER REFERENCES employees(employee_id),
    budget_allocated INTEGER,
    milestone_count INTEGER DEFAULT 0
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    complexity_score INTEGER,
    notes TEXT
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_name VARCHAR(100),
    joined_date DATE DEFAULT CURRENT_DATE,
    is_lead BOOLEAN DEFAULT FALSE,
    weekly_hours INTEGER,
    performance_rating INTEGER,
    last_review_date DATE,
    comments TEXT
);

GRANT SELECT ON departments, employees, projects, project_tasks, project_assignments TO analyst_user;
GRANT SELECT, INSERT, UPDATE ON projects, project_tasks TO manager_role;
GRANT SELECT ON employees TO developer_role;
GRANT developer_role TO analyst_user;

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'New York', 500000.00);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'Chicago', 250000.00);
INSERT INTO employees (first_name, last_name, email, salary, department_id) VALUES ('Alice', 'Smith', 'alice@company.com', 85000, 1);
INSERT INTO employees (first_name, last_name, email, salary, department_id) VALUES ('Bob', 'Jones', 'bob@company.com', 75000, 1);
INSERT INTO projects (title, description, status, manager_id) VALUES ('Alpha', 'Core infrastructure migration', 'active', 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to, estimated_hours) VALUES (1, 'Setup Database', 2, 20);

CREATE INDEX idx_emp_dept ON employees(department_id);
CREATE INDEX idx_proj_status ON projects(status);
CREATE INDEX idx_task_proj ON project_tasks(project_id);
CREATE INDEX idx_task_assign ON project_tasks(assigned_to);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN street_address VARCHAR(255);
ALTER TABLE employees ADD COLUMN city VARCHAR(100);
ALTER TABLE employees ADD COLUMN postal_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN cost_center VARCHAR(50);
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE projects ADD COLUMN owner_team VARCHAR(100);
ALTER TABLE projects ADD COLUMN visibility VARCHAR(20);
ALTER TABLE projects ADD COLUMN last_audit_date TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN retry_count INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN dependency_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN error_log TEXT;
ALTER TABLE project_tasks ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;

COMMENT ON TABLE departments IS 'Stores organizational departments information';
COMMENT ON TABLE employees IS 'Registry of all company employees';
COMMENT ON TABLE projects IS 'Tracking of active and planned company projects';
COMMENT ON COLUMN employees.salary IS 'Annual gross salary in USD';
COMMENT ON COLUMN projects.status IS 'Current lifecycle state of the project';

INSERT INTO projects (title, description, status, budget_allocated) VALUES ('Beta', 'Market Research', 'planned', 50000);
INSERT INTO projects (title, description, status, budget_allocated) VALUES ('Gamma', 'Legacy Refactor', 'on-hold', 120000);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (2, 'Draft Report', 40);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (3, 'Analyze Code', 100);

SELECT count(*) FROM employees WHERE salary > 50000;
SELECT name, budget FROM departments ORDER BY budget DESC;
SELECT * FROM projects WHERE status = 'active';
SELECT * FROM project_tasks WHERE estimated_hours > 30;

UPDATE projects SET status = 'completed' WHERE project_id = 1;
UPDATE employees SET salary = salary + 5000 WHERE department_id = 1;

INSERT INTO project_assignments (project_id, employee_id, role_name, weekly_hours) VALUES (1, 1, 'Lead', 40);
INSERT INTO project_assignments (project_id, employee_id, role_name, weekly_hours) VALUES (1, 2, 'Developer', 40);

CREATE VIEW vw_project_overview AS SELECT p.title, e.first_name, e.last_name FROM projects p LEFT JOIN employees e ON p.manager_id = e.employee_id;
DROP VIEW vw_project_overview;

ALTER TABLE employees RENAME COLUMN phone_number TO contact_phone;
ALTER TABLE projects RENAME TO corporate_projects;
ALTER TABLE corporate_projects RENAME TO projects;

INSERT INTO projects (title, status) VALUES ('Delta', 'draft');
DELETE FROM project_tasks WHERE estimated_hours < 5;
UPDATE employees SET is_active = false WHERE employee_id = 2;
INSERT INTO departments (name, budget) VALUES ('Human Resources', 150000);
UPDATE departments SET budget = budget * 1.05 WHERE department_id = 2;