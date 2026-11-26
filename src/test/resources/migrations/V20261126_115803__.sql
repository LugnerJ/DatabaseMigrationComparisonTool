DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS roles;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS developer_user;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE roles (
    id SERIAL PRIMARY KEY,
    title VARCHAR(100) NOT NULL,
    access_level INTEGER NOT NULL,
    description TEXT
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    role_id INTEGER REFERENCES roles(id),
    hired_date DATE NOT NULL,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(id),
    status VARCHAR(50) DEFAULT 'planned',
    priority INTEGER DEFAULT 1
);
CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES employees(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    estimated_hours INTEGER,
    completed_at TIMESTAMP WITH TIME ZONE
);
CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    employee_id INTEGER REFERENCES employees(id),
    comment_text TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    role_description VARCHAR(255),
    PRIMARY KEY (project_id, employee_id)
);
CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager_user;
GRANT SELECT ON departments TO developer_user;
GRANT SELECT, INSERT ON tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;
GRANT SELECT ON projects TO developer_user;
INSERT INTO departments (name, code) VALUES ('Engineering', 'ENG');
INSERT INTO departments (name, code) VALUES ('Human Resources', 'HR');
INSERT INTO departments (name, code) VALUES ('Sales', 'SAL');
INSERT INTO roles (title, access_level) VALUES ('Manager', 10);
INSERT INTO roles (title, access_level) VALUES ('Developer', 5);
INSERT INTO roles (title, access_level) VALUES ('Analyst', 3);
INSERT INTO employees (first_name, last_name, email, department_id, role_id, hired_date) VALUES ('Alice', 'Smith', 'alice@company.com', 1, 1, '2020-01-15');
INSERT INTO employees (first_name, last_name, email, department_id, role_id, hired_date) VALUES ('Bob', 'Jones', 'bob@company.com', 1, 2, '2021-06-01');
INSERT INTO projects (name, start_date, manager_id) VALUES ('Database Migration', '2023-10-01', 1);
INSERT INTO tasks (project_id, assigned_to, title, estimated_hours) VALUES (1, 2, 'Schema Design', 20);
INSERT INTO task_comments (task_id, employee_id, comment_text) VALUES (1, 2, 'Initial schema definition complete.');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 2, 'Backend Lead');
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN configuration_key VARCHAR(50);
ALTER TABLE tasks ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE tasks ALTER COLUMN title TYPE VARCHAR(500);
ALTER TABLE employees ALTER COLUMN is_active SET DEFAULT FALSE;
ALTER TABLE departments ALTER COLUMN code TYPE VARCHAR(20);
ALTER TABLE roles ALTER COLUMN title TYPE VARCHAR(150);
INSERT INTO departments (name, code) VALUES ('Marketing', 'MKT');
INSERT INTO departments (name, code) VALUES ('Finance', 'FIN');
INSERT INTO departments (name, code) VALUES ('Operations', 'OPS');
INSERT INTO roles (title, access_level) VALUES ('Designer', 4);
INSERT INTO roles (title, access_level) VALUES ('Consultant', 2);
INSERT INTO roles (title, access_level) VALUES ('Intern', 1);
INSERT INTO employees (first_name, last_name, email, department_id, role_id, hired_date) VALUES ('Charlie', 'Brown', 'charlie@company.com', 3, 3, '2022-03-10');
INSERT INTO employees (first_name, last_name, email, department_id, role_id, hired_date) VALUES ('Diana', 'Prince', 'diana@company.com', 2, 1, '2019-11-20');
INSERT INTO projects (name, start_date, manager_id, status) VALUES ('Cloud Infra', '2023-11-01', 1, 'active');
INSERT INTO tasks (project_id, assigned_to, title, estimated_hours, priority_level) VALUES (1, 1, 'Network Setup', 40, 'High');
INSERT INTO task_comments (task_id, employee_id, comment_text) VALUES (1, 1, 'Review pending.');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (2, 1, 'Project Lead');