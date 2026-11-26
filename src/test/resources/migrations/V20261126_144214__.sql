DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users_auth;

DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS employee_role;
DROP ROLE IF EXISTS admin_user_account;
DROP ROLE IF EXISTS auditor_user_account;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    office_location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee_profiles (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE DEFAULT CURRENT_DATE,
    is_active BOOLEAN DEFAULT TRUE,
    salary_grade SMALLINT,
    bio TEXT
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE NOT NULL,
    end_date DATE,
    priority SMALLINT DEFAULT 1,
    status VARCHAR(50) DEFAULT 'planned',
    manager_id INTEGER REFERENCES employee_profiles(id)
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    details TEXT,
    deadline TIMESTAMP WITH TIME ZONE,
    assigned_to INTEGER REFERENCES employee_profiles(id),
    effort_hours INTEGER DEFAULT 0
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    author_id INTEGER REFERENCES employee_profiles(id),
    content TEXT NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employee_profiles(id),
    role_description VARCHAR(100),
    allocation_percentage INTEGER DEFAULT 100,
    UNIQUE(project_id, employee_id)
);

CREATE TABLE users_auth (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    password_hash TEXT NOT NULL,
    access_level INTEGER DEFAULT 1,
    last_login TIMESTAMP WITH TIME ZONE
);

CREATE ROLE manager_role;
CREATE ROLE employee_role;
CREATE USER admin_user_account WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER auditor_user_account WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employee_profiles TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;

GRANT SELECT ON departments TO employee_role;
GRANT SELECT ON projects TO employee_role;
GRANT SELECT, INSERT ON tasks TO employee_role;
GRANT SELECT, INSERT ON task_comments TO employee_role;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO admin_user_account;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO auditor_user_account;

INSERT INTO departments (name, code, office_location, budget) VALUES ('Engineering', 'ENG', 'Building A', 500000.00);
INSERT INTO departments (name, code, office_location, budget) VALUES ('HR', 'HRM', 'Building B', 100000.00);
INSERT INTO departments (name, code, office_location, budget) VALUES ('Sales', 'SLS', 'Building C', 250000.00);
INSERT INTO departments (name, code, office_location, budget) VALUES ('Finance', 'FIN', 'Building A', 150000.00);
INSERT INTO departments (name, code, office_location, budget) VALUES ('Marketing', 'MKT', 'Building D', 200000.00);

INSERT INTO employee_profiles (first_name, last_name, email, department_id, salary_grade) VALUES ('Alice', 'Smith', 'alice@company.com', 1, 5);
INSERT INTO employee_profiles (first_name, last_name, email, department_id, salary_grade) VALUES ('Bob', 'Jones', 'bob@company.com', 1, 4);
INSERT INTO employee_profiles (first_name, last_name, email, department_id, salary_grade) VALUES ('Charlie', 'Brown', 'charlie@company.com', 2, 3);
INSERT INTO employee_profiles (first_name, last_name, email, department_id, salary_grade) VALUES ('Diana', 'Prince', 'diana@company.com', 3, 5);
INSERT INTO employee_profiles (first_name, last_name, email, department_id, salary_grade) VALUES ('Edward', 'Norton', 'edward@company.com', 4, 4);

INSERT INTO projects (title, description, start_date, manager_id) VALUES ('Migration Project', 'Database migration to V16', '2023-01-01', 1);
INSERT INTO projects (title, description, start_date, manager_id) VALUES ('App Refresh', 'Frontend update', '2023-02-15', 2);
INSERT INTO projects (title, description, start_date, manager_id) VALUES ('Security Audit', 'Penetration testing', '2023-03-01', 5);

INSERT INTO tasks (project_id, title, assigned_to, effort_hours) VALUES (1, 'Schema Design', 1, 40);
INSERT INTO tasks (project_id, title, assigned_to, effort_hours) VALUES (1, 'Data Migration', 2, 80);
INSERT INTO tasks (project_id, title, assigned_to, effort_hours) VALUES (2, 'UI Components', 1, 120);

ALTER TABLE projects ADD COLUMN internal_code VARCHAR(20) DEFAULT 'NONE';
ALTER TABLE tasks ADD COLUMN severity VARCHAR(20) DEFAULT 'LOW';
ALTER TABLE employee_profiles ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN assigned_date DATE DEFAULT CURRENT_DATE;