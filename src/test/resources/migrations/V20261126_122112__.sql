DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS office_locations;
DROP ROLE IF EXISTS analyst_user;
DROP ROLE IF EXISTS manager_user;

CREATE TABLE office_locations (
    location_id SERIAL PRIMARY KEY,
    location_code VARCHAR(10) UNIQUE NOT NULL,
    city VARCHAR(100) NOT NULL,
    country VARCHAR(100) NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    timezone VARCHAR(50) DEFAULT 'UTC',
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    dept_code VARCHAR(20) UNIQUE NOT NULL,
    location_id INTEGER REFERENCES office_locations(location_id),
    budget_limit NUMERIC(15, 2),
    head_of_dept VARCHAR(255),
    established_date DATE,
    contact_email VARCHAR(255)
);

CREATE TABLE employee_profiles (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE NOT NULL,
    is_full_time BOOLEAN DEFAULT TRUE,
    salary_grade INTEGER,
    emergency_contact_phone VARCHAR(50),
    social_security_hash VARCHAR(512),
    home_address TEXT,
    performance_rating INTEGER,
    termination_date DATE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    start_date DATE NOT NULL,
    end_date DATE,
    priority_level INTEGER DEFAULT 1,
    project_status VARCHAR(50) DEFAULT 'PLANNING',
    allocated_funds NUMERIC(15, 2),
    manager_id INTEGER REFERENCES employee_profiles(emp_id),
    notes TEXT,
    is_confidential BOOLEAN DEFAULT FALSE,
    external_client_name VARCHAR(255),
    internal_code VARCHAR(50)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES employee_profiles(emp_id),
    due_date TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    dependency_task_id INTEGER,
    priority_weight INTEGER,
    task_description TEXT,
    created_by_user VARCHAR(100),
    modified_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON office_locations TO analyst_user;
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employee_profiles TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;

GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_user;
GRANT SELECT ON office_locations TO manager_user;
GRANT SELECT ON departments TO manager_user;
GRANT SELECT ON employee_profiles TO manager_user;

ALTER TABLE projects ADD COLUMN project_tags VARCHAR(100)[];
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER;
ALTER TABLE projects ADD COLUMN audit_trail_id VARCHAR(100);
ALTER TABLE employee_profiles ADD COLUMN internal_rank VARCHAR(50);
ALTER TABLE employee_profiles ADD COLUMN access_level INTEGER;
ALTER TABLE employee_profiles ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE departments ADD COLUMN operational_cost NUMERIC(15, 2);
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE departments ADD COLUMN is_remote_enabled BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN quality_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN resource_group VARCHAR(50);
ALTER TABLE office_locations ADD COLUMN floor_count INTEGER;
ALTER TABLE office_locations ADD COLUMN facility_type VARCHAR(50);
ALTER TABLE office_locations ADD COLUMN requires_security_badge BOOLEAN;

INSERT INTO office_locations (location_code, city, country) VALUES ('LON-01', 'London', 'UK');
INSERT INTO office_locations (location_code, city, country) VALUES ('NYC-01', 'New York', 'USA');
INSERT INTO office_locations (location_code, city, country) VALUES ('BER-01', 'Berlin', 'Germany');
INSERT INTO departments (dept_name, dept_code, location_id) VALUES ('Engineering', 'ENG', 1);
INSERT INTO departments (dept_name, dept_code, location_id) VALUES ('Human Resources', 'HR', 2);
INSERT INTO departments (dept_name, dept_code, location_id) VALUES ('Finance', 'FIN', 3);
INSERT INTO employee_profiles (first_name, last_name, email, hire_date) VALUES ('John', 'Doe', 'j.doe@example.com', '2020-01-15');
INSERT INTO employee_profiles (first_name, last_name, email, hire_date) VALUES ('Jane', 'Smith', 'j.smith@example.com', '2021-03-22');
INSERT INTO projects (project_name, start_date, priority_level) VALUES ('Cloud Migration', '2023-01-01', 5);
INSERT INTO project_tasks (task_name, project_id, estimated_hours) VALUES ('Server Setup', 1, 40);
INSERT INTO project_tasks (task_name, project_id, estimated_hours) VALUES ('Database Migration', 1, 80);
INSERT INTO project_tasks (task_name, project_id, estimated_hours) VALUES ('Testing', 1, 20);
INSERT INTO project_tasks (task_name, project_id, estimated_hours) VALUES ('Documentation', 1, 10);
INSERT INTO project_tasks (task_name, project_id, estimated_hours) VALUES ('Security Audit', 1, 30);
INSERT INTO project_tasks (task_name, project_id, estimated_hours) VALUES ('Code Review', 1, 15);
INSERT INTO project_tasks (task_name, project_id, estimated_hours) VALUES ('Deployment', 1, 5);
INSERT INTO project_tasks (task_name, project_id, estimated_hours) VALUES ('User Training', 1, 25);
INSERT INTO project_tasks (task_name, project_id, estimated_hours) VALUES ('Hardware Procurement', 1, 50);
INSERT INTO project_tasks (task_name, project_id, estimated_hours) VALUES ('License Activation', 1, 2);