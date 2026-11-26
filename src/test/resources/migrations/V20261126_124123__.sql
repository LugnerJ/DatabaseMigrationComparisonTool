DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS task_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary INTEGER,
    status VARCHAR(50)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    department_id INTEGER REFERENCES departments(department_id),
    priority INTEGER,
    description TEXT
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    due_date TIMESTAMP,
    status VARCHAR(50),
    estimated_hours INTEGER,
    actual_hours INTEGER
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE task_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    assigned_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE ROLE manager_role;
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_role;
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON tasks TO analyst_user;

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE departments ADD COLUMN region_id INTEGER;
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE projects ADD COLUMN budget_limit INTEGER;
ALTER TABLE projects ADD COLUMN owner_id INTEGER;
ALTER TABLE projects ADD COLUMN phase VARCHAR(50);
ALTER TABLE tasks ADD COLUMN priority_level INTEGER;
ALTER TABLE tasks ADD COLUMN blocker_id INTEGER;
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;

INSERT INTO departments (name, budget, location, internal_code) VALUES ('Engineering', 500000.00, 'New York', 'ENG-001');
INSERT INTO departments (name, budget, location, internal_code) VALUES ('Marketing', 250000.00, 'San Francisco', 'MKT-001');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, status) VALUES (1, 'John', 'Doe', 'john.doe@corp.com', '2020-01-15', 85000, 'Active');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, status) VALUES (1, 'Jane', 'Smith', 'jane.smith@corp.com', '2021-03-22', 92000, 'Active');
INSERT INTO projects (project_name, start_date, end_date, department_id, priority, description) VALUES ('Cloud Migration', '2023-01-01', '2023-12-31', 1, 1, 'Migrating on-prem servers to AWS');
INSERT INTO tasks (project_id, title, description, due_date, status, estimated_hours) VALUES (1, 'Inventory Audit', 'Audit all current hardware', '2023-02-01', 'In Progress', 40);
INSERT INTO tasks (project_id, title, description, due_date, status, estimated_hours) VALUES (1, 'Network Setup', 'Configure VPC and subnets', '2023-03-01', 'Pending', 80);
INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 1, 'Lead');
INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 2, 'Developer');
INSERT INTO task_assignments (task_id, employee_id) VALUES (1, 1);
INSERT INTO task_assignments (task_id, employee_id) VALUES (2, 2);

INSERT INTO departments (name, budget, location, internal_code) VALUES ('HR', 100000.00, 'Austin', 'HR-001');
INSERT INTO departments (name, budget, location, internal_code) VALUES ('Sales', 300000.00, 'Chicago', 'SALES-001');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, status) VALUES (3, 'Alice', 'Johnson', 'alice.j@corp.com', '2019-05-10', 65000, 'Active');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, status) VALUES (4, 'Bob', 'Brown', 'bob.b@corp.com', '2022-08-15', 75000, 'Active');
INSERT INTO projects (project_name, start_date, end_date, department_id, priority, description) VALUES ('Internal Portal', '2023-06-01', '2024-01-01', 3, 2, 'Staff portal development');
INSERT INTO tasks (project_id, title, description, due_date, status, estimated_hours) VALUES (2, 'Design UI', 'Create Figma mockups', '2023-07-01', 'Completed', 20);
INSERT INTO tasks (project_id, title, description, due_date, status, estimated_hours) VALUES (2, 'Database Schema', 'Normalize tables', '2023-08-01', 'In Progress', 30);
INSERT INTO project_members (project_id, employee_id, role) VALUES (2, 3, 'Manager');
INSERT INTO project_members (project_id, employee_id, role) VALUES (2, 4, 'Designer');
INSERT INTO task_assignments (task_id, employee_id) VALUES (3, 3);
INSERT INTO task_assignments (task_id, employee_id) VALUES (4, 4);

ALTER TABLE employees ALTER COLUMN status SET DEFAULT 'Active';
ALTER TABLE tasks ALTER COLUMN status SET DEFAULT 'Pending';
ALTER TABLE projects ALTER COLUMN priority SET DEFAULT 3;
ALTER TABLE departments ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE departments ALTER COLUMN created_at SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_members ALTER COLUMN assigned_at SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE task_assignments ALTER COLUMN assigned_date SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE employees ALTER COLUMN hire_date SET DEFAULT CURRENT_DATE;
ALTER TABLE projects ALTER COLUMN start_date SET DEFAULT CURRENT_DATE;
ALTER TABLE employees RENAME TO staff_members;
ALTER TABLE staff_members RENAME TO employees;
ALTER TABLE departments RENAME COLUMN name TO dept_name;
ALTER TABLE departments RENAME COLUMN dept_name TO name;
ALTER TABLE projects RENAME COLUMN project_name TO title;
ALTER TABLE projects RENAME COLUMN title TO project_name;
ALTER TABLE tasks RENAME COLUMN title TO task_title;
ALTER TABLE tasks RENAME COLUMN task_title TO title;
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE employees ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN seniority_level INTEGER DEFAULT 1;
ALTER TABLE departments ADD COLUMN department_head_id INTEGER;
ALTER TABLE departments ADD COLUMN is_branch BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN is_public BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN classification VARCHAR(50);
ALTER TABLE tasks ADD COLUMN dependency_id INTEGER;
ALTER TABLE tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE tasks ADD COLUMN reporter_id INTEGER;
ALTER TABLE project_members ADD COLUMN hours_allocated INTEGER DEFAULT 0;
ALTER TABLE task_assignments ADD COLUMN comment TEXT;
ALTER TABLE task_assignments ADD COLUMN priority_override INTEGER;
ALTER TABLE departments ADD COLUMN revenue_goal INTEGER;
ALTER TABLE departments ADD COLUMN compliance_level VARCHAR(20);
ALTER TABLE employees ADD COLUMN contract_type VARCHAR(20);
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE projects ADD COLUMN stakeholder_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN audit_trail_id INTEGER;
ALTER TABLE tasks ADD COLUMN validation_code VARCHAR(100);
ALTER TABLE tasks ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN approval_status VARCHAR(20);
ALTER TABLE task_assignments ADD COLUMN verification_status VARCHAR(20);
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE departments ADD COLUMN timezone VARCHAR(50);
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE employees ADD COLUMN access_level INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN risk_rating INTEGER;
ALTER TABLE projects ADD COLUMN sustainability_score INTEGER;
ALTER TABLE tasks ADD COLUMN milestone_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN feedback_score INTEGER;
ALTER TABLE project_members ADD COLUMN exit_date TIMESTAMP;
ALTER TABLE task_assignments ADD COLUMN completion_date TIMESTAMP;