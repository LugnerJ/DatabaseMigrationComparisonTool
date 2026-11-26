DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS company_meta;
DROP USER IF EXISTS manager_user;
DROP USER IF EXISTS developer_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    salary INTEGER,
    hire_date DATE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(200),
    department_id INTEGER REFERENCES departments(id),
    deadline DATE,
    status VARCHAR(20)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name VARCHAR(255),
    priority INTEGER,
    assigned_to INTEGER REFERENCES employees(id)
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role VARCHAR(50),
    PRIMARY KEY (project_id, employee_id)
);

CREATE TABLE company_meta (
    id SERIAL PRIMARY KEY,
    key_name VARCHAR(50) UNIQUE,
    value_text TEXT
);

CREATE USER manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO manager_user;
GRANT SELECT ON departments TO developer_user;
GRANT SELECT, INSERT ON project_tasks TO developer_user;
GRANT SELECT ON projects TO developer_user;

INSERT INTO departments (name, budget) VALUES ('Engineering', 500000.00);
INSERT INTO departments (name, budget) VALUES ('Marketing', 200000.00);
INSERT INTO departments (name, budget) VALUES ('Sales', 300000.00);
INSERT INTO departments (name, budget) VALUES ('HR', 100000.00);
INSERT INTO departments (name, budget) VALUES ('Operations', 400000.00);

INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (1, 'John', 'Doe', 'john.doe@company.com', 85000);
INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (1, 'Jane', 'Smith', 'jane.smith@company.com', 92000);
INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (2, 'Bob', 'Brown', 'bob.brown@company.com', 65000);
INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (3, 'Alice', 'White', 'alice.white@company.com', 70000);
INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (4, 'Charlie', 'Black', 'charlie.black@company.com', 60000);

INSERT INTO projects (title, department_id, deadline, status) VALUES ('Database Migration', 1, '2025-12-31', 'Active');
INSERT INTO projects (title, department_id, deadline, status) VALUES ('Frontend Redesign', 1, '2025-06-30', 'Active');
INSERT INTO projects (title, department_id, deadline, status) VALUES ('Q3 Marketing Campaign', 2, '2025-09-30', 'Planned');
INSERT INTO projects (title, department_id, deadline, status) VALUES ('Sales Automation', 3, '2025-08-15', 'Active');
INSERT INTO projects (title, department_id, deadline, status) VALUES ('Internal Portal', 5, '2026-01-15', 'Started');

INSERT INTO project_tasks (project_id, task_name, priority, assigned_to) VALUES (1, 'Analyze Schema', 1, 1);
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to) VALUES (1, 'Write Migrations', 1, 2);
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to) VALUES (2, 'Setup Tailwind', 2, 1);
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to) VALUES (4, 'Integrate CRM', 1, 4);
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to) VALUES (5, 'User Login', 3, 5);

INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 1, 'Lead');
INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 2, 'Contributor');
INSERT INTO project_members (project_id, employee_id, role) VALUES (2, 1, 'Manager');
INSERT INTO project_members (project_id, employee_id, role) VALUES (3, 3, 'Lead');
INSERT INTO project_members (project_id, employee_id, role) VALUES (4, 4, 'Lead');

INSERT INTO company_meta (key_name, value_text) VALUES ('company_name', 'Global Tech Solutions');
INSERT INTO company_meta (key_name, value_text) VALUES ('location', 'New York');
INSERT INTO company_meta (key_name, value_text) VALUES ('fiscal_year', '2025');
INSERT INTO company_meta (key_name, value_text) VALUES ('tax_id', 'US-99-887766');
INSERT INTO company_meta (key_name, value_text) VALUES ('ceo', 'Jane Doe');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER;
ALTER TABLE departments ADD COLUMN office_location VARCHAR(100);