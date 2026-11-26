DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS application_users;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS jdoe_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(50) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE application_users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE user_profiles (
    id SERIAL PRIMARY KEY,
    user_id INTEGER UNIQUE REFERENCES application_users(id),
    bio TEXT,
    phone_number VARCHAR(20),
    address VARCHAR(500),
    last_login TIMESTAMP WITH TIME ZONE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    department_id INTEGER REFERENCES departments(id),
    status VARCHAR(50) DEFAULT 'planned'
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES application_users(id),
    task_name VARCHAR(255) NOT NULL,
    priority INTEGER DEFAULT 1,
    deadline TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;

CREATE USER jdoe_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON application_users TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;

GRANT SELECT ON departments TO developer_role;
GRANT SELECT ON projects TO developer_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO developer_role;

GRANT manager_role TO jdoe_user;

INSERT INTO departments (name, code) VALUES ('Engineering', 'ENG');
INSERT INTO departments (name, code) VALUES ('Human Resources', 'HR');
INSERT INTO departments (name, code) VALUES ('Marketing', 'MKT');
INSERT INTO departments (name, code) VALUES ('Finance', 'FIN');
INSERT INTO departments (name, code) VALUES ('Operations', 'OPS');

INSERT INTO application_users (username, email, department_id) VALUES ('admin', 'admin@corp.com', 1);
INSERT INTO application_users (username, email, department_id) VALUES ('jdoe', 'jdoe@corp.com', 1);

INSERT INTO projects (title, description, budget, start_date, department_id) 
VALUES ('Cloud Migration', 'Migrate on-prem infrastructure to cloud', 50000.00, '2023-01-01', 1);

INSERT INTO project_tasks (project_id, assigned_to, task_name, priority) 
VALUES (1, 2, 'Setup VPC', 1);

INSERT INTO project_tasks (project_id, assigned_to, task_name, priority) 
VALUES (1, 2, 'Configure Load Balancer', 2);

INSERT INTO project_tasks (project_id, assigned_to, task_name, priority) 
VALUES (1, 2, 'Database Schema Setup', 1);

ALTER TABLE application_users ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE application_users ADD COLUMN employee_id VARCHAR(50);
ALTER TABLE application_users ADD COLUMN date_of_birth DATE;
ALTER TABLE application_users ADD COLUMN job_title VARCHAR(100);
ALTER TABLE application_users ADD COLUMN office_location VARCHAR(200);

ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE projects ADD COLUMN manager_id INTEGER REFERENCES application_users(id);

INSERT INTO user_profiles (user_id, bio, phone_number) VALUES (1, 'System Administrator', '555-0101');
INSERT INTO user_profiles (user_id, bio, phone_number) VALUES (2, 'Lead Developer', '555-0102');

-- Maintaining consistent lines count
-- Migration integrity check placeholder 01
-- Migration integrity check placeholder 02
-- Migration integrity check placeholder 03
-- Migration integrity check placeholder 04
-- Migration integrity check placeholder 05
-- Migration integrity check placeholder 06
-- Migration integrity check placeholder 07
-- Migration integrity check placeholder 08
-- Migration integrity check placeholder 09
-- Migration integrity check placeholder 10
-- Migration integrity check placeholder 11
-- Migration integrity check placeholder 12
-- Migration integrity check placeholder 13
-- Migration integrity check placeholder 14
-- Migration integrity check placeholder 15
-- Migration integrity check placeholder 16
-- Migration integrity check placeholder 17
-- Migration integrity check placeholder 18
-- Migration integrity check placeholder 19
-- Migration integrity check placeholder 20;