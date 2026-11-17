DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(50) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    budget NUMERIC(15, 2)
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(id),
    hire_date DATE NOT NULL,
    active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employee_profiles (
    id SERIAL PRIMARY KEY,
    employee_id INTEGER UNIQUE REFERENCES employees(id),
    bio TEXT,
    skills TEXT[],
    years_experience INTEGER DEFAULT 0
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    start_date DATE DEFAULT CURRENT_DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned'
);

CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(500) NOT NULL,
    description TEXT,
    priority INTEGER DEFAULT 1,
    due_date DATE,
    status VARCHAR(50) DEFAULT 'todo'
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(id),
    author_id INTEGER REFERENCES employees(id),
    content TEXT NOT NULL,
    commented_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(id),
    employee_id INTEGER REFERENCES employees(id),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;

GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;
GRANT SELECT ON task_comments TO data_analyst;

INSERT INTO departments (name, code, budget) VALUES ('Engineering', 'ENG', 500000.00);
INSERT INTO departments (name, code, budget) VALUES ('Human Resources', 'HR', 150000.00);
INSERT INTO departments (name, code, budget) VALUES ('Marketing', 'MKT', 200000.00);
INSERT INTO departments (name, code, budget) VALUES ('Sales', 'SAL', 300000.00);
INSERT INTO departments (name, code, budget) VALUES ('IT Operations', 'ITO', 250000.00);

INSERT INTO employees (first_name, last_name, email, dept_id, hire_date) VALUES ('Alice', 'Smith', 'alice@company.com', 1, '2020-01-15');
INSERT INTO employees (first_name, last_name, email, dept_id, hire_date) VALUES ('Bob', 'Jones', 'bob@company.com', 1, '2021-03-22');
INSERT INTO employees (first_name, last_name, email, dept_id, hire_date) VALUES ('Charlie', 'Brown', 'charlie@company.com', 2, '2019-11-05');
INSERT INTO employees (first_name, last_name, email, dept_id, hire_date) VALUES ('Diana', 'Prince', 'diana@company.com', 3, '2022-06-10');
INSERT INTO employees (first_name, last_name, email, dept_id, hire_date) VALUES ('Edward', 'Norton', 'edward@company.com', 4, '2023-01-01');

INSERT INTO projects (name, start_date, status) VALUES ('Cloud Migration', '2024-01-01', 'in-progress');
INSERT INTO projects (name, start_date, status) VALUES ('HR Portal Upgrade', '2024-02-01', 'planned');
INSERT INTO projects (name, start_date, status) VALUES ('Market Research', '2024-03-01', 'in-progress');

INSERT INTO project_tasks (project_id, title, description, priority, status) VALUES (1, 'Audit Servers', 'Audit existing infrastructure', 3, 'todo');
INSERT INTO project_tasks (project_id, title, description, priority, status) VALUES (1, 'Setup Terraform', 'Define HCL files', 2, 'in-progress');
INSERT INTO project_tasks (project_id, title, description, priority, status) VALUES (2, 'Design DB', 'Model schema for HR system', 1, 'todo');

INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 1, 'Started audit today.');
INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 2, 'Checked server 01-05.');
INSERT INTO task_comments (task_id, author_id, content) VALUES (2, 1, 'Terraform init complete.');

INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 1, 'Lead Engineer');
INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 2, 'Systems Admin');
INSERT INTO project_members (project_id, employee_id, role) VALUES (2, 3, 'HR Consultant');

INSERT INTO project_assignments (task_id, employee_id) VALUES (1, 1);
INSERT INTO project_assignments (task_id, employee_id) VALUES (2, 2);
INSERT INTO project_assignments (task_id, employee_id) VALUES (3, 3);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_location VARCHAR(100);
ALTER TABLE projects ADD COLUMN manager_id INTEGER REFERENCES employees(id);
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 1;
ALTER TABLE departments ADD COLUMN internal_mail_stop VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN complexity_score INTEGER DEFAULT 5;
ALTER TABLE employee_profiles ADD COLUMN internal_rating DECIMAL(3,2) DEFAULT 3.00;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN estimated_hours DECIMAL(6,2);