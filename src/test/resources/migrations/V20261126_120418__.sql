DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS company_locations;
DROP ROLE IF EXISTS analyst_user;
DROP ROLE IF EXISTS dev_user;

CREATE TABLE company_locations (
    location_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    address TEXT,
    country VARCHAR(100),
    latitude NUMERIC(10, 7),
    longitude NUMERIC(10, 7),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    location_id INTEGER REFERENCES company_locations(location_id),
    department_name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    meta_data TEXT
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary NUMERIC(15, 2),
    role_level INTEGER
);

CREATE TABLE employee_profiles (
    profile_id SERIAL PRIMARY KEY,
    employee_id INTEGER UNIQUE REFERENCES employees(employee_id),
    biography TEXT,
    skills TEXT[],
    emergency_contact_name VARCHAR(255),
    emergency_contact_phone VARCHAR(50),
    last_login TIMESTAMP
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    priority INTEGER DEFAULT 1,
    status VARCHAR(50) DEFAULT 'planned'
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    estimated_hours INTEGER,
    completed BOOLEAN DEFAULT FALSE,
    task_notes TEXT
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    assignment_role VARCHAR(100),
    assigned_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER dev_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON company_locations TO analyst_user;
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON employee_profiles TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;

GRANT ALL PRIVILEGES ON company_locations TO dev_user;
GRANT ALL PRIVILEGES ON departments TO dev_user;
GRANT ALL PRIVILEGES ON employees TO dev_user;
GRANT ALL PRIVILEGES ON employee_profiles TO dev_user;
GRANT ALL PRIVILEGES ON projects TO dev_user;
GRANT ALL PRIVILEGES ON project_tasks TO dev_user;
GRANT ALL PRIVILEGES ON project_assignments TO dev_user;

INSERT INTO company_locations (name, address, country) VALUES ('HQ', '123 Tech Lane', 'USA');
INSERT INTO departments (location_id, department_name, budget) VALUES (1, 'Engineering', 500000.00);
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary) VALUES (1, 'John', 'Doe', 'jdoe@example.com', '2023-01-01', 95000.00);
INSERT INTO projects (project_name, description) VALUES ('Cloud Migration', 'Migrating legacy systems to PostgreSQL 16');
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Setup Database', 20);
INSERT INTO project_assignments (project_id, employee_id, assignment_role) VALUES (1, 1, 'Lead Architect');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN owner_id INTEGER;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE employee_profiles ADD COLUMN internal_rating INTEGER;
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE company_locations ADD COLUMN timezone VARCHAR(50);
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE employees ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN status_update VARCHAR(255);
ALTER TABLE projects ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN deadline DATE;
ALTER TABLE company_locations ADD COLUMN postal_code VARCHAR(20);
ALTER TABLE employee_profiles ADD COLUMN preferred_language VARCHAR(20);
ALTER TABLE projects ADD COLUMN last_reviewed_date DATE;
ALTER TABLE employees ADD COLUMN nationality VARCHAR(100);
ALTER TABLE departments ADD COLUMN building_number VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN resource_requirements TEXT;
ALTER TABLE company_locations ADD COLUMN facility_manager VARCHAR(100);
ALTER TABLE projects ADD COLUMN budget_approved_by VARCHAR(100);