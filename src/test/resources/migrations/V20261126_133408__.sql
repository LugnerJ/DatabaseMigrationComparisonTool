DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_details;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users_auth;
DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS report_viewer;

CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    dept_code VARCHAR(10) UNIQUE NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE users_auth (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    hashed_password VARCHAR(255) NOT NULL,
    email VARCHAR(150) UNIQUE NOT NULL,
    last_login TIMESTAMP,
    account_status VARCHAR(20) DEFAULT 'active'
);

CREATE TABLE employee_details (
    emp_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users_auth(user_id),
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    hire_date DATE,
    salary INTEGER,
    dept_id INTEGER REFERENCES departments(dept_id)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employee_details(emp_id),
    status VARCHAR(50)
);

CREATE TABLE project_milestones (
    milestone_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    milestone_name VARCHAR(100),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employee_details(emp_id),
    role_description TEXT,
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

ALTER TABLE departments ADD COLUMN description TEXT;
ALTER TABLE departments ADD COLUMN head_of_department_id INTEGER;
ALTER TABLE users_auth ADD COLUMN password_reset_token VARCHAR(100);
ALTER TABLE employee_details ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employee_details ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE projects ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_milestones ADD COLUMN progress_percentage INTEGER;
ALTER TABLE project_assignments ADD COLUMN is_primary_assignment BOOLEAN;

GRANT SELECT ON ALL TABLES IN SCHEMA public TO report_viewer;
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO migration_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON users_auth TO migration_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON employee_details TO migration_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO migration_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_milestones TO migration_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO migration_admin;

INSERT INTO departments (dept_name, dept_code, budget) VALUES ('Engineering', 'ENG', 500000);
INSERT INTO departments (dept_name, dept_code, budget) VALUES ('Human Resources', 'HR', 100000);
INSERT INTO departments (dept_name, dept_code, budget) VALUES ('Marketing', 'MKT', 250000);
INSERT INTO departments (dept_name, dept_code, budget) VALUES ('Sales', 'SLS', 300000);
INSERT INTO departments (dept_name, dept_code, budget) VALUES ('Finance', 'FIN', 200000);

INSERT INTO users_auth (username, hashed_password, email) VALUES ('admin_user', 'hash1', 'admin@corp.com');
INSERT INTO users_auth (username, hashed_password, email) VALUES ('viewer_user', 'hash2', 'viewer@corp.com');

INSERT INTO employee_details (user_id, first_name, last_name, hire_date, salary, dept_id) 
VALUES (1, 'John', 'Doe', '2023-01-15', 85000, 1);
INSERT INTO employee_details (user_id, first_name, last_name, hire_date, salary, dept_id) 
VALUES (2, 'Jane', 'Smith', '2023-02-20', 70000, 2);

INSERT INTO projects (project_name, start_date, end_date, manager_id, status, priority_level) 
VALUES ('Cloud Migration', '2024-01-01', '2024-12-31', 1, 'In Progress', 1);
INSERT INTO projects (project_name, start_date, end_date, manager_id, status, priority_level) 
VALUES ('Website Redesign', '2024-03-01', '2024-09-01', 2, 'Planning', 2);

INSERT INTO project_milestones (project_id, milestone_name, due_date, progress_percentage) 
VALUES (1, 'Architecture Review', '2024-03-31', 100);
INSERT INTO project_milestones (project_id, milestone_name, due_date, progress_percentage) 
VALUES (1, 'Data Migration', '2024-06-30', 50);

INSERT INTO project_assignments (project_id, emp_id, role_description, is_primary_assignment) 
VALUES (1, 1, 'Lead Architect', TRUE);
INSERT INTO project_assignments (project_id, emp_id, role_description, is_primary_assignment) 
VALUES (2, 2, 'Project Coordinator', TRUE);

ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'Pending';
ALTER TABLE employee_details ALTER COLUMN salary SET DEFAULT 0;
ALTER TABLE project_milestones ALTER COLUMN progress_percentage SET DEFAULT 0;
ALTER TABLE project_assignments ALTER COLUMN is_primary_assignment SET DEFAULT FALSE;

UPDATE departments SET description = 'Core engineering team' WHERE dept_code = 'ENG';
UPDATE departments SET description = 'Personnel and recruiting' WHERE dept_code = 'HR';
UPDATE departments SET description = 'Brand and advertising' WHERE dept_code = 'MKT';
UPDATE departments SET description = 'Revenue and account management' WHERE dept_code = 'SLS';
UPDATE departments SET description = 'Accounting and budgeting' WHERE dept_code = 'FIN';

UPDATE projects SET estimated_hours = 2000 WHERE project_id = 1;
UPDATE projects SET estimated_hours = 1200 WHERE project_id = 2;

UPDATE users_auth SET account_status = 'locked' WHERE username = 'viewer_user';
UPDATE employee_details SET phone_number = '555-0101' WHERE emp_id = 1;
UPDATE employee_details SET phone_number = '555-0102' WHERE emp_id = 2;

UPDATE project_milestones SET is_completed = TRUE WHERE milestone_id = 1;
UPDATE project_assignments SET role_description = 'Lead System Architect' WHERE assignment_id = 1;

ALTER TABLE departments ALTER COLUMN dept_name SET NOT NULL;
ALTER TABLE projects ALTER COLUMN project_name SET NOT NULL;
ALTER TABLE users_auth ALTER COLUMN email SET NOT NULL;
ALTER TABLE employee_details ALTER COLUMN hire_date SET NOT NULL;