DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS locations;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS roles;
DROP USER IF EXISTS service_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE locations (
    location_id INT PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    country VARCHAR(100),
    latitude NUMERIC(10, 8),
    longitude NUMERIC(11, 8),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location_id INT REFERENCES locations(location_id),
    budget NUMERIC(15, 2),
    manager_id INT
);

CREATE TABLE roles (
    role_id INT PRIMARY KEY,
    role_name VARCHAR(50) NOT NULL,
    access_level INT,
    description TEXT
);

CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    role_id INT REFERENCES roles(role_id),
    dept_id INT REFERENCES departments(dept_id),
    hire_date DATE,
    salary NUMERIC(12, 2),
    is_full_time BOOLEAN DEFAULT TRUE
);

CREATE TABLE categories (
    cat_id INT PRIMARY KEY,
    category_name VARCHAR(100),
    priority_order INT
);

CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    title VARCHAR(200),
    start_date DATE,
    deadline DATE,
    dept_id INT REFERENCES departments(dept_id),
    status VARCHAR(50),
    budget_allocated NUMERIC(15, 2)
);

CREATE TABLE project_members (
    member_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    emp_id INT REFERENCES employees(emp_id),
    assignment_date DATE
);

CREATE TABLE project_tasks (
    task_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_name VARCHAR(255),
    assigned_emp_id INT REFERENCES employees(emp_id),
    cat_id INT REFERENCES categories(cat_id),
    due_date TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours NUMERIC(5, 2),
    actual_hours NUMERIC(5, 2),
    notes TEXT
);

CREATE USER service_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON locations TO service_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO service_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON roles TO service_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO service_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON categories TO service_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO service_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO service_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO service_manager;

GRANT SELECT ON locations TO data_analyst;
GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON roles TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON categories TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_members TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(200);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE employees ADD COLUMN bio TEXT;
ALTER TABLE employees ADD COLUMN social_security_hash VARCHAR(500);
ALTER TABLE employees ADD COLUMN internal_rank INT;
ALTER TABLE employees ADD COLUMN probation_end_date DATE;
ALTER TABLE employees ADD COLUMN remote_access_enabled BOOLEAN DEFAULT FALSE;

ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN project_manager_id INT;
ALTER TABLE projects ADD COLUMN objective TEXT;
ALTER TABLE projects ADD COLUMN kpi_metric_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN kpi_target_value NUMERIC(12, 2);
ALTER TABLE projects ADD COLUMN risk_assessment_score INT;
ALTER TABLE projects ADD COLUMN security_classification VARCHAR(50);
ALTER TABLE projects ADD COLUMN server_cluster_id INT;
ALTER TABLE projects ADD COLUMN deployment_region VARCHAR(100);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;

ALTER TABLE project_tasks ADD COLUMN priority_level INT;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INT;
ALTER TABLE project_tasks ADD COLUMN created_by_emp_id INT;
ALTER TABLE project_tasks ADD COLUMN approval_required BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN complexity_score INT;
ALTER TABLE project_tasks ADD COLUMN resource_cost_estimate NUMERIC(10, 2);
ALTER TABLE project_tasks ADD COLUMN feedback_summary TEXT;
ALTER TABLE project_tasks ADD COLUMN last_reviewed_at TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN retry_count INT DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN tags TEXT[];

INSERT INTO locations (location_id, name, country) VALUES (1, 'Headquarters', 'USA');
INSERT INTO locations (location_id, name, country) VALUES (2, 'European Branch', 'Germany');
INSERT INTO departments (dept_id, dept_name, location_id) VALUES (10, 'Engineering', 1);
INSERT INTO departments (dept_id, dept_name, location_id) VALUES (20, 'Human Resources', 1);
INSERT INTO roles (role_id, role_name, access_level) VALUES (1, 'Admin', 10);
INSERT INTO roles (role_id, role_name, access_level) VALUES (2, 'Developer', 5);
INSERT INTO categories (cat_id, category_name) VALUES (100, 'Feature Development');
INSERT INTO categories (cat_id, category_name) VALUES (101, 'Maintenance');