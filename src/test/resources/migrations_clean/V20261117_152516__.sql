DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS analyst_user;
DROP ROLE IF EXISTS manager_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    budget NUMERIC(15, 2) DEFAULT 0.00,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    location_city VARCHAR(100),
    head_count_limit INTEGER DEFAULT 50
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    salary NUMERIC(12, 2),
    hire_date DATE DEFAULT CURRENT_DATE,
    is_manager BOOLEAN DEFAULT FALSE,
    office_phone VARCHAR(20),
    employee_grade CHAR(2)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(500) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned',
    priority INTEGER DEFAULT 1,
    allocated_hours INTEGER,
    client_name VARCHAR(255)
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES employees(id),
    title VARCHAR(500) NOT NULL,
    description TEXT,
    deadline TIMESTAMP WITH TIME ZONE,
    progress_percentage INTEGER DEFAULT 0,
    severity_level VARCHAR(20),
    is_billable BOOLEAN DEFAULT TRUE
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    author_id INTEGER REFERENCES employees(id),
    content TEXT NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_internal BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_description VARCHAR(255),
    assignment_start DATE DEFAULT CURRENT_DATE,
    assignment_end DATE,
    hours_per_week INTEGER
);

CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON tasks TO analyst_user;
GRANT SELECT ON task_comments TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO manager_user;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN address_line1 VARCHAR(255);
ALTER TABLE employees ADD COLUMN address_line2 VARCHAR(255);
ALTER TABLE employees ADD COLUMN zip_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE projects ADD COLUMN region VARCHAR(100);
ALTER TABLE projects ADD COLUMN phase VARCHAR(50);
ALTER TABLE projects ADD COLUMN risk_score INTEGER;
ALTER TABLE tasks ADD COLUMN estimated_duration INTERVAL;
ALTER TABLE tasks ADD COLUMN actual_duration INTERVAL;
ALTER TABLE tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE departments ADD COLUMN cost_center_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE departments ADD COLUMN division VARCHAR(100);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE task_comments ADD COLUMN reaction_code VARCHAR(10);
ALTER TABLE task_comments ADD COLUMN edit_count INTEGER DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN is_pinned BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN cost_rate NUMERIC(10, 2);
ALTER TABLE project_assignments ADD COLUMN billable_rate NUMERIC(10, 2);
ALTER TABLE project_assignments ADD COLUMN currency_code CHAR(3);
ALTER TABLE project_assignments ADD COLUMN performance_rating INTEGER;

INSERT INTO departments (name, code, budget, location_city, cost_center_code) VALUES ('Engineering', 'ENG', 500000.00, 'New York', 'CC-101');
INSERT INTO departments (name, code, budget, location_city, cost_center_code) VALUES ('Sales', 'SAL', 250000.00, 'Chicago', 'CC-102');
INSERT INTO departments (name, code, budget, location_city, cost_center_code) VALUES ('Human Resources', 'HR', 100000.00, 'Austin', 'CC-103');
INSERT INTO departments (name, code, budget, location_city, cost_center_code) VALUES ('Marketing', 'MKT', 300000.00, 'San Francisco', 'CC-104');
INSERT INTO departments (name, code, budget, location_city, cost_center_code) VALUES ('Finance', 'FIN', 400000.00, 'Boston', 'CC-105');

INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (1, 'Alice', 'Smith', 'alice@company.com', 95000.00);
INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (1, 'Bob', 'Johnson', 'bob@company.com', 88000.00);
INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (2, 'Charlie', 'Brown', 'charlie@company.com', 75000.00);
INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (3, 'Diana', 'Prince', 'diana@company.com', 72000.00);
INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (4, 'Edward', 'Norton', 'edward@company.com', 81000.00);

INSERT INTO projects (title, description, status, priority, client_name) VALUES ('Alpha Phase', 'Development of core platform', 'in-progress', 1, 'Acme Corp');
INSERT INTO projects (title, description, status, priority, client_name) VALUES ('Beta Rollout', 'Testing phase for regional office', 'planned', 2, 'Globex Inc');
INSERT INTO projects (title, description, status, priority, client_name) VALUES ('Cleanup Project', 'Legacy code refactoring', 'completed', 3, 'Internal');
INSERT INTO projects (title, description, status, priority, client_name) VALUES ('Market Research', 'Competitor analysis study', 'in-progress', 2, 'Stark Industries');
INSERT INTO projects (title, description, status, priority, client_name) VALUES ('Annual Audit', 'Financial reporting cleanup', 'on-hold', 1, 'Wayne Enterprises');