DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS dev_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    head_count INTEGER DEFAULT 0
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE,
    role VARCHAR(50),
    manager_id INTEGER REFERENCES employees(id)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    priority INTEGER,
    status VARCHAR(50),
    owner_id INTEGER REFERENCES employees(id),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    assigned_to INTEGER REFERENCES employees(id),
    due_date TIMESTAMP WITH TIME ZONE,
    estimated_hours NUMERIC(5, 2),
    actual_hours NUMERIC(5, 2),
    status VARCHAR(50),
    complexity_level INTEGER
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    comment_text TEXT,
    author_id INTEGER REFERENCES employees(id),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_in_project VARCHAR(100),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER dev_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager;

GRANT SELECT ON departments TO dev_user;
GRANT SELECT ON employees TO dev_user;
GRANT SELECT ON projects TO dev_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO dev_user;
GRANT SELECT, INSERT ON task_comments TO dev_user;

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN linkedin_profile VARCHAR(500);
ALTER TABLE employees ADD COLUMN git_username VARCHAR(100);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN currency_code VARCHAR(3);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN project_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN documentation_url VARCHAR(500);
ALTER TABLE tasks ADD COLUMN blocker_reason TEXT;
ALTER TABLE tasks ADD COLUMN priority_label VARCHAR(50);
ALTER TABLE tasks ADD COLUMN tags VARCHAR(255)[];
ALTER TABLE tasks ADD COLUMN last_reviewed_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE tasks ADD COLUMN archived BOOLEAN DEFAULT FALSE;

INSERT INTO departments (name, code, location) VALUES ('Engineering', 'ENG', 'Building A');
INSERT INTO departments (name, code, location) VALUES ('Human Resources', 'HR', 'Building B');
INSERT INTO departments (name, code, location) VALUES ('Marketing', 'MKT', 'Building C');
INSERT INTO departments (name, code, location) VALUES ('Sales', 'SAL', 'Building D');
INSERT INTO departments (name, code, location) VALUES ('Legal', 'LEG', 'Building E');

INSERT INTO employees (first_name, last_name, email, role) VALUES ('John', 'Doe', 'john.doe@example.com', 'Manager');
INSERT INTO employees (first_name, last_name, email, role) VALUES ('Jane', 'Smith', 'jane.smith@example.com', 'Developer');
INSERT INTO employees (first_name, last_name, email, role) VALUES ('Alice', 'Brown', 'alice.brown@example.com', 'Designer');
INSERT INTO employees (first_name, last_name, email, role) VALUES ('Bob', 'White', 'bob.white@example.com', 'QA');
INSERT INTO employees (first_name, last_name, email, role) VALUES ('Charlie', 'Black', 'charlie.black@example.com', 'DevOps');

INSERT INTO projects (name, status, priority) VALUES ('Alpha', 'Active', 1);
INSERT INTO projects (name, status, priority) VALUES ('Beta', 'Planning', 2);
INSERT INTO projects (name, status, priority) VALUES ('Gamma', 'Completed', 3);
INSERT INTO projects (name, status, priority) VALUES ('Delta', 'Active', 1);
INSERT INTO projects (name, status, priority) VALUES ('Epsilon', 'Hold', 4);

INSERT INTO tasks (project_id, title, status) VALUES (1, 'Setup CI/CD', 'Open');
INSERT INTO tasks (project_id, title, status) VALUES (1, 'Database Migration', 'In Progress');
INSERT INTO tasks (project_id, title, status) VALUES (2, 'Requirement Gathering', 'Open');
INSERT INTO tasks (project_id, title, status) VALUES (4, 'Security Audit', 'Open');
INSERT INTO tasks (project_id, title, status) VALUES (5, 'Cloud Infrastructure', 'Pending');