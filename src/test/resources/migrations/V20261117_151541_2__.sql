DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS project_metadata;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS organization_structure;
DROP USER IF EXISTS service_user_app;
DROP USER IF EXISTS read_only_analyst;

CREATE TABLE organization_structure (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    parent_id INT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    salary INT,
    hire_date DATE,
    org_id INT
);

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100),
    manager_id INT,
    budget INT,
    location VARCHAR(100)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255),
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INT,
    budget_allocated INT,
    owner_id INT,
    is_active BOOLEAN DEFAULT TRUE,
    internal_code VARCHAR(50)
);

CREATE TABLE project_metadata (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    tags TEXT[],
    last_modified_by VARCHAR(100),
    audit_log TEXT,
    encryption_key_id VARCHAR(50)
);

CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    employee_id INT REFERENCES employees(id),
    role_name VARCHAR(50),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    task_name VARCHAR(255),
    assigned_to INT REFERENCES employees(id),
    due_date DATE,
    completed BOOLEAN DEFAULT FALSE,
    estimated_hours INT,
    actual_hours INT,
    complexity_level INT
);

CREATE USER service_user_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER read_only_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO service_user_app;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO service_user_app;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO read_only_analyst;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN employment_type VARCHAR(20);
ALTER TABLE projects ADD COLUMN version_number INT DEFAULT 1;
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE projects ADD COLUMN risk_score INT;
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN regional_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN head_count_limit INT;

INSERT INTO organization_structure (name) VALUES ('Headquarters');
INSERT INTO organization_structure (name) VALUES ('Operations');
INSERT INTO organization_structure (name) VALUES ('Development');
INSERT INTO organization_structure (name) VALUES ('Sales');
INSERT INTO organization_structure (name) VALUES ('Human Resources');
INSERT INTO organization_structure (name) VALUES ('Marketing');
INSERT INTO organization_structure (name) VALUES ('Finance');
INSERT INTO organization_structure (name) VALUES ('Legal');
INSERT INTO organization_structure (name) VALUES ('IT Support');
INSERT INTO organization_structure (name) VALUES ('Infrastructure');

INSERT INTO departments (dept_name, budget, location) VALUES ('Software Engineering', 500000, 'Building A');
INSERT INTO departments (dept_name, budget, location) VALUES ('Data Science', 300000, 'Building B');
INSERT INTO departments (dept_name, budget, location) VALUES ('Product Management', 250000, 'Building A');
INSERT INTO departments (dept_name, budget, location) VALUES ('Cloud Operations', 450000, 'Building C');
INSERT INTO departments (dept_name, budget, location) VALUES ('Client Services', 150000, 'Building D');
INSERT INTO departments (dept_name, budget, location) VALUES ('Security', 600000, 'Building A');
INSERT INTO departments (dept_name, budget, location) VALUES ('Business Intelligence', 200000, 'Building B');
INSERT INTO departments (dept_name, budget, location) VALUES ('Quality Assurance', 180000, 'Building C');
INSERT INTO departments (dept_name, budget, location) VALUES ('Design', 120000, 'Building A');
INSERT INTO departments (dept_name, budget, location) VALUES ('Research', 400000, 'Building B');

INSERT INTO employees (first_name, last_name, email, salary) VALUES ('John', 'Doe', 'john.doe@corp.com', 85000);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 92000);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Alice', 'Johnson', 'alice.j@corp.com', 78000);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Bob', 'Brown', 'bob.b@corp.com', 95000);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Charlie', 'Davis', 'charlie.d@corp.com', 72000);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Diana', 'Evans', 'diana.e@corp.com', 88000);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Evan', 'Foster', 'evan.f@corp.com', 81000);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Fiona', 'Garcia', 'fiona.g@corp.com', 99000);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('George', 'Harris', 'george.h@corp.com', 75000);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Hannah', 'Irwin', 'hannah.i@corp.com', 83000);

INSERT INTO projects (title, status, priority, budget_allocated) VALUES ('Migration Alpha', 'In Progress', 1, 50000);
INSERT INTO projects (title, status, priority, budget_allocated) VALUES ('Migration Beta', 'Planning', 2, 75000);
INSERT INTO projects (title, status, priority, budget_allocated) VALUES ('Legacy Cleanup', 'Paused', 3, 20000);
INSERT INTO projects (title, status, priority, budget_allocated) VALUES ('App Refactoring', 'In Progress', 1, 100000);
INSERT INTO projects (title, status, priority, budget_allocated) VALUES ('Security Audit', 'Active', 1, 30000);
INSERT INTO projects (title, status, priority, budget_allocated) VALUES ('Database Optimization', 'Planning', 2, 40000);
INSERT INTO projects (title, status, priority, budget_allocated) VALUES ('Frontend Redesign', 'In Progress', 3, 60000);
INSERT INTO projects (title, status, priority, budget_allocated) VALUES ('Cloud Integration', 'Active', 1, 120000);
INSERT INTO projects (title, status, priority, budget_allocated) VALUES ('Reporting Dashboard', 'Planning', 2, 35000);
INSERT INTO projects (title, status, priority, budget_allocated) VALUES ('API Gateway Upgrade', 'Active', 1, 55000);

INSERT INTO project_tasks (project_id, task_name, estimated_hours, actual_hours, complexity_level) VALUES (1, 'Schema Design', 20, 15, 3);
INSERT INTO project_tasks (project_id, task_name, estimated_hours, actual_hours, complexity_level) VALUES (1, 'Data Migration', 40, 45, 5);
INSERT INTO project_tasks (project_id, task_name, estimated_hours, actual_hours, complexity_level) VALUES (2, 'Requirements Gathering', 30, 25, 2);
INSERT INTO project_tasks (project_id, task_name, estimated_hours, actual_hours, complexity_level) VALUES (2, 'Architecture Review', 20, 20, 4);
INSERT INTO project_tasks (project_id, task_name, estimated_hours, actual_hours, complexity_level) VALUES (3, 'Log Parsing', 10, 10, 1);
INSERT INTO project_tasks (project_id, task_name, estimated_hours, actual_hours, complexity_level) VALUES (4, 'Module Extraction', 50, 60, 5);
INSERT INTO project_tasks (project_id, task_name, estimated_hours, actual_hours, complexity_level) VALUES (5, 'Vulnerability Scan', 15, 10, 3);
INSERT INTO project_tasks (project_id, task_name, estimated_hours, actual_hours, complexity_level) VALUES (6, 'Index Optimization', 25, 25, 4);
INSERT INTO project_tasks (project_id, task_name, estimated_hours, actual_hours, complexity_level) VALUES (7, 'Wireframe Mockups', 40, 35, 2);
INSERT INTO project_tasks (project_id, task_name, estimated_hours, actual_hours, complexity_level) VALUES (8, 'Network Config', 60, 55, 5);