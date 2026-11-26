DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_tasks;
DROP TABLE IF EXISTS task_status_history;
DROP TABLE IF EXISTS task_categories;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS analyst_user;
DROP USER IF EXISTS dev_user;
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER dev_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    office_location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    is_active BOOLEAN DEFAULT TRUE,
    manager_id INTEGER
);
CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    dept_id INTEGER REFERENCES departments(dept_id),
    salary INTEGER,
    job_title VARCHAR(100)
);
CREATE TABLE task_categories (
    category_id INTEGER PRIMARY KEY,
    category_name VARCHAR(50),
    priority_level INTEGER
);
CREATE TABLE task_status_history (
    history_id SERIAL PRIMARY KEY,
    task_id INTEGER,
    old_status VARCHAR(50),
    new_status VARCHAR(50),
    changed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    changed_by VARCHAR(100)
);
CREATE TABLE employee_tasks (
    task_id INTEGER PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    title VARCHAR(200),
    description TEXT,
    category_id INTEGER REFERENCES task_categories(category_id),
    due_date TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_name VARCHAR(100),
    assignment_date DATE DEFAULT CURRENT_DATE
);
INSERT INTO departments (dept_id, dept_name, office_location, budget) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_id, dept_name, office_location, budget) VALUES (2, 'Sales', 'Building B', 250000.00);
INSERT INTO projects (project_id, project_name, start_date, end_date, manager_id) VALUES (101, 'Cloud Migration', '2023-01-01', '2023-12-31', 1);
INSERT INTO projects (project_id, project_name, start_date, end_date, manager_id) VALUES (102, 'Data Analytics', '2023-06-01', '2024-06-01', 2);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, dept_id, salary, job_title) VALUES (1, 'Alice', 'Smith', 'alice@company.com', '2020-01-15', 1, 95000, 'Lead Dev');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, dept_id, salary, job_title) VALUES (2, 'Bob', 'Jones', 'bob@company.com', '2021-03-22', 2, 85000, 'Sales Manager');
INSERT INTO task_categories (category_id, category_name, priority_level) VALUES (1, 'Maintenance', 1);
INSERT INTO task_categories (category_id, category_name, priority_level) VALUES (2, 'Development', 3);
INSERT INTO employee_tasks (task_id, employee_id, title, description, category_id, due_date) VALUES (500, 1, 'Patch Server', 'Security update', 1, '2023-10-10 12:00:00');
INSERT INTO employee_tasks (task_id, employee_id, title, description, category_id, due_date) VALUES (501, 1, 'Feature X', 'New api endpoint', 2, '2023-11-15 17:00:00');
INSERT INTO project_assignments (project_id, employee_id, role_name) VALUES (101, 1, 'Tech Lead');
INSERT INTO project_assignments (project_id, employee_id, role_name) VALUES (102, 2, 'Project Manager');
GRANT SELECT, INSERT, UPDATE ON departments TO analyst_user;
GRANT SELECT, INSERT, UPDATE ON projects TO analyst_user;
GRANT SELECT, INSERT, UPDATE ON employees TO analyst_user;
GRANT SELECT, INSERT, UPDATE ON task_categories TO analyst_user;
GRANT SELECT, INSERT, UPDATE ON task_status_history TO analyst_user;
GRANT SELECT, INSERT, UPDATE ON employee_tasks TO analyst_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO analyst_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO dev_user;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE employee_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE employee_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE projects ADD COLUMN priority VARCHAR(20);
ALTER TABLE task_categories ADD COLUMN color_code VARCHAR(7);
ALTER TABLE departments ADD COLUMN department_head VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE employees ADD COLUMN street_address VARCHAR(200);
ALTER TABLE employees ADD COLUMN city VARCHAR(100);
ALTER TABLE employees ADD COLUMN zip_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(200);
ALTER TABLE projects ADD COLUMN contract_value NUMERIC(15, 2);
ALTER TABLE task_status_history ADD COLUMN remarks TEXT;
ALTER TABLE employee_tasks ADD COLUMN block_reason TEXT;
ALTER TABLE project_assignments ADD COLUMN is_primary BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN linkedin_url VARCHAR(255);
ALTER TABLE departments ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN repo_url VARCHAR(255);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE projects ADD COLUMN documentation_url VARCHAR(255);
ALTER TABLE departments ADD COLUMN meeting_room_id INTEGER;
ALTER TABLE employees ADD COLUMN preferred_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN clearance_level INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN certification_date DATE;