DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP USER IF EXISTS alice_user;
DROP USER IF EXISTS bob_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location_code INT
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    department_id INT REFERENCES departments(id),
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INT,
    performance_rating INT,
    is_active BOOLEAN DEFAULT TRUE,
    work_email VARCHAR(255) UNIQUE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    project_name VARCHAR(255),
    deadline DATE,
    department_id INT REFERENCES departments(id),
    priority INT,
    project_code VARCHAR(50) UNIQUE
);

CREATE TABLE project_members (
    project_id INT REFERENCES projects(id),
    employee_id INT REFERENCES employees(id),
    assignment_date DATE,
    role_description TEXT,
    PRIMARY KEY (project_id, employee_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    task_name VARCHAR(255),
    due_date DATE,
    estimated_hours INT,
    status_flag INT,
    completed_by INT REFERENCES employees(id)
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;

CREATE USER alice_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER bob_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_members TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;

GRANT SELECT ON departments TO developer_role;
GRANT SELECT ON employees TO developer_role;
GRANT SELECT, UPDATE ON projects TO developer_role;
GRANT SELECT, INSERT ON project_tasks TO developer_role;

GRANT manager_role TO alice_user;
GRANT developer_role TO bob_user;

INSERT INTO departments (name, budget, location_code) VALUES ('Engineering', 500000.00, 101);
INSERT INTO departments (name, budget, location_code) VALUES ('Marketing', 250000.00, 102);

INSERT INTO employees (first_name, last_name, department_id, salary, performance_rating, work_email) VALUES ('John', 'Doe', 1, 95000, 5, 'jdoe@corp.com');
INSERT INTO employees (first_name, last_name, department_id, salary, performance_rating, work_email) VALUES ('Jane', 'Smith', 1, 88000, 4, 'jsmith@corp.com');

INSERT INTO projects (project_name, deadline, department_id, priority, project_code) VALUES ('Cloud Migration', '2025-12-31', 1, 1, 'PROJ-001');
INSERT INTO projects (project_name, deadline, department_id, priority, project_code) VALUES ('SEO Audit', '2025-06-30', 2, 2, 'PROJ-002');

INSERT INTO project_members (project_id, employee_id, assignment_date, role_description) VALUES (1, 1, '2024-01-01', 'Lead Architect');
INSERT INTO project_members (project_id, employee_id, assignment_date, role_description) VALUES (1, 2, '2024-01-15', 'Backend Developer');

INSERT INTO project_tasks (project_id, task_name, due_date, estimated_hours, status_flag, completed_by) VALUES (1, 'Database Schema Setup', '2024-02-01', 40, 1, 1);
INSERT INTO project_tasks (project_id, task_name, due_date, estimated_hours, status_flag, completed_by) VALUES (1, 'API Documentation', '2024-02-15', 20, 0, NULL);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN internal_id_number INT;
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE employees ADD COLUMN remote_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN sponsor_id INT;
ALTER TABLE projects ADD COLUMN documentation_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN git_repository VARCHAR(500);
ALTER TABLE projects ADD COLUMN compliance_level INT;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN parent_department_id INT;
ALTER TABLE departments ADD COLUMN cost_center VARCHAR(20);
ALTER TABLE departments ADD COLUMN division_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN audit_cycle_months INT;
ALTER TABLE departments ADD COLUMN is_operational BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN priority_weight FLOAT8;
ALTER TABLE project_tasks ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN risk_level INT;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INT;
ALTER TABLE project_tasks ADD COLUMN resource_group VARCHAR(100);

-- Extended configuration for indexes
CREATE INDEX idx_employees_department ON employees(department_id);
CREATE INDEX idx_projects_department ON projects(department_id);
CREATE INDEX idx_tasks_project ON project_tasks(project_id);
CREATE INDEX idx_tasks_status ON project_tasks(status_flag);
CREATE INDEX idx_employees_name ON employees(last_name, first_name);
CREATE INDEX idx_departments_cost ON departments(cost_center);
CREATE INDEX idx_projects_code ON projects(project_code);
CREATE INDEX idx_project_members_emp ON project_members(employee_id);
CREATE INDEX idx_tasks_due ON project_tasks(due_date);
CREATE INDEX idx_employees_email ON employees(work_email);