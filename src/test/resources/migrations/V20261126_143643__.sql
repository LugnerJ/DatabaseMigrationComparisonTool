DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS developer_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    salary NUMERIC(12, 2),
    department_id INTEGER,
    joined_date DATE,
    active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(500) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    department_id INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER,
    employee_id INTEGER,
    role VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER,
    assigned_to INTEGER,
    title VARCHAR(255),
    status VARCHAR(50),
    priority INTEGER,
    due_date TIMESTAMP,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    description TEXT,
    is_completed BOOLEAN DEFAULT FALSE,
    is_urgent BOOLEAN DEFAULT FALSE,
    milestone_name VARCHAR(100)
);

CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager_user;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT, UPDATE ON employees TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, UPDATE ON project_tasks TO developer_user;

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'New York', 500000.00);
INSERT INTO departments (name, location, budget) VALUES ('Human Resources', 'London', 150000.00);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'Paris', 250000.00);

INSERT INTO employees (first_name, last_name, email, salary, department_id, joined_date) VALUES ('John', 'Doe', 'john.doe@corp.com', 85000.00, 1, '2020-01-15');
INSERT INTO employees (first_name, last_name, email, salary, department_id, joined_date) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 92000.00, 1, '2019-03-22');
INSERT INTO employees (first_name, last_name, email, salary, department_id, joined_date) VALUES ('Alice', 'Brown', 'alice.brown@corp.com', 75000.00, 2, '2021-06-10');

INSERT INTO projects (title, description, start_date, department_id) VALUES ('Cloud Migration', 'Migrate on-prem servers to cloud', '2023-01-01', 1);
INSERT INTO projects (title, description, start_date, department_id) VALUES ('Brand Refresh', 'Update corporate identity', '2023-02-15', 3);

INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 2, 'Senior Developer');

INSERT INTO project_tasks (project_id, assigned_to, title, status, priority, estimated_hours) VALUES (1, 1, 'Setup VPC', 'In Progress', 1, 40);
INSERT INTO project_tasks (project_id, assigned_to, title, status, priority, estimated_hours) VALUES (1, 2, 'Database Migration', 'Pending', 1, 80);
INSERT INTO project_tasks (project_id, assigned_to, title, status, priority, estimated_hours) VALUES (2, 3, 'Create Logo', 'Open', 2, 20);

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN labels VARCHAR(100);

-- Extended configuration for project_tasks
ALTER TABLE project_tasks ADD COLUMN created_by_user VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN modified_by_user VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN notes TEXT;
ALTER TABLE project_tasks ADD COLUMN dependencies VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN cost_center VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN compliance_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN visibility_scope VARCHAR(20);

-- Finalizing database schema structure consistency
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE projects ADD COLUMN sponsor_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN business_unit VARCHAR(100);
ALTER TABLE departments ADD COLUMN department_head_id INTEGER;
ALTER TABLE departments ADD COLUMN region_code VARCHAR(10);