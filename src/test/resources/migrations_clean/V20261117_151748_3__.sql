DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS task_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS dev_user_alpha;
DROP USER IF EXISTS dev_user_beta;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(500) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned'
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    name VARCHAR(255) NOT NULL,
    priority INTEGER DEFAULT 1,
    estimated_hours INTEGER,
    completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_name VARCHAR(100),
    PRIMARY KEY (project_id, employee_id)
);

CREATE TABLE task_assignments (
    task_id INTEGER REFERENCES tasks(id),
    employee_id INTEGER REFERENCES employees(id),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (task_id, employee_id)
);

CREATE USER dev_user_alpha WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER dev_user_beta WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO dev_user_alpha;
GRANT SELECT, INSERT, UPDATE ON employees TO dev_user_alpha;
GRANT SELECT ON projects TO dev_user_alpha;
GRANT SELECT, INSERT ON tasks TO dev_user_alpha;

GRANT SELECT ON ALL TABLES IN SCHEMA public TO dev_user_beta;

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_room VARCHAR(10);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE tasks ADD COLUMN deadline_date DATE;
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE departments ADD COLUMN regional_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN manager_id INTEGER;

INSERT INTO departments (name, budget, regional_code) VALUES ('Engineering', 500000.00, 'US-EAST');
INSERT INTO departments (name, budget, regional_code) VALUES ('Human Resources', 150000.00, 'US-WEST');
INSERT INTO departments (name, budget, regional_code) VALUES ('Sales', 300000.00, 'EU-CENTRAL');
INSERT INTO departments (name, budget, regional_code) VALUES ('Marketing', 200000.00, 'APAC-SOUTH');
INSERT INTO departments (name, budget, regional_code) VALUES ('Finance', 250000.00, 'US-EAST');

INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('John', 'Doe', 'j.doe@example.com', 1, 95000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Jane', 'Smith', 'j.smith@example.com', 1, 105000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Robert', 'Brown', 'r.brown@example.com', 3, 85000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Emily', 'Davis', 'e.davis@example.com', 2, 70000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Michael', 'Wilson', 'm.wilson@example.com', 4, 75000);

INSERT INTO projects (title, status, client_name, priority_level) VALUES ('Cloud Migration', 'active', 'Acme Corp', 1);
INSERT INTO projects (title, status, client_name, priority_level) VALUES ('Mobile App Redesign', 'planned', 'Globex', 2);
INSERT INTO projects (title, status, client_name, priority_level) VALUES ('Data Warehouse', 'on-hold', 'Soylent Corp', 3);

INSERT INTO tasks (project_id, name, priority, estimated_hours, complexity_score) VALUES (1, 'Setup VPC', 1, 20, 5);
INSERT INTO tasks (project_id, name, priority, estimated_hours, complexity_score) VALUES (1, 'Migrate DB', 1, 40, 8);
INSERT INTO tasks (project_id, name, priority, estimated_hours, complexity_score) VALUES (2, 'Wireframe', 2, 15, 3);
INSERT INTO tasks (project_id, name, priority, estimated_hours, complexity_score) VALUES (3, 'Schema Design', 3, 30, 7);

INSERT INTO project_members (project_id, employee_id, role_name) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_members (project_id, employee_id, role_name) VALUES (1, 2, 'Backend Dev');
INSERT INTO project_members (project_id, employee_id, role_name) VALUES (2, 5, 'Designer');

INSERT INTO task_assignments (task_id, employee_id) VALUES (1, 1);
INSERT INTO task_assignments (task_id, employee_id) VALUES (2, 2);
INSERT INTO task_assignments (task_id, employee_id) VALUES (3, 5);

ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE employees ADD COLUMN password_hash VARCHAR(255);
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE tasks ADD COLUMN category VARCHAR(50);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE project_members ADD COLUMN joined_at DATE DEFAULT CURRENT_DATE;
ALTER TABLE task_assignments ADD COLUMN comment TEXT;
ALTER TABLE employees ADD COLUMN office_phone VARCHAR(20);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN owner_id INTEGER;
ALTER TABLE tasks ADD COLUMN recurrence_interval VARCHAR(50);
ALTER TABLE project_members ADD COLUMN hours_allocated INTEGER;
ALTER TABLE task_assignments ADD COLUMN status_update VARCHAR(255);