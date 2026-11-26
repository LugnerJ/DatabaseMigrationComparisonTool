DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS project_metadata;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS service_app;
DROP USER IF EXISTS audit_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget_allocation NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE DEFAULT CURRENT_DATE,
    is_active BOOLEAN DEFAULT TRUE,
    access_level INTEGER DEFAULT 1
);

CREATE TABLE employee_profiles (
    id SERIAL PRIMARY KEY,
    employee_id INTEGER UNIQUE REFERENCES employees(id),
    bio TEXT,
    skills TEXT[],
    emergency_contact_phone VARCHAR(50),
    profile_picture_url VARCHAR(500)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    project_code VARCHAR(50) UNIQUE NOT NULL,
    title VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_metadata (
    id SERIAL PRIMARY KEY,
    project_id INTEGER UNIQUE REFERENCES projects(id),
    confidentiality_level INTEGER,
    tags TEXT[],
    last_accessed_by VARCHAR(100)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name VARCHAR(255) NOT NULL,
    description TEXT,
    priority INTEGER DEFAULT 1,
    due_date TIMESTAMP WITH TIME ZONE
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(id),
    project_id INTEGER REFERENCES projects(id),
    role_description VARCHAR(255),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER audit_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO service_app;
GRANT SELECT, INSERT, UPDATE ON employees TO service_app;
GRANT SELECT, INSERT, UPDATE ON employee_profiles TO service_app;
GRANT SELECT, INSERT, UPDATE ON projects TO service_app;
GRANT SELECT, INSERT, UPDATE ON project_metadata TO service_app;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO service_app;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO service_app;

GRANT SELECT ON departments TO audit_user;
GRANT SELECT ON employees TO audit_user;
GRANT SELECT ON employee_profiles TO audit_user;
GRANT SELECT ON projects TO audit_user;
GRANT SELECT ON project_metadata TO audit_user;
GRANT SELECT ON project_tasks TO audit_user;
GRANT SELECT ON project_assignments TO audit_user;

INSERT INTO departments (name, office_location, budget_allocation) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, office_location, budget_allocation) VALUES ('Human Resources', 'Building B', 150000.00);
INSERT INTO departments (name, office_location, budget_allocation) VALUES ('Marketing', 'Building C', 250000.00);

INSERT INTO employees (first_name, last_name, email, department_id) VALUES ('John', 'Doe', 'john.doe@corp.com', 1);
INSERT INTO employees (first_name, last_name, email, department_id) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 1);
INSERT INTO employees (first_name, last_name, email, department_id) VALUES ('Alice', 'Brown', 'alice.brown@corp.com', 2);

INSERT INTO projects (project_code, title, start_date) VALUES ('PRJ-001', 'Cloud Migration', '2023-01-01');
INSERT INTO projects (project_code, title, start_date) VALUES ('PRJ-002', 'Internal Portal Update', '2023-06-01');

INSERT INTO project_metadata (project_id, confidentiality_level, tags) VALUES (1, 3, ARRAY['cloud', 'infrastructure', 'critical']);
INSERT INTO project_metadata (project_id, confidentiality_level, tags) VALUES (2, 2, ARRAY['web', 'internal']);

INSERT INTO project_tasks (project_id, task_name, description, priority) VALUES (1, 'Setup VPC', 'Configure private networks', 1);
INSERT INTO project_tasks (project_id, task_name, description, priority) VALUES (1, 'Migration Script', 'Develop data migration logic', 1);
INSERT INTO project_tasks (project_id, task_name, description, priority) VALUES (2, 'UI Refactor', 'Improve dashboard accessibility', 2);

INSERT INTO project_assignments (employee_id, project_id, role_description) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_assignments (employee_id, project_id, role_description) VALUES (2, 1, 'Cloud Engineer');
INSERT INTO project_assignments (employee_id, project_id, role_description) VALUES (3, 2, 'Project Manager');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_extension VARCHAR(10);
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE projects ADD COLUMN priority_rank INTEGER;
ALTER TABLE departments ADD COLUMN department_head_name VARCHAR(255);
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE employee_profiles ADD COLUMN date_of_birth DATE;
ALTER TABLE employee_profiles ADD COLUMN emergency_contact_name VARCHAR(255)