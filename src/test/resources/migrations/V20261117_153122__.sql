DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS application_user;
DROP USER IF EXISTS reporting_user;
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget_allocated NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    salary INTEGER,
    status VARCHAR(50)
);
CREATE TABLE employee_profiles (
    profile_id INTEGER PRIMARY KEY,
    emp_id INTEGER UNIQUE REFERENCES employees(emp_id),
    bio TEXT,
    skills TEXT[],
    last_updated TIMESTAMP
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    dept_id INTEGER REFERENCES departments(dept_id)
);
CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255),
    priority INTEGER,
    due_date DATE,
    completed BOOLEAN DEFAULT FALSE
);
CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employee_profiles TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO application_user;
GRANT SELECT ON departments TO reporting_user;
GRANT SELECT ON employees TO reporting_user;
GRANT SELECT ON employee_profiles TO reporting_user;
GRANT SELECT ON projects TO reporting_user;
GRANT SELECT ON project_members TO reporting_user;
GRANT SELECT ON project_tasks TO reporting_user;
INSERT INTO departments (dept_id, dept_name, office_location, budget_allocated) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_id, dept_name, office_location, budget_allocated) VALUES (2, 'Marketing', 'Building B', 200000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id, salary, status) VALUES (101, 'Alice', 'Smith', 'alice@example.com', '2020-01-15', 1, 95000, 'Active');
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id, salary, status) VALUES (102, 'Bob', 'Jones', 'bob@example.com', '2021-03-22', 1, 85000, 'Active');
INSERT INTO employee_profiles (profile_id, emp_id, bio, skills) VALUES (1, 101, 'Senior Software Engineer', ARRAY['Java', 'SQL', 'Python']);
INSERT INTO employee_profiles (profile_id, emp_id, bio, skills) VALUES (2, 102, 'Frontend Developer', ARRAY['React', 'TypeScript', 'CSS']);
INSERT INTO projects (project_id, project_name, start_date, end_date, dept_id) VALUES (500, 'Data Warehouse Migration', '2023-01-01', '2024-12-31', 1);
INSERT INTO projects (project_id, project_name, start_date, end_date, dept_id) VALUES (501, 'Marketing Campaign Q1', '2024-01-01', '2024-03-31', 2);
INSERT INTO project_members (member_id, project_id, emp_id, role) VALUES (1, 500, 101, 'Lead');
INSERT INTO project_members (member_id, project_id, emp_id, role) VALUES (2, 500, 102, 'Contributor');
INSERT INTO project_tasks (task_id, project_id, title, priority, due_date) VALUES (1001, 500, 'Schema Design', 1, '2024-02-01');
INSERT INTO project_tasks (task_id, project_id, title, priority, due_date) VALUES (1002, 500, 'Data Loading', 2, '2024-03-01');
INSERT INTO project_tasks (task_id, project_id, title, priority, due_date) VALUES (1003, 501, 'Ad Creative', 1, '2024-01-15');
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN personal_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN probation_end_date DATE;
ALTER TABLE employees ADD COLUMN work_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN building_access_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN project_lead_id INTEGER;
ALTER TABLE projects ADD COLUMN project_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN estimated_cost NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN status_report_url VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN estimated_hours NUMERIC(10, 2);
ALTER TABLE project_tasks ADD COLUMN actual_hours NUMERIC(10, 2);
ALTER TABLE project_tasks ADD COLUMN assigned_to INTEGER REFERENCES employees(emp_id);
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN tags TEXT[];
ALTER TABLE project_tasks ADD COLUMN parent_task_id INTEGER REFERENCES project_tasks(task_id);
ALTER TABLE departments ADD COLUMN department_head_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE departments ADD COLUMN phone_extension VARCHAR(10);
ALTER TABLE departments ADD COLUMN cost_center_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN has_remote_policy BOOLEAN;
ALTER TABLE departments ADD COLUMN quarterly_review_month INTEGER;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE employee_profiles ADD COLUMN internal_rank INTEGER;
ALTER TABLE employee_profiles ADD COLUMN performance_rating NUMERIC(3, 2);
ALTER TABLE employee_profiles ADD COLUMN certification_count INTEGER;
ALTER TABLE employee_profiles ADD COLUMN preferred_language VARCHAR(50);
ALTER TABLE employee_profiles ADD COLUMN workspace_id VARCHAR(50);
ALTER TABLE employee_profiles ADD COLUMN emergency_instructions TEXT;