DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    manager_id INTEGER,
    code_reference VARCHAR(50),
    is_active BOOLEAN DEFAULT TRUE,
    description TEXT
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    salary INTEGER,
    hire_date DATE,
    department_id INTEGER REFERENCES departments(id),
    status VARCHAR(50),
    performance_rating INTEGER,
    emergency_contact VARCHAR(255),
    login_name VARCHAR(50)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    department_id INTEGER REFERENCES departments(id),
    is_urgent BOOLEAN DEFAULT FALSE,
    project_code VARCHAR(20),
    total_hours_planned INTEGER,
    client_name VARCHAR(255),
    priority_level INTEGER
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    assigned_to INTEGER REFERENCES employees(id),
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    difficulty_score INTEGER,
    phase_name VARCHAR(50),
    iteration_number INTEGER
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    comment_text TEXT,
    author_id INTEGER REFERENCES employees(id),
    posted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_public BOOLEAN DEFAULT TRUE,
    sentiment_score INTEGER
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_description VARCHAR(100),
    allocation_percentage INTEGER,
    start_date DATE,
    end_date DATE,
    is_lead BOOLEAN DEFAULT FALSE
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;
GRANT SELECT ON project_assignments TO developer_user;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN internal_notes TEXT;
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE tasks ADD COLUMN created_by INTEGER;
ALTER TABLE tasks ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN edited_at TIMESTAMP;
ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN approved_by INTEGER;
ALTER TABLE project_assignments ADD COLUMN assignment_type VARCHAR(50);

INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000.00, 'Building A');
INSERT INTO departments (name, budget, location) VALUES ('Human Resources', 150000.00, 'Building B');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 250000.00, 'Building C');
INSERT INTO departments (name, budget, location) VALUES ('Finance', 300000.00, 'Building D');
INSERT INTO departments (name, budget, location) VALUES ('Research', 400000.00, 'Building E');

INSERT INTO employees (first_name, last_name, email, department_id) VALUES ('John', 'Doe', 'john.doe@corp.com', 1);
INSERT INTO employees (first_name, last_name, email, department_id) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 1);
INSERT INTO employees (first_name, last_name, email, department_id) VALUES ('Alice', 'Brown', 'alice.brown@corp.com', 2);
INSERT INTO employees (first_name, last_name, email, department_id) VALUES ('Bob', 'Davis', 'bob.davis@corp.com', 3);
INSERT INTO employees (first_name, last_name, email, department_id) VALUES ('Charlie', 'Wilson', 'charlie.wilson@corp.com', 4);

INSERT INTO projects (title, department_id, client_name) VALUES ('Database Migration', 1, 'Client X');
INSERT INTO projects (title, department_id, client_name) VALUES ('Cloud Infrastructure', 1, 'Client Y');
INSERT INTO projects (title, department_id, client_name) VALUES ('Employee Portal', 2, 'Internal');
INSERT INTO projects (title, department_id, client_name) VALUES ('Q3 Campaign', 3, 'Client Z');
INSERT INTO projects (title, department_id, client_name) VALUES ('Audit Report', 4, 'Compliance');

INSERT INTO tasks (project_id, title, assigned_to) VALUES (1, 'Schema Design', 1);
INSERT INTO tasks (project_id, title, assigned_to) VALUES (1, 'Data Migration', 2);
INSERT INTO tasks (project_id, title, assigned_to) VALUES (2, 'Networking', 1);
INSERT INTO tasks (project_id, title, assigned_to) VALUES (3, 'UI Design', 3);
INSERT INTO tasks (project_id, title, assigned_to) VALUES (4, 'Media Assets', 4);

INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (1, 'Initial phase complete', 1);
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (2, 'Waiting for source data', 2);
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (3, 'Network security check', 1);
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (4, 'Color palette updated', 3);
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (5, 'Ad banner approved', 4);

INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 1, 'Lead');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 2, 'Support');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (2, 1, 'Architect');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (3, 3, 'Coordinator');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (4, 4, 'Designer');