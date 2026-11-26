DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS auditor_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    budget NUMERIC(15, 2) DEFAULT 0.00,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE NOT NULL,
    salary INTEGER DEFAULT 0,
    role VARCHAR(50)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE NOT NULL,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(id),
    priority INTEGER DEFAULT 1
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES employees(id),
    due_date TIMESTAMP WITH TIME ZONE,
    status VARCHAR(50) DEFAULT 'todo',
    estimated_hours INTEGER DEFAULT 0
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    commenter_id INTEGER REFERENCES employees(id),
    content TEXT NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_logs (
    id SERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    operation VARCHAR(50),
    record_id INTEGER,
    changed_by VARCHAR(100),
    timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER auditor_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager_user;
GRANT SELECT, INSERT ON task_comments TO project_manager_user;
GRANT SELECT ON departments TO project_manager_user;
GRANT SELECT ON employees TO project_manager_user;
GRANT SELECT ON project_assignments TO project_manager_user;

GRANT SELECT ON audit_logs TO auditor_user;
GRANT SELECT ON departments TO auditor_user;
GRANT SELECT ON employees TO auditor_user;
GRANT SELECT ON projects TO auditor_user;
GRANT SELECT ON tasks TO auditor_user;
GRANT SELECT ON task_comments TO auditor_user;

INSERT INTO departments (name, code) VALUES ('Engineering', 'ENG');
INSERT INTO departments (name, code) VALUES ('Human Resources', 'HR');
INSERT INTO departments (name, code) VALUES ('Finance', 'FIN');
INSERT INTO departments (name, code) VALUES ('Marketing', 'MKT');
INSERT INTO departments (name, code) VALUES ('Sales', 'SLS');
INSERT INTO departments (name, code) VALUES ('Legal', 'LEG');
INSERT INTO departments (name, code) VALUES ('Operations', 'OPS');
INSERT INTO departments (name, code) VALUES ('IT Support', 'ITS');
INSERT INTO departments (name, code) VALUES ('Product', 'PROD');
INSERT INTO departments (name, code) VALUES ('Research', 'RND');

INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, role) VALUES ('John', 'Doe', 'jdoe@corp.com', 1, '2020-01-01', 90000, 'Manager');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, role) VALUES ('Jane', 'Smith', 'jsmith@corp.com', 1, '2021-02-15', 85000, 'Developer');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, role) VALUES ('Alice', 'Brown', 'abrown@corp.com', 2, '2019-05-10', 70000, 'HR Specialist');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, role) VALUES ('Bob', 'White', 'bwhite@corp.com', 3, '2022-03-20', 95000, 'Analyst');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, role) VALUES ('Charlie', 'Green', 'cgreen@corp.com', 4, '2023-01-10', 65000, 'Coordinator');

INSERT INTO projects (title, description, start_date, manager_id, priority) VALUES ('Cloud Migration', 'Migrate on-prem servers', '2024-01-01', 1, 5);
INSERT INTO projects (title, description, start_date, manager_id, priority) VALUES ('Q1 Audit', 'Internal review', '2024-02-01', 4, 3);

INSERT INTO tasks (project_id, title, assigned_to, status, estimated_hours) VALUES (1, 'Backup DB', 2, 'in-progress', 5);
INSERT INTO tasks (project_id, title, assigned_to, status, estimated_hours) VALUES (1, 'Refactor Auth', 2, 'todo', 20);
INSERT INTO tasks (project_id, title, assigned_to, status, estimated_hours) VALUES (2, 'Review Records', 4, 'todo', 40);

INSERT INTO task_comments (task_id, commenter_id, content) VALUES (1, 2, 'Started backup procedure.');
INSERT INTO task_comments (task_id, commenter_id, content) VALUES (2, 1, 'Please prioritize this.');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN is_completed BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN severity_level INTEGER DEFAULT 1;
ALTER TABLE departments ADD COLUMN office_location VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN role_in_project VARCHAR(50);
ALTER TABLE audit_logs ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE tasks ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);