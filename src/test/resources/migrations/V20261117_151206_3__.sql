DROP TABLE IF EXISTS users_profiles;
DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP ROLE IF EXISTS analyst_user;
DROP ROLE IF EXISTS developer_user;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50)
);
CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(id),
    project_id INTEGER REFERENCES projects(id),
    role_description TEXT,
    assignment_date DATE
);
CREATE TABLE users_profiles (
    user_id INTEGER PRIMARY KEY REFERENCES employees(id),
    bio TEXT,
    theme_preference VARCHAR(50),
    notification_enabled BOOLEAN DEFAULT TRUE
);
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE developer_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;
GRANT SELECT, INSERT, UPDATE ON projects TO developer_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO developer_user;
INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000.00, 'Building A');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 250000.00, 'Building B');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date) VALUES ('Alice', 'Smith', 'alice@company.com', 1, '2022-01-15');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date) VALUES ('Bob', 'Johnson', 'bob@company.com', 1, '2022-03-22');
INSERT INTO projects (title, start_date, end_date, status) VALUES ('Cloud Migration', '2023-01-01', '2023-12-31', 'In Progress');
INSERT INTO projects (title, start_date, end_date, status) VALUES ('Mobile App', '2023-06-01', '2024-06-01', 'Planned');
INSERT INTO project_assignments (employee_id, project_id, role_description, assignment_date) VALUES (1, 1, 'Lead Architect', '2023-01-05');
INSERT INTO project_assignments (employee_id, project_id, role_description, assignment_date) VALUES (2, 1, 'Backend Dev', '2023-01-10');
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN manager_id INTEGER REFERENCES employees(id);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN hours_allocated INTEGER;
ALTER TABLE project_assignments ADD COLUMN phase VARCHAR(50);
ALTER TABLE users_profiles ADD COLUMN last_login_ip VARCHAR(45);
ALTER TABLE users_profiles ADD COLUMN security_level INTEGER DEFAULT 1;
INSERT INTO departments (name, budget, location, internal_code) VALUES ('HR', 100000.00, 'Building C', 'HR01');
INSERT INTO departments (name, budget, location, internal_code) VALUES ('Finance', 300000.00, 'Building C', 'FN01');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, middle_name) VALUES ('Charlie', 'Brown', 'charlie@company.com', 2, '2023-02-10', 'None');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, middle_name) VALUES ('Diana', 'Prince', 'diana@company.com', 3, '2023-04-05', 'The');
INSERT INTO projects (title, start_date, end_date, status, priority) VALUES ('Q3 Audit', '2023-07-01', '2023-09-30', 'Planned', 2);
INSERT INTO projects (title, start_date, end_date, status, priority) VALUES ('Salary Review', '2023-10-01', '2023-11-01', 'Planned', 3);
INSERT INTO project_assignments (employee_id, project_id, role_description, assignment_date, hours_allocated) VALUES (3, 2, 'Design Lead', '2023-06-15', 120);
INSERT INTO project_assignments (employee_id, project_id, role_description, assignment_date, hours_allocated) VALUES (4, 3, 'Analyst', '2023-07-10', 80);
INSERT INTO users_profiles (user_id, bio, theme_preference, notification_enabled) VALUES (1, 'Senior dev with 10 years experience', 'Dark', TRUE);
INSERT INTO users_profiles (user_id, bio, theme_preference, notification_enabled) VALUES (2, 'Love cloud technologies', 'Light', FALSE);
INSERT INTO users_profiles (user_id, bio, theme_preference, notification_enabled) VALUES (3, 'Creative mind', 'Dark', TRUE);
INSERT INTO users_profiles (user_id, bio, theme_preference, notification_enabled) VALUES (4, 'Efficiency expert', 'Dark', TRUE);
UPDATE employees SET phone_number = '555-0101' WHERE id = 1;
UPDATE employees SET phone_number = '555-0102' WHERE id = 2;
UPDATE employees SET phone_number = '555-0103' WHERE id = 3;
UPDATE employees SET phone_number = '555-0104' WHERE id = 4;
UPDATE projects SET manager_id = 1 WHERE id = 1;
UPDATE projects SET manager_id = 2 WHERE id = 2;
UPDATE projects SET manager_id = 4 WHERE id = 3;
UPDATE departments SET is_active = FALSE WHERE name = 'Marketing';
UPDATE users_profiles SET security_level = 5 WHERE user_id = 1;
UPDATE users_profiles SET security_level = 2 WHERE user_id = 2;
UPDATE users_profiles SET security_level = 2 WHERE user_id = 3;
UPDATE users_profiles SET security_level = 3 WHERE user_id = 4;
ALTER TABLE employees RENAME COLUMN middle_name TO second_name;
ALTER TABLE projects RENAME COLUMN priority TO project_priority;
ALTER TABLE projects RENAME COLUMN status TO project_status;
ALTER TABLE departments RENAME COLUMN name TO dept_name;
ALTER TABLE departments RENAME COLUMN budget TO dept_budget;
ALTER TABLE project_assignments RENAME COLUMN role_description TO task_role;
ALTER TABLE project_assignments RENAME COLUMN assignment_date TO date_assigned;
ALTER TABLE users_profiles RENAME COLUMN bio TO profile_bio;
ALTER TABLE users_profiles RENAME COLUMN theme_preference TO ui_theme;
ALTER TABLE users_profiles RENAME COLUMN notification_enabled TO alerts_active;
SELECT * FROM employees WHERE hire_date > '2022-01-01';
SELECT * FROM projects WHERE project_priority > 1;
SELECT * FROM departments WHERE dept_budget > 200000;
SELECT * FROM project_assignments WHERE hours_allocated > 50;
SELECT * FROM users_profiles WHERE security_level >= 3;
SELECT * FROM employees WHERE department_id = 1;
SELECT * FROM projects WHERE manager_id IS NOT NULL;
SELECT * FROM departments WHERE is_active = TRUE;
SELECT * FROM project_assignments WHERE phase IS NULL;
SELECT * FROM users_profiles WHERE alerts_active = TRUE;
SELECT dept_name, dept_budget FROM departments ORDER BY dept_budget DESC;
SELECT first_name, last_name, email FROM employees ORDER BY last_name ASC;
SELECT title, project_status FROM projects WHERE project_status = 'Planned';
SELECT * FROM employees LIMIT 10;
SELECT * FROM projects LIMIT 10;
SELECT * FROM departments LIMIT 10;
SELECT * FROM project_assignments LIMIT 10;
SELECT * FROM users_profiles LIMIT 10;
SELECT count(*) FROM employees;
SELECT count(*) FROM projects;
SELECT count(*) FROM departments;
SELECT count(*) FROM project_assignments;
SELECT count(*) FROM users_profiles;
SELECT sum(dept_budget) FROM departments;
SELECT avg(hours_allocated) FROM project_assignments;
SELECT max(security_level) FROM users_profiles;
SELECT min(hire_date) FROM employees;
SELECT count(id) FROM employees WHERE is_active = TRUE;