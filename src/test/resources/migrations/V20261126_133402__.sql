DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS company_departments;
DROP TABLE IF EXISTS companies;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS users;
DROP ROLE IF EXISTS app_admin;
DROP ROLE IF EXISTS app_user;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    password_hash VARCHAR(255) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE,
    failed_attempts INTEGER DEFAULT 0,
    locked_until TIMESTAMP WITH TIME ZONE
);

CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL REFERENCES users(user_id),
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    bio TEXT,
    avatar_url VARCHAR(255),
    birth_date DATE,
    phone_number VARCHAR(20),
    address VARCHAR(200),
    postal_code VARCHAR(20),
    city VARCHAR(50),
    country VARCHAR(50)
);

CREATE TABLE companies (
    company_id SERIAL PRIMARY KEY,
    company_name VARCHAR(100) NOT NULL,
    registration_number VARCHAR(50) UNIQUE,
    tax_id VARCHAR(50),
    website VARCHAR(255),
    contact_email VARCHAR(100),
    founded_date DATE,
    industry VARCHAR(100),
    is_verified BOOLEAN DEFAULT FALSE
);

CREATE TABLE company_departments (
    department_id SERIAL PRIMARY KEY,
    company_id INTEGER NOT NULL REFERENCES companies(company_id),
    department_name VARCHAR(100) NOT NULL,
    manager_id INTEGER REFERENCES users(user_id),
    budget NUMERIC(15, 2),
    location_code VARCHAR(10),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    department_id INTEGER NOT NULL REFERENCES company_departments(department_id),
    project_name VARCHAR(100) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(20),
    priority INTEGER,
    allocated_hours INTEGER
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    user_id INTEGER NOT NULL REFERENCES users(user_id),
    role VARCHAR(50),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_lead BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    assigned_user_id INTEGER REFERENCES users(user_id),
    title VARCHAR(150) NOT NULL,
    description TEXT,
    due_date TIMESTAMP WITH TIME ZONE,
    status VARCHAR(20),
    difficulty_level INTEGER,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE ROLE app_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_user;

INSERT INTO users (username, password_hash, email) VALUES ('admin_user', 'hash_value_1', 'admin@example.com');
INSERT INTO users (username, password_hash, email) VALUES ('standard_user', 'hash_value_2', 'user@example.com');
INSERT INTO companies (company_name, registration_number) VALUES ('Tech Corp', 'REG12345');
INSERT INTO company_departments (company_id, department_name) VALUES (1, 'Engineering');
INSERT INTO projects (department_id, project_name) VALUES (1, 'Cloud Migration');
INSERT INTO project_tasks (project_id, title) VALUES (1, 'Database Schema Design');
INSERT INTO user_profiles (user_id, first_name) VALUES (1, 'John');
INSERT INTO project_members (project_id, user_id) VALUES (1, 1);

UPDATE users SET last_login = CURRENT_TIMESTAMP WHERE username = 'admin_user';
UPDATE projects SET status = 'IN_PROGRESS' WHERE project_name = 'Cloud Migration';
UPDATE company_departments SET budget = 50000.00 WHERE department_name = 'Engineering';
UPDATE project_tasks SET status = 'PENDING' WHERE title = 'Database Schema Design';
UPDATE user_profiles SET bio = 'Senior Systems Architect' WHERE first_name = 'John';
UPDATE companies SET is_verified = TRUE WHERE company_name = 'Tech Corp';
UPDATE users SET failed_attempts = 0 WHERE username = 'standard_user';

INSERT INTO project_tasks (project_id, title, status, estimated_hours) VALUES (1, 'API Integration', 'NEW', 40);
INSERT INTO project_tasks (project_id, title, status, estimated_hours) VALUES (1, 'Frontend Setup', 'NEW', 20);
INSERT INTO projects (department_id, project_name, status) VALUES (1, 'UI Redesign', 'PLANNING');
INSERT INTO company_departments (company_id, department_name, budget) VALUES (1, 'Marketing', 25000.00);
INSERT INTO users (username, password_hash, email) VALUES ('dev_one', 'hash_3', 'dev1@example.com');
INSERT INTO users (username, password_hash, email) VALUES ('dev_two', 'hash_4', 'dev2@example.com');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 2, 'Developer');
INSERT INTO user_profiles (user_id, first_name, city) VALUES (2, 'Jane', 'New York');
INSERT INTO user_profiles (user_id, first_name, city) VALUES (3, 'Alice', 'London');
INSERT INTO user_profiles (user_id, first_name, city) VALUES (4, 'Bob', 'Berlin');
INSERT INTO company_departments (company_id, department_name) VALUES (1, 'HR');
INSERT INTO projects (department_id, project_name) VALUES (1, 'Office Refurbish');
INSERT INTO project_tasks (project_id, title) VALUES (2, 'Paint Walls');
INSERT INTO project_tasks (project_id, title) VALUES (2, 'Install Furniture');
INSERT INTO projects (department_id, project_name) VALUES (1, 'Annual Review');
INSERT INTO project_tasks (project_id, title) VALUES (3, 'Employee Feedback');
INSERT INTO project_tasks (project_id, title) VALUES (3, 'Salary Benchmarking');
INSERT INTO companies (company_name, industry) VALUES ('Consulting Firm', 'Legal');
INSERT INTO company_departments (company_id, department_name) VALUES (2, 'Legal Services');
INSERT INTO users (username, password_hash, email) VALUES ('legal_lead', 'hash_5', 'legal@example.com');
INSERT INTO user_profiles (user_id, first_name) VALUES (5, 'Charlie');
INSERT INTO projects (department_id, project_name) VALUES (2, 'Compliance Audit');
INSERT INTO project_tasks (project_id, title) VALUES (4, 'Verify Docs');
INSERT INTO project_tasks (project_id, title) VALUES (4, 'Check Contracts');
INSERT INTO project_tasks (project_id, title) VALUES (4, 'Finalize Report');
INSERT INTO project_tasks (project_id, title) VALUES (1, 'Documentation');
INSERT INTO project_tasks (project_id, title) VALUES (1, 'Code Review');
INSERT INTO project_tasks (project_id, title) VALUES (1, 'Refactoring');
INSERT INTO project_tasks (project_id, title) VALUES (1, 'Unit Testing');
INSERT INTO project_tasks (project_id, title) VALUES (2, 'Lighting Fixes');
INSERT INTO project_tasks (project_id, title) VALUES (2, 'Cabling');
INSERT INTO project_tasks (project_id, title) VALUES (3, 'Goal Setting');
INSERT INTO project_tasks (project_id, title) VALUES (3, 'Performance Metrics');
INSERT INTO project_tasks (project_id, title) VALUES (4, 'Risk Assessment');
INSERT INTO project_tasks (project_id, title) VALUES (4, 'Audit Summary');
INSERT INTO projects (department_id, project_name) VALUES (1, 'Security Hardening');
INSERT INTO project_tasks (project_id, title) VALUES (5, 'Firewall Rules');
INSERT INTO project_tasks (project_id, title) VALUES (5, 'Log Rotation');
INSERT INTO project_tasks (project_id, title) VALUES (5, 'Access Control');
INSERT INTO project_tasks (project_id, title) VALUES (5, 'Encryption');
INSERT INTO projects (department_id, project_name) VALUES (2, 'Client Onboarding');
INSERT INTO project_tasks (project_id, title) VALUES (6, 'Identity Proofing');
INSERT INTO project_tasks (project_id, title) VALUES (6, 'Data Entry');
INSERT INTO project_tasks (project_id, title) VALUES (6, 'Welcome Package');
INSERT INTO project_tasks (project_id, title) VALUES (6, 'Account Setup');
INSERT INTO projects (department_id, project_name) VALUES (3, 'Hiring Drive');
INSERT INTO project_tasks (project_id, title) VALUES (7, 'Screening');
INSERT INTO project_tasks (project_id, title) VALUES (7, 'Interviews');
INSERT INTO project_tasks (project_id, title) VALUES (7, 'Job Offers');
INSERT INTO project_tasks (project_id, title) VALUES (7, 'Contract Signing');
INSERT INTO projects (department_id, project_name) VALUES (3, 'Employee Event');
INSERT INTO project_tasks (project_id, title) VALUES (8, 'Venue Selection');
INSERT INTO project_tasks (project_id, title) VALUES (8, 'Catering');
INSERT INTO project_tasks (project_id, title) VALUES (8, 'Invitation');
INSERT INTO project_tasks (project_id, title) VALUES (8, 'Event Schedule');