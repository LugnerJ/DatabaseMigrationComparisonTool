DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS staff_role;
DROP USER IF EXISTS admin_user;
DROP USER IF EXISTS service_bot;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    location TEXT,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    is_active BOOLEAN DEFAULT TRUE,
    department_id INTEGER
);

CREATE TABLE employee_profiles (
    employee_id INTEGER PRIMARY KEY,
    bio TEXT,
    emergency_contact_name TEXT,
    emergency_contact_phone TEXT,
    years_experience INTEGER DEFAULT 0
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title TEXT NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    department_id INTEGER,
    priority_level INTEGER
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL,
    task_name TEXT NOT NULL,
    status TEXT DEFAULT 'pending',
    assigned_to INTEGER,
    due_date TIMESTAMP
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER NOT NULL,
    comment_text TEXT,
    author_id INTEGER,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    project_id INTEGER NOT NULL,
    employee_id INTEGER NOT NULL,
    role_description TEXT,
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, employee_id)
);

CREATE ROLE manager_role;
CREATE ROLE staff_role;

CREATE USER admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER service_bot WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO manager_role;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO staff_role;
GRANT manager_role TO admin_user;
GRANT staff_role TO service_bot;

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'Building B', 250000.00);

INSERT INTO employees (first_name, last_name, email, department_id) VALUES ('John', 'Doe', 'john.doe@example.com', 1);
INSERT INTO employees (first_name, last_name, email, department_id) VALUES ('Jane', 'Smith', 'jane.smith@example.com', 1);
INSERT INTO employees (first_name, last_name, email, department_id) VALUES ('Alice', 'Brown', 'alice.brown@example.com', 2);

ALTER TABLE employees ADD COLUMN seniority_level INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN priority INTEGER DEFAULT 3;
ALTER TABLE project_assignments ADD COLUMN work_load_percentage INTEGER DEFAULT 100;
ALTER TABLE project_assignments ADD COLUMN team_coordination_role_ref_id_2 INTEGER;