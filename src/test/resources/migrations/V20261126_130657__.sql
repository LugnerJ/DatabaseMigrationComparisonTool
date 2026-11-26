DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS company_roles;
DROP TABLE IF EXISTS audit_logs;
DROP ROLE IF EXISTS app_user_role;
DROP ROLE IF EXISTS analyst_user_role;
DROP ROLE IF EXISTS junior_dev;

CREATE TABLE company_roles (
    role_id INTEGER PRIMARY KEY,
    role_name VARCHAR(100) NOT NULL,
    base_salary INTEGER,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    manager_id INTEGER
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    role_id INTEGER REFERENCES company_roles(role_id),
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    performance_rating NUMERIC(3, 2),
    vacation_days INTEGER DEFAULT 20
);

CREATE TABLE projects (
    proj_id INTEGER PRIMARY KEY,
    proj_name VARCHAR(150) NOT NULL,
    budget INTEGER,
    start_date DATE,
    deadline DATE,
    dept_id INTEGER REFERENCES departments(dept_id)
);

CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    proj_id INTEGER REFERENCES projects(proj_id),
    assigned_role VARCHAR(50),
    participation_pct INTEGER
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    proj_id INTEGER REFERENCES projects(proj_id),
    task_description TEXT,
    priority INTEGER,
    status VARCHAR(20),
    assigned_to INTEGER REFERENCES employees(emp_id)
);

CREATE TABLE audit_logs (
    log_id INTEGER PRIMARY KEY,
    action_type VARCHAR(50),
    table_affected VARCHAR(50),
    user_performed VARCHAR(50),
    log_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);

CREATE ROLE app_user_role;
CREATE ROLE analyst_user_role;
CREATE USER junior_dev WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON employees TO app_user_role;
GRANT SELECT ON projects TO app_user_role;
GRANT SELECT ON departments TO app_user_role;
GRANT SELECT ON company_roles TO app_user_role;
GRANT SELECT ON project_tasks TO app_user_role;
GRANT SELECT ON project_members TO app_user_role;
GRANT SELECT ON audit_logs TO analyst_user_role;
GRANT SELECT ON employees TO analyst_user_role;
GRANT SELECT ON projects TO analyst_user_role;

GRANT app_user_role TO junior_dev;

INSERT INTO company_roles (role_id, role_name, base_salary) VALUES (1, 'Junior Developer', 60000);
INSERT INTO company_roles (role_id, role_name, base_salary) VALUES (2, 'Senior Developer', 100000);
INSERT INTO company_roles (role_id, role_name, base_salary) VALUES (3, 'Manager', 120000);
INSERT INTO company_roles (role_id, role_name, base_salary) VALUES (4, 'Intern', 30000);
INSERT INTO company_roles (role_id, role_name, base_salary) VALUES (5, 'HR Specialist', 70000);
INSERT INTO company_roles (role_id, role_name, base_salary) VALUES (6, 'Sales Rep', 55000);
INSERT INTO company_roles (role_id, role_name, base_salary) VALUES (7, 'CTO', 200000);
INSERT INTO company_roles (role_id, role_name, base_salary) VALUES (8, 'Accountant', 65000);
INSERT INTO company_roles (role_id, role_name, base_salary) VALUES (9, 'QA Engineer', 75000);
INSERT INTO company_roles (role_id, role_name, base_salary) VALUES (10, 'Designer', 72000);

INSERT INTO departments (dept_id, dept_name, location) VALUES (1, 'Engineering', 'Building A');
INSERT INTO departments (dept_id, dept_name, location) VALUES (2, 'Sales', 'Building B');
INSERT INTO departments (dept_id, dept_name, location) VALUES (3, 'HR', 'Building C');
INSERT INTO departments (dept_id, dept_name, location) VALUES (4, 'Finance', 'Building D');
INSERT INTO departments (dept_id, dept_name, location) VALUES (5, 'Management', 'Executive Suite');

INSERT INTO employees (emp_id, first_name, last_name, email, role_id, dept_id, salary) VALUES (1, 'John', 'Doe', 'j.doe@company.com', 2, 1, 105000);
INSERT INTO employees (emp_id, first_name, last_name, email, role_id, dept_id, salary) VALUES (2, 'Jane', 'Smith', 'j.smith@company.com', 3, 5, 130000);
INSERT INTO employees (emp_id, first_name, last_name, email, role_id, dept_id, salary) VALUES (3, 'Bob', 'Brown', 'b.brown@company.com', 1, 1, 62000);
INSERT INTO employees (emp_id, first_name, last_name, email, role_id, dept_id, salary) VALUES (4, 'Alice', 'White', 'a.white@company.com', 5, 3, 72000);
INSERT INTO employees (emp_id, first_name, last_name, email, role_id, dept_id, salary) VALUES (5, 'Charlie', 'Davis', 'c.davis@company.com', 6, 2, 58000);
INSERT INTO employees (emp_id, first_name, last_name, email, role_id, dept_id, salary) VALUES (6, 'Eve', 'Wilson', 'e.wilson@company.com', 8, 4, 68000);
INSERT INTO employees (emp_id, first_name, last_name, email, role_id, dept_id, salary) VALUES (7, 'Frank', 'Miller', 'f.miller@company.com', 9, 1, 78000);
INSERT INTO employees (emp_id, first_name, last_name, email, role_id, dept_id, salary) VALUES (8, 'Grace', 'Taylor', 'g.taylor@company.com', 10, 1, 75000);
INSERT INTO employees (emp_id, first_name, last_name, email, role_id, dept_id, salary) VALUES (9, 'Hank', 'Moore', 'h.moore@company.com', 4, 1, 35000);
INSERT INTO employees (emp_id, first_name, last_name, email, role_id, dept_id, salary) VALUES (10, 'Ivy', 'Anderson', 'i.anderson@company.com', 7, 5, 210000);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN status VARCHAR(20);
ALTER TABLE company_roles ADD COLUMN description TEXT;
ALTER TABLE departments ADD COLUMN budget_limit INTEGER;
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE audit_logs ADD COLUMN severity_level INTEGER;
ALTER TABLE project_members ADD COLUMN joined_date DATE;
ALTER TABLE employees ALTER COLUMN performance_rating SET DEFAULT 3.00;
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;