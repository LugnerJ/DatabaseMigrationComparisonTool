DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS task_details;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS app_admin;
DROP ROLE IF EXISTS app_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    internal_code VARCHAR(20),
    head_count_limit INTEGER,
    description TEXT,
    parent_department_id INTEGER,
    audit_trail VARCHAR(500)
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    contact_email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE,
    salary INTEGER,
    job_title VARCHAR(100),
    phone_number VARCHAR(20),
    address_line1 VARCHAR(255),
    address_line2 VARCHAR(255),
    city VARCHAR(100),
    zip_code VARCHAR(20)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    manager_id INTEGER REFERENCES employees(id),
    project_title VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority INTEGER,
    status VARCHAR(50),
    budget_limit INTEGER,
    category VARCHAR(50),
    visibility_level VARCHAR(20),
    team_size_cap INTEGER,
    risk_rating INTEGER
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES employees(id),
    task_name VARCHAR(255) NOT NULL,
    description TEXT,
    due_date TIMESTAMP,
    estimated_hours INTEGER,
    recurrence_rule VARCHAR(100),
    blocking_task_id INTEGER,
    last_updated_by VARCHAR(100),
    tags VARCHAR(255),
    attachments_count INTEGER
);

CREATE TABLE task_details (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id) UNIQUE,
    complexity_score INTEGER,
    is_critical BOOLEAN DEFAULT FALSE,
    external_reference VARCHAR(50),
    internal_log_path VARCHAR(255),
    dependency_graph_data TEXT,
    quality_assurance_status VARCHAR(50),
    verification_code VARCHAR(50),
    storage_bucket_id INTEGER
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    author_id INTEGER REFERENCES employees(id),
    body TEXT,
    posted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    reaction_type VARCHAR(20),
    is_flagged BOOLEAN,
    thread_id INTEGER,
    edit_count INTEGER,
    sentiment_score INTEGER
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_assigned VARCHAR(100),
    hours_allocated INTEGER,
    entry_permission_level INTEGER,
    override_flag BOOLEAN,
    secondary_role VARCHAR(100),
    approval_id INTEGER,
    assignment_type VARCHAR(50)
);

CREATE ROLE app_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_user;

INSERT INTO departments (department_name, budget, location) VALUES ('Engineering', 500000, 'New York');
INSERT INTO employees (first_name, last_name, contact_email) VALUES ('John', 'Doe', 'john.doe@corp.com');
INSERT INTO projects (project_title, status) VALUES ('Migration Alpha', 'In Progress');
INSERT INTO tasks (task_name, description) VALUES ('Setup database', 'Initial migration script');
INSERT INTO task_details (complexity_score) VALUES (5);
INSERT INTO task_comments (body) VALUES ('Starting work');
INSERT INTO project_assignments (role_assigned) VALUES ('Lead');

ALTER TABLE departments ALTER COLUMN department_name SET NOT NULL;
ALTER TABLE employees ALTER COLUMN contact_email SET NOT NULL;
ALTER TABLE projects ALTER COLUMN project_title SET NOT NULL;
ALTER TABLE tasks ALTER COLUMN task_name SET NOT NULL;