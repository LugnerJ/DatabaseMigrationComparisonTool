DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS status_definitions;
DROP TABLE IF EXISTS priority_levels;
DROP TABLE IF EXISTS user_profiles;
DROP USER IF EXISTS service_account;
DROP USER IF EXISTS analyst_user;

CREATE USER service_account WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    location VARCHAR(200),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(150) UNIQUE,
    hire_date DATE,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE user_profiles (
    id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(id),
    bio TEXT,
    preferences TEXT,
    last_login TIMESTAMP
);

CREATE TABLE categories (
    id SERIAL PRIMARY KEY,
    label VARCHAR(50),
    description VARCHAR(255)
);

CREATE TABLE status_definitions (
    id SERIAL PRIMARY KEY,
    status_code VARCHAR(20),
    display_name VARCHAR(50)
);

CREATE TABLE priority_levels (
    id SERIAL PRIMARY KEY,
    level_rank INTEGER,
    level_name VARCHAR(20)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    category_id INTEGER REFERENCES categories(id),
    status_id INTEGER REFERENCES status_definitions(id),
    priority_id INTEGER REFERENCES priority_levels(id)
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_assigned VARCHAR(50),
    PRIMARY KEY (project_id, employee_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(250),
    description TEXT,
    assigned_to INTEGER REFERENCES employees(id),
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE audit_logs (
    id SERIAL PRIMARY KEY,
    event_type VARCHAR(50),
    table_name VARCHAR(50),
    record_id INTEGER,
    performed_by VARCHAR(50),
    action_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'Building B', 250000.00);
INSERT INTO departments (name, location, budget) VALUES ('Human Resources', 'Building C', 100000.00);
INSERT INTO departments (name, location, budget) VALUES ('Operations', 'Building A', 300000.00);
INSERT INTO departments (name, location, budget) VALUES ('Research', 'Building D', 750000.00);

INSERT INTO categories (label, description) VALUES ('Infrastructure', 'Internal systems maintenance');
INSERT INTO categories (label, description) VALUES ('Product', 'Customer facing features');
INSERT INTO categories (label, description) VALUES ('Security', 'Audit and compliance');

INSERT INTO status_definitions (status_code, display_name) VALUES ('OPEN', 'Project Initiated');
INSERT INTO status_definitions (status_code, display_name) VALUES ('IN_PROG', 'In Progress');
INSERT INTO status_definitions (status_code, display_name) VALUES ('CLOSED', 'Completed');

INSERT INTO priority_levels (level_rank, level_name) VALUES (1, 'Low');
INSERT INTO priority_levels (level_rank, level_name) VALUES (2, 'Medium');
INSERT INTO priority_levels (level_rank, level_name) VALUES (3, 'High');
INSERT INTO priority_levels (level_rank, level_name) VALUES (4, 'Critical');

GRANT SELECT, INSERT, UPDATE ON departments TO service_account;
GRANT SELECT, INSERT, UPDATE ON employees TO service_account;
GRANT SELECT, INSERT, UPDATE ON projects TO service_account;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO service_account;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_user;

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE audit_logs ADD COLUMN severity_level INTEGER;
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE user_profiles ADD COLUMN theme_setting VARCHAR(20);
ALTER TABLE categories ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE priority_levels ADD COLUMN color_code VARCHAR(7);
ALTER TABLE status_definitions ADD COLUMN is_default BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN archived_status BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE departments ADD COLUMN region_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN employment_type VARCHAR(20);
ALTER TABLE user_profiles ADD COLUMN language_code VARCHAR(5);
ALTER TABLE audit_logs ADD COLUMN source_ip VARCHAR(45);
ALTER TABLE project_tasks ADD COLUMN priority_score INTEGER;
ALTER TABLE projects ADD COLUMN owner_department INTEGER;
ALTER TABLE categories ADD COLUMN parent_id INTEGER;
ALTER TABLE departments ADD COLUMN is_corporate BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN termination_date DATE;