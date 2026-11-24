DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS client_contacts;
DROP TABLE IF EXISTS clients;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(50) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE NOT NULL,
    salary NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE clients (
    id SERIAL PRIMARY KEY,
    company_name VARCHAR(255) NOT NULL,
    industry VARCHAR(100),
    contact_email VARCHAR(255),
    region VARCHAR(100)
);

CREATE TABLE client_contacts (
    id SERIAL PRIMARY KEY,
    client_id INTEGER REFERENCES clients(id),
    full_name VARCHAR(255) NOT NULL,
    phone_number VARCHAR(50)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned',
    client_id INTEGER REFERENCES clients(id)
);

CREATE TABLE project_milestones (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    name VARCHAR(255) NOT NULL,
    deadline DATE,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    milestone_id INTEGER REFERENCES project_milestones(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    priority INTEGER DEFAULT 1,
    estimated_hours INTEGER
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(id),
    employee_id INTEGER REFERENCES employees(id),
    comment_text TEXT,
    posted_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_name VARCHAR(100),
    assigned_at DATE DEFAULT CURRENT_DATE
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON clients TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON client_contacts TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_milestones TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT ON clients TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT ON project_milestones TO developer_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;
GRANT SELECT ON project_assignments TO developer_user;

INSERT INTO departments (name, code) VALUES ('Engineering', 'ENG');
INSERT INTO departments (name, code) VALUES ('Design', 'DES');
INSERT INTO departments (name, code) VALUES ('Marketing', 'MKT');
INSERT INTO departments (name, code) VALUES ('Sales', 'SAL');
INSERT INTO departments (name, code) VALUES ('Human Resources', 'HR');

INSERT INTO employees (first_name, last_name, email, department_id, hire_date) VALUES ('Alice', 'Smith', 'alice@company.com', 1, '2020-01-15');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date) VALUES ('Bob', 'Johnson', 'bob@company.com', 1, '2021-03-22');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date) VALUES ('Charlie', 'Davis', 'charlie@company.com', 2, '2019-11-05');

INSERT INTO clients (company_name, industry) VALUES ('Tech Corp', 'Software');
INSERT INTO clients (company_name, industry) VALUES ('Retail Hub', 'Retail');

INSERT INTO projects (title, budget, status, client_id) VALUES ('Database Migration', 50000.00, 'active', 1);
INSERT INTO projects (title, budget, status, client_id) VALUES ('Web Redesign', 25000.00, 'planned', 2);

INSERT INTO project_milestones (project_id, name, deadline) VALUES (1, 'Schema Design', '2023-12-01');
INSERT INTO project_milestones (project_id, name, deadline) VALUES (1, 'Data Migration', '2024-01-15');

INSERT INTO project_tasks (milestone_id, title, priority, estimated_hours) VALUES (1, 'Define Tables', 1, 10);
INSERT INTO project_tasks (milestone_id, title, priority, estimated_hours) VALUES (1, 'Create Indexes', 2, 5);

INSERT INTO task_comments (task_id, employee_id, comment_text) VALUES (1, 1, 'Completed the initial table structure.');
INSERT INTO task_comments (task_id, employee_id, comment_text) VALUES (1, 2, 'Looks good, proceeding to index creation.');

ALTER TABLE employees ADD COLUMN phone_extension VARCHAR(10);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE clients ADD COLUMN website_url VARCHAR(255);
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN due_date DATE;

INSERT INTO departments (name, code) VALUES ('Finance', 'FIN');
INSERT INTO departments (name, code) VALUES ('Support', 'SUP');
INSERT INTO departments (name, code) VALUES ('Product', 'PRD');
INSERT INTO departments (name, code) VALUES ('Operations', 'OPS');
INSERT INTO departments (name, code) VALUES ('Legal', 'LEG');
INSERT INTO departments (name, code) VALUES ('Logistics', 'LOG');
INSERT INTO departments (name, code) VALUES ('Security', 'SEC');
INSERT INTO departments (name, code) VALUES ('QA', 'QAA');
INSERT INTO departments (name, code) VALUES ('Cloud', 'CLD');
INSERT INTO departments (name, code) VALUES ('Analytics', 'ANA');