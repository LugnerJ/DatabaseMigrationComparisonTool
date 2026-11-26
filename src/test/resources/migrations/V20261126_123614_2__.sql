DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS dev_user;
DROP USER IF EXISTS analyst_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE,
    salary INTEGER,
    active BOOLEAN DEFAULT TRUE,
    notes TEXT
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    priority INTEGER DEFAULT 1,
    status VARCHAR(50)
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role VARCHAR(50),
    joined_date DATE,
    PRIMARY KEY (project_id, employee_id)
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    assigned_to INTEGER REFERENCES employees(id),
    due_date TIMESTAMP,
    estimated_hours INTEGER
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    author_id INTEGER REFERENCES employees(id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    department_id INTEGER REFERENCES departments(id),
    allocation_percentage INTEGER,
    assigned_by INTEGER REFERENCES employees(id)
);

CREATE USER dev_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO dev_user;
GRANT SELECT, INSERT, UPDATE ON employees TO dev_user;
GRANT SELECT, INSERT, UPDATE ON projects TO dev_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO dev_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO dev_user;
GRANT SELECT, INSERT, UPDATE ON task_comments TO dev_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO dev_user;

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_members TO analyst_user;
GRANT SELECT ON tasks TO analyst_user;
GRANT SELECT ON task_comments TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;

INSERT INTO departments (name, budget) VALUES ('Engineering', 500000.00);
INSERT INTO departments (name, budget) VALUES ('Human Resources', 100000.00);
INSERT INTO departments (name, budget) VALUES ('Sales', 250000.00);

INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('John', 'Doe', 'john.doe@corp.com', 1, 95000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 2, 85000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Robert', 'Brown', 'robert.brown@corp.com', 3, 75000);

INSERT INTO projects (title, description, status) VALUES ('Database Migration', 'Migrating data to Postgres 16', 'In Progress');
INSERT INTO projects (title, description, status) VALUES ('Cloud Infra', 'Moving to AWS', 'Planned');

INSERT INTO tasks (project_id, title, assigned_to, estimated_hours) VALUES (1, 'Setup Schema', 1, 20);
INSERT INTO tasks (project_id, title, assigned_to, estimated_hours) VALUES (1, 'Data Migration Scripts', 1, 40);

INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'Initial schema design complete.');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (2, 1, 'Started writing export scripts.');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN version_code VARCHAR(20);
ALTER TABLE tasks ADD COLUMN severity_level INTEGER;
ALTER TABLE departments ADD COLUMN office_location VARCHAR(200);
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN security_clearance_level INTEGER DEFAULT 1;
ALTER TABLE project_assignments ADD COLUMN phase_identifier VARCHAR(50);
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE projects ADD COLUMN owner_id INTEGER REFERENCES employees(id);
ALTER TABLE tasks ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN region_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN social_security_hash TEXT;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN last_edited_at TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN project_manager_id INTEGER REFERENCES employees(id);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(200);
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN budget_approved_date DATE;
ALTER TABLE tasks ADD COLUMN blocker_id INTEGER;
ALTER TABLE project_members ADD COLUMN last_access_timestamp TIMESTAMP;
ALTER TABLE employees ADD COLUMN remote_work_status BOOLEAN;
ALTER TABLE projects ADD COLUMN completion_percentage INTEGER;
ALTER TABLE task_comments ADD COLUMN visibility_level INTEGER;
ALTER TABLE project_assignments ADD COLUMN resource_type VARCHAR(50);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE employees ADD COLUMN skill_set TEXT;
ALTER TABLE projects ADD COLUMN classification VARCHAR(50);
ALTER TABLE tasks ADD COLUMN dependency_list TEXT;
ALTER TABLE project_members ADD COLUMN badge_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN termination_date DATE;