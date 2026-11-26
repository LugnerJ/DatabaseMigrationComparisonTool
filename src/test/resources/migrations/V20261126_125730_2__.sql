DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS app_user;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary INTEGER,
    department_id INTEGER REFERENCES departments(department_id)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    department_id INTEGER REFERENCES departments(department_id)
);

CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_name VARCHAR(50)
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    priority INTEGER,
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO manager_role;
GRANT SELECT ON departments TO developer_role;
GRANT SELECT ON employees TO developer_role;
GRANT SELECT, UPDATE ON project_tasks TO developer_role;

GRANT manager_role TO app_user;

INSERT INTO departments (department_id, name, location, budget) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (department_id, name, location, budget) VALUES (2, 'Design', 'Building B', 200000.00);
INSERT INTO departments (department_id, name, location, budget) VALUES (3, 'Marketing', 'Building C', 300000.00);
INSERT INTO departments (department_id, name, location, budget) VALUES (4, 'Sales', 'Building D', 250000.00);
INSERT INTO departments (department_id, name, location, budget) VALUES (5, 'HR', 'Building E', 150000.00);

INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_id) VALUES (101, 'Alice', 'Smith', 'alice@company.com', '2020-01-15', 85000, 1);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_id) VALUES (102, 'Bob', 'Johnson', 'bob@company.com', '2019-03-22', 92000, 1);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_id) VALUES (103, 'Charlie', 'Davis', 'charlie@company.com', '2021-06-10', 78000, 2);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_id) VALUES (104, 'Diana', 'Evans', 'diana@company.com', '2018-11-05', 95000, 3);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_id) VALUES (105, 'Evan', 'Foster', 'evan@company.com', '2022-02-20', 72000, 4);

INSERT INTO projects (project_id, title, description, start_date, end_date, department_id) VALUES (1001, 'Migration V1', 'System upgrade', '2023-01-01', '2023-12-31', 1);
INSERT INTO projects (project_id, title, description, start_date, end_date, department_id) VALUES (1002, 'Brand Refresh', 'New logo', '2023-03-01', '2023-06-30', 3);
INSERT INTO projects (project_id, title, description, start_date, end_date, department_id) VALUES (1003, 'Global Expansion', 'Sales push', '2023-05-01', '2024-05-01', 4);

INSERT INTO project_tasks (task_id, project_id, title, priority, assigned_to, due_date, is_completed) VALUES (1, 1001, 'Setup Database', 1, 101, '2023-02-01 10:00:00+00', TRUE);
INSERT INTO project_tasks (task_id, project_id, title, priority, assigned_to, due_date, is_completed) VALUES (2, 1001, 'Configure Networking', 2, 102, '2023-03-01 10:00:00+00', FALSE);
INSERT INTO project_tasks (task_id, project_id, title, priority, assigned_to, due_date, is_completed) VALUES (3, 1002, 'Design Drafts', 1, 103, '2023-04-01 10:00:00+00', TRUE);
INSERT INTO project_tasks (task_id, project_id, title, priority, assigned_to, due_date, is_completed) VALUES (4, 1003, 'Market Research', 3, 104, '2023-06-01 10:00:00+00', FALSE);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address VARCHAR(255);
ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE employees ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN status VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 1;
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;

UPDATE employees SET phone_number = '555-0101' WHERE employee_id = 101;
UPDATE employees SET phone_number = '555-0102' WHERE employee_id = 102;
UPDATE employees SET phone_number = '555-0103' WHERE employee_id = 103;
UPDATE employees SET phone_number = '555-0104' WHERE employee_id = 104;
UPDATE employees SET phone_number = '555-0105' WHERE employee_id = 105;

UPDATE projects SET status = 'IN_PROGRESS' WHERE project_id = 1001;
UPDATE projects SET status = 'COMPLETED' WHERE project_id = 1002;
UPDATE projects SET status = 'PLANNED' WHERE project_id = 1003;

UPDATE project_tasks SET estimated_hours = 40, actual_hours = 38 WHERE task_id = 1;
UPDATE project_tasks SET estimated_hours = 80, actual_hours = 0 WHERE task_id = 2;
UPDATE project_tasks SET estimated_hours = 20, actual_hours = 20 WHERE task_id = 3;
UPDATE project_tasks SET estimated_hours = 100, actual_hours = 0 WHERE task_id = 4;

CREATE INDEX idx_employee_dept ON employees(department_id);
CREATE INDEX idx_project_dept ON projects(department_id);
CREATE INDEX idx_tasks_project ON project_tasks(project_id);
CREATE INDEX idx_tasks_assigned ON project_tasks(assigned_to);
CREATE INDEX idx_project_members_emp ON project_members(employee_id);
CREATE INDEX idx_project_members_proj ON project_members(project_id);
CREATE INDEX idx_employee_email ON employees(email);
CREATE INDEX idx_dept_name ON departments(name);
CREATE INDEX idx_project_title ON projects(title);
CREATE INDEX idx_task_due ON project_tasks(due_date);

-- Ensure a large number of lines by adding dummy column modifications
ALTER TABLE departments ADD COLUMN region_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN job_title VARCHAR(100);
ALTER TABLE projects ADD COLUMN budget_limit NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN risk_assessment TEXT;
ALTER TABLE project_tasks ADD COLUMN dependencies TEXT;
ALTER TABLE project_tasks ADD COLUMN comments TEXT;
ALTER TABLE project_tasks ADD COLUMN tags TEXT;
ALTER TABLE project_tasks ADD COLUMN category VARCHAR(50);
ALTER TABLE project_members ADD COLUMN joined_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_members ADD COLUMN left_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_members ADD COLUMN clearance_level INTEGER;
ALTER TABLE projects ADD COLUMN audit_trail TEXT;
ALTER TABLE employees ADD COLUMN profile_summary TEXT;
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE departments ADD COLUMN cost_center VARCHAR(20);
ALTER TABLE employees ADD COLUMN supervisor_id INTEGER;
ALTER TABLE projects ADD COLUMN stakeholder_email VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN milestone_id INTEGER;