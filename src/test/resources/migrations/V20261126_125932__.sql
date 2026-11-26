DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS developer_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    established_date DATE,
    internal_code CHAR(5)
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    dept_id INTEGER REFERENCES departments(dept_id),
    job_title VARCHAR(50),
    is_active BOOLEAN DEFAULT TRUE,
    performance_rating INTEGER
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(150) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level VARCHAR(20),
    manager_id INTEGER REFERENCES employees(emp_id),
    estimated_cost INTEGER,
    status VARCHAR(30),
    description TEXT
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(200) NOT NULL,
    due_date TIMESTAMP,
    assigned_to INTEGER REFERENCES employees(emp_id),
    priority INTEGER,
    completion_percentage INTEGER,
    notes TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_description VARCHAR(100),
    hours_allocated INTEGER,
    start_date DATE,
    is_lead BOOLEAN DEFAULT FALSE
);

CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE developer_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_user;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, UPDATE ON tasks TO developer_user;
GRANT SELECT ON project_assignments TO developer_user;

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000.00, '2020-01-01', 'ENG01');
INSERT INTO departments VALUES (2, 'Design', 'Building B', 200000.00, '2020-06-01', 'DSN02');

INSERT INTO employees (emp_id, first_name, last_name, email, salary, dept_id, job_title) VALUES (101, 'Alice', 'Smith', 'alice@company.com', 95000, 1, 'Lead Engineer');
INSERT INTO employees (emp_id, first_name, last_name, email, salary, dept_id, job_title) VALUES (102, 'Bob', 'Jones', 'bob@company.com', 85000, 1, 'Backend Dev');
INSERT INTO employees (emp_id, first_name, last_name, email, salary, dept_id, job_title) VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', 75000, 2, 'UI Designer');

INSERT INTO projects (project_id, project_name, start_date, priority_level, manager_id, status) VALUES (1, 'Cloud Migration', '2023-01-01', 'High', 101, 'In Progress');
INSERT INTO projects (project_id, project_name, start_date, priority_level, manager_id, status) VALUES (2, 'New Web Portal', '2023-02-15', 'Medium', 101, 'Planning');

INSERT INTO tasks (task_id, project_id, title, due_date, assigned_to, priority, completion_percentage) VALUES (1001, 1, 'Setup VPC', '2023-01-10', 102, 1, 100);
INSERT INTO tasks (task_id, project_id, title, due_date, assigned_to, priority, completion_percentage) VALUES (1002, 1, 'Database Sharding', '2023-02-01', 102, 1, 50);
INSERT INTO tasks (task_id, project_id, title, due_date, assigned_to, priority, completion_percentage) VALUES (1003, 2, 'Draft Mockups', '2023-03-01', 103, 2, 80);

INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description, hours_allocated) VALUES (1, 1, 101, 'Manager', 40);
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description, hours_allocated) VALUES (2, 1, 102, 'Developer', 160);
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description, hours_allocated) VALUES (3, 2, 103, 'Designer', 120);

ALTER TABLE employees ADD COLUMN seniority_level VARCHAR(20) DEFAULT 'Junior';
ALTER TABLE tasks ADD COLUMN blocker_id INTEGER;
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE departments ADD COLUMN internal_phone_extension INTEGER;
ALTER TABLE project_assignments ADD COLUMN phase VARCHAR(20) DEFAULT 'Execution';
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE tasks ADD COLUMN severity_score INTEGER;
ALTER TABLE projects ADD COLUMN documentation_url TEXT;
ALTER TABLE departments ADD COLUMN head_of_department INTEGER;
ALTER TABLE project_assignments ADD COLUMN weekly_hours INTEGER;
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE tasks ADD COLUMN labels VARCHAR(255);
ALTER TABLE projects ADD COLUMN budget_tracking_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN building_floor INTEGER;
ALTER TABLE project_assignments ADD COLUMN approved_by INTEGER;

-- Final cleanup of column names for consistency
ALTER TABLE employees RENAME COLUMN performance_rating TO yearly_rating;
ALTER TABLE tasks RENAME COLUMN notes TO task_description;
ALTER TABLE projects RENAME COLUMN description TO project_scope;
ALTER TABLE departments RENAME COLUMN name TO department_name;
ALTER TABLE project_assignments RENAME COLUMN is_lead TO lead_developer;