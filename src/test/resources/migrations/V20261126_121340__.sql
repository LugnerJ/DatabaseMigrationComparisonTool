DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS application_user;
DROP USER IF EXISTS reporting_user;

CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    salary_grade INTEGER,
    job_title VARCHAR(100),
    ssn_hash VARCHAR(64)
);

CREATE TABLE employee_profiles (
    id SERIAL PRIMARY KEY,
    employee_id INTEGER UNIQUE REFERENCES employees(id),
    bio TEXT,
    emergency_contact_name VARCHAR(255),
    emergency_contact_phone VARCHAR(50),
    preferred_language VARCHAR(10),
    linkedin_url VARCHAR(500),
    github_url VARCHAR(500),
    skills TEXT[],
    years_of_experience INTEGER
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    priority INTEGER DEFAULT 1,
    status VARCHAR(50) DEFAULT 'todo',
    due_date TIMESTAMP,
    estimated_hours INTEGER,
    completed_at TIMESTAMP
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(id),
    task_id INTEGER REFERENCES project_tasks(id),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    role_description VARCHAR(255)
);

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employee_profiles TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO application_user;

GRANT SELECT ON departments TO reporting_user;
GRANT SELECT ON employees TO reporting_user;
GRANT SELECT ON employee_profiles TO reporting_user;
GRANT SELECT ON project_tasks TO reporting_user;
GRANT SELECT ON project_assignments TO reporting_user;

INSERT INTO departments (name, office_location, budget) VALUES ('Engineering', 'New York', 500000.00);
INSERT INTO departments (name, office_location, budget) VALUES ('Marketing', 'San Francisco', 250000.00);
INSERT INTO departments (name, office_location, budget) VALUES ('Human Resources', 'Chicago', 150000.00);
INSERT INTO departments (name, office_location, budget) VALUES ('Sales', 'Austin', 300000.00);
INSERT INTO departments (name, office_location, budget) VALUES ('Operations', 'Seattle', 400000.00);

INSERT INTO employees (first_name, last_name, email, department_id, hire_date, job_title) VALUES ('John', 'Doe', 'john.doe@example.com', 1, '2020-01-15', 'Software Engineer');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, job_title) VALUES ('Jane', 'Smith', 'jane.smith@example.com', 2, '2021-03-22', 'Marketing Manager');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, job_title) VALUES ('Alice', 'Johnson', 'alice.j@example.com', 1, '2019-11-05', 'Senior Dev');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, job_title) VALUES ('Bob', 'Brown', 'bob.b@example.com', 3, '2022-06-10', 'HR Specialist');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, job_title) VALUES ('Charlie', 'Davis', 'charlie.d@example.com', 4, '2023-01-08', 'Sales Rep');

INSERT INTO project_tasks (title, description, priority, status) VALUES ('Database Migration', 'Migrate production data', 1, 'in-progress');
INSERT INTO project_tasks (title, description, priority, status) VALUES ('Website Redesign', 'Update landing page', 2, 'todo');
INSERT INTO project_tasks (title, description, priority, status) VALUES ('Security Audit', 'Fix vulnerabilities', 1, 'todo');
INSERT INTO project_tasks (title, description, priority, status) VALUES ('Q3 Reporting', 'Prepare Q3 results', 3, 'done');
INSERT INTO project_tasks (title, description, priority, status) VALUES ('Team Outing', 'Plan social event', 4, 'todo');

INSERT INTO project_assignments (employee_id, task_id, role_description) VALUES (1, 1, 'Lead Developer');
INSERT INTO project_assignments (employee_id, task_id, role_description) VALUES (3, 1, 'Support Developer');
INSERT INTO project_assignments (employee_id, task_id, role_description) VALUES (2, 2, 'Project Manager');
INSERT INTO project_assignments (employee_id, task_id, role_description) VALUES (4, 5, 'Organizer');
INSERT INTO project_assignments (employee_id, task_id, role_description) VALUES (5, 4, 'Data Collector');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN cost_estimate NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN is_urgent BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER;
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE employees ADD COLUMN bonus_percentage NUMERIC(5, 2);
ALTER TABLE project_tasks ADD COLUMN category VARCHAR(50);
ALTER TABLE departments ADD COLUMN department_head_id INTEGER;
ALTER TABLE employee_profiles ADD COLUMN personal_email VARCHAR(255);
ALTER TABLE employee_profiles ADD COLUMN home_address TEXT;
ALTER TABLE employee_profiles ADD COLUMN date_of_birth DATE;
ALTER TABLE employee_profiles ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE employee_profiles ADD COLUMN nationality VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN performance_rating INTEGER;
ALTER TABLE project_assignments ADD COLUMN feedback TEXT;
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE project_tasks ADD COLUMN reference_url VARCHAR(500);