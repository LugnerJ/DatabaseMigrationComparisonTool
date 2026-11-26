DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS junior_developer;
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER junior_developer WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(100),
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    manager_id INT
);
CREATE TABLE user_profiles (
    profile_id INT PRIMARY KEY,
    employee_id INT REFERENCES employees(employee_id),
    bio TEXT,
    skills TEXT[],
    last_login TIMESTAMP,
    theme_preference VARCHAR(50)
);
CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(200),
    start_date DATE,
    end_date DATE,
    dept_id INT REFERENCES departments(dept_id),
    priority INT,
    status VARCHAR(50)
);
CREATE TABLE project_tasks (
    task_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_description TEXT,
    estimated_hours INT,
    completed BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_assignments (
    assignment_id INT PRIMARY KEY,
    employee_id INT REFERENCES employees(employee_id),
    task_id INT REFERENCES project_tasks(task_id),
    assigned_date DATE,
    role_name VARCHAR(100)
);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary) VALUES (1, 'Alice', 'Smith', 'alice@company.com', '2020-01-15', 85000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary) VALUES (2, 'Bob', 'Jones', 'bob@company.com', '2021-03-22', 70000.00);
INSERT INTO departments (dept_id, dept_name, location, budget, manager_id) VALUES (10, 'Engineering', 'New York', 500000.00, 1);
INSERT INTO departments (dept_id, dept_name, location, budget, manager_id) VALUES (20, 'Design', 'San Francisco', 200000.00, 2);
INSERT INTO projects (project_id, project_name, start_date, end_date, dept_id, priority, status) VALUES (100, 'Cloud Migration', '2023-06-01', '2024-06-01', 10, 1, 'In Progress');
INSERT INTO projects (project_id, project_name, start_date, end_date, dept_id, priority, status) VALUES (101, 'UI Refresh', '2023-09-01', '2024-03-01', 20, 2, 'Planning');
INSERT INTO project_tasks (task_id, project_id, task_description, estimated_hours, completed) VALUES (500, 100, 'Setup Database Infrastructure', 40, FALSE);
INSERT INTO project_tasks (task_id, project_id, task_description, estimated_hours, completed) VALUES (501, 100, 'Data Migration Script', 80, FALSE);
INSERT INTO project_tasks (task_id, project_id, task_description, estimated_hours, completed) VALUES (502, 101, 'Refactor CSS Variables', 20, FALSE);
INSERT INTO project_assignments (assignment_id, employee_id, task_id, assigned_date, role_name) VALUES (1000, 1, 500, '2023-06-05', 'Lead Architect');
INSERT INTO project_assignments (assignment_id, employee_id, task_id, assigned_date, role_name) VALUES (1001, 2, 501, '2023-06-10', 'Developer');
INSERT INTO user_profiles (profile_id, employee_id, bio, skills, last_login, theme_preference) VALUES (1, 1, 'Experienced lead engineer', ARRAY['SQL', 'Java', 'Python'], CURRENT_TIMESTAMP, 'Dark');
INSERT INTO user_profiles (profile_id, employee_id, bio, skills, last_login, theme_preference) VALUES (2, 2, 'Creative UI enthusiast', ARRAY['CSS', 'JS'], CURRENT_TIMESTAMP, 'Light');
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;
GRANT SELECT ON employees TO junior_developer;
GRANT SELECT ON projects TO junior_developer;
GRANT SELECT ON project_tasks TO junior_developer;
GRANT SELECT ON project_assignments TO junior_developer;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN progress_percentage INT DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN hourly_rate NUMERIC(10, 2);
ALTER TABLE user_profiles ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE user_profiles ADD COLUMN display_name VARCHAR(100);
ALTER TABLE employees ALTER COLUMN first_name SET NOT NULL;
ALTER TABLE employees ALTER COLUMN last_name SET NOT NULL;
ALTER TABLE departments ALTER COLUMN dept_name SET NOT NULL;
ALTER TABLE projects ALTER COLUMN project_name SET NOT NULL;
ALTER TABLE project_tasks ALTER COLUMN task_description SET NOT NULL;
ALTER TABLE projects ALTER COLUMN priority SET DEFAULT 3;
ALTER TABLE employees ADD COLUMN last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ADD COLUMN last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE departments ADD COLUMN last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE user_profiles ADD COLUMN last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, phone_number, office_building) VALUES (3, 'Charlie', 'Brown', 'charlie@company.com', '2022-05-10', 60000.00, '555-0101', 'Building A');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, phone_number, office_building) VALUES (4, 'David', 'Wilson', 'david@company.com', '2023-01-20', 65000.00, '555-0102', 'Building B');
INSERT INTO project_tasks (task_id, project_id, task_description, estimated_hours, completed, priority_level) VALUES (503, 101, 'User Testing Session', 15, FALSE, 'High');
INSERT INTO project_assignments (assignment_id, employee_id, task_id, assigned_date, role_name, hourly_rate) VALUES (1002, 3, 503, '2023-10-01', 'QA Tester', 45.00);
INSERT INTO project_assignments (assignment_id, employee_id, task_id, assigned_date, role_name, hourly_rate) VALUES (1003, 4, 503, '2023-10-01', 'QA Tester', 45.00);
UPDATE employees SET salary = salary * 1.05 WHERE hire_date < '2022-01-01';
UPDATE projects SET status = 'Archived' WHERE end_date < CURRENT_DATE;
UPDATE project_tasks SET completed = TRUE WHERE task_id = 500;
UPDATE project_assignments SET hourly_rate = 50.00 WHERE role_name = 'Developer';
UPDATE departments SET budget = budget + 10000.00 WHERE dept_name = 'Engineering';
DELETE FROM project_assignments WHERE assignment_id = 1000;
DELETE FROM project_tasks WHERE task_id = 502;
DELETE FROM user_profiles WHERE profile_id = 2;
INSERT INTO departments (dept_id, dept_name, location, budget, manager_id, internal_code) VALUES (30, 'Marketing', 'Chicago', 150000.00, 3, 'MKTG');
INSERT INTO projects (project_id, project_name, start_date, end_date, dept_id, priority, status, progress_percentage) VALUES (102, 'New Ad Campaign', '2024-01-01', '2024-12-31', 30, 2, 'New', 0);