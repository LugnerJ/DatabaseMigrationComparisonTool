DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS alice_user;
DROP ROLE IF EXISTS bob_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE,
    role_type VARCHAR(20)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority INTEGER,
    status VARCHAR(50),
    manager_id INTEGER REFERENCES employees(emp_id),
    description TEXT
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    assignee_id INTEGER REFERENCES employees(emp_id),
    due_date DATE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    difficulty_level INTEGER
);

CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    comment_text TEXT,
    author_id INTEGER REFERENCES employees(emp_id),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(emp_id),
    role VARCHAR(50),
    allocated_percentage INTEGER
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;

CREATE USER alice_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER bob_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON task_comments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;

GRANT SELECT ON departments TO developer_role;
GRANT SELECT ON employees TO developer_role;
GRANT SELECT, UPDATE ON tasks TO developer_role;
GRANT SELECT, INSERT ON task_comments TO developer_role;
GRANT SELECT ON projects TO developer_role;

GRANT manager_role TO alice_user;
GRANT developer_role TO bob_user;

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000.00, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (2, 'HR', 'Building B', 100000.00, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (3, 'Marketing', 'Building C', 250000.00, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO employees VALUES (101, 'Alice', 'Smith', 'alice@company.com', 1, '2020-01-15', 95000, TRUE, 'Manager');
INSERT INTO employees VALUES (102, 'Bob', 'Jones', 'bob@company.com', 1, '2021-03-22', 80000, TRUE, 'Developer');
INSERT INTO employees VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', 3, '2019-06-10', 75000, TRUE, 'Analyst');

INSERT INTO projects VALUES (501, 'Database Migration', '2023-01-01', '2023-12-31', 1, 'Active', 101, 'Full scale system migration');
INSERT INTO projects VALUES (502, 'Cloud Transition', '2023-05-01', '2024-05-01', 2, 'Planning', 101, 'Migrating on-prem to cloud');

INSERT INTO tasks VALUES (1001, 501, 'Schema Design', 102, '2023-02-01', 40, 35, 3);
INSERT INTO tasks VALUES (1002, 501, 'Data Import', 102, '2023-03-01', 80, 70, 4);

INSERT INTO task_comments VALUES (5001, 1001, 'Initial schema looks good.', 101, CURRENT_TIMESTAMP);
INSERT INTO task_comments VALUES (5002, 1001, 'Added missing indexes.', 102, CURRENT_TIMESTAMP);

INSERT INTO project_assignments VALUES (1, 501, 101, 'Project Manager', 100);
INSERT INTO project_assignments VALUES (2, 501, 102, 'Lead Developer', 100);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_room VARCHAR(10);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN is_read BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN department_id INTEGER;
ALTER TABLE employees ADD COLUMN supervisor_id INTEGER;
ALTER TABLE projects ADD COLUMN is_public BOOLEAN DEFAULT TRUE;
ALTER TABLE tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP WITH TIME ZONE;
ALTER TABLE tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE projects ADD COLUMN owner_id INTEGER;
ALTER TABLE departments ADD COLUMN head_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN entry_date DATE;
ALTER TABLE employees ADD COLUMN contract_type VARCHAR(20);
ALTER TABLE tasks ADD COLUMN verification_code VARCHAR(50);
ALTER TABLE projects ADD COLUMN category_tag VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN visibility_level INTEGER;
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE