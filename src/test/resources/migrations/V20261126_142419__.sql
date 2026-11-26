DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS developer_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary NUMERIC(15, 2),
    role VARCHAR(50),
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    years_of_service INTEGER,
    emergency_contact VARCHAR(255)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    manager_id INTEGER REFERENCES employees(emp_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INTEGER,
    budget_allocated NUMERIC(15, 2),
    estimated_hours INTEGER,
    actual_hours INTEGER,
    risk_level VARCHAR(20)
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(emp_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    due_date DATE,
    completed BOOLEAN DEFAULT FALSE,
    complexity_score INTEGER,
    tags TEXT[],
    review_status VARCHAR(50)
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(emp_id),
    role_in_project VARCHAR(100),
    participation_percentage INTEGER,
    assigned_date DATE DEFAULT CURRENT_DATE,
    deactivated BOOLEAN DEFAULT FALSE
);

CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE developer_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_user;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, UPDATE(completed, review_status) ON project_tasks TO developer_user;

INSERT INTO departments (dept_id, name, location, budget) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_id, name, location, budget) VALUES (2, 'HR', 'Building B', 100000.00);
INSERT INTO departments (dept_id, name, location, budget) VALUES (3, 'Marketing', 'Building C', 250000.00);
INSERT INTO departments (dept_id, name, location, budget) VALUES (4, 'Finance', 'Building D', 150000.00);
INSERT INTO departments (dept_id, name, location, budget) VALUES (5, 'Operations', 'Building E', 300000.00);

INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, hire_date, salary, role) VALUES (1, 1, 'John', 'Doe', 'john.doe@corp.com', '2020-01-15', 85000.00, 'Senior Engineer');
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, hire_date, salary, role) VALUES (2, 1, 'Jane', 'Smith', 'jane.smith@corp.com', '2021-03-22', 90000.00, 'Team Lead');
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, hire_date, salary, role) VALUES (3, 2, 'Alice', 'Johnson', 'alice.j@corp.com', '2019-06-10', 60000.00, 'HR Manager');
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, hire_date, salary, role) VALUES (4, 3, 'Bob', 'Brown', 'bob.b@corp.com', '2022-01-05', 55000.00, 'Designer');
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, hire_date, salary, role) VALUES (5, 5, 'Charlie', 'Davis', 'charlie.d@corp.com', '2018-11-12', 75000.00, 'Ops Manager');

INSERT INTO projects (project_id, manager_id, title, status, budget_allocated) VALUES (101, 2, 'Cloud Migration', 'In Progress', 200000.00);
INSERT INTO projects (project_id, manager_id, title, status, budget_allocated) VALUES (102, 2, 'Mobile App Dev', 'Planned', 150000.00);
INSERT INTO projects (project_id, manager_id, title, status, budget_allocated) VALUES (103, 5, 'Security Audit', 'Completed', 50000.00);
INSERT INTO projects (project_id, manager_id, title, status, budget_allocated) VALUES (104, 2, 'Legacy Refactor', 'In Progress', 100000.00);
INSERT INTO projects (project_id, manager_id, title, status, budget_allocated) VALUES (105, 3, 'Internal Training', 'Planned', 20000.00);

INSERT INTO project_tasks (task_id, project_id, assigned_to, title, complexity_score) VALUES (1, 101, 1, 'Setup AWS environment', 5);
INSERT INTO project_tasks (task_id, project_id, assigned_to, title, complexity_score) VALUES (2, 101, 2, 'Database migration', 8);
INSERT INTO project_tasks (task_id, project_id, assigned_to, title, complexity_score) VALUES (3, 102, 1, 'API Design', 7);
INSERT INTO project_tasks (task_id, project_id, assigned_to, title, complexity_score) VALUES (4, 104, 2, 'Code Cleanup', 4);
INSERT INTO project_tasks (task_id, project_id, assigned_to, title, complexity_score) VALUES (5, 103, 5, 'Patch firewall', 9);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN tags TEXT[];
ALTER TABLE project_tasks ADD COLUMN priority_level INTEGER;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN notes TEXT;