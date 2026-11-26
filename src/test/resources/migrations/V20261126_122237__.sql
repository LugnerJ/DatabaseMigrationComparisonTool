DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    established_date DATE,
    manager_name VARCHAR(100)
);
CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    full_name VARCHAR(150),
    email VARCHAR(150),
    salary INTEGER,
    hire_date DATE,
    job_title VARCHAR(100),
    is_active BOOLEAN
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200),
    start_date DATE,
    end_date DATE,
    priority_level INTEGER,
    assigned_dept_id INTEGER REFERENCES departments(dept_id),
    status VARCHAR(50)
);
CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date DATE,
    estimated_hours INTEGER
);
CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES employees(emp_id),
    comment_text TEXT,
    created_at TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_description VARCHAR(200),
    hours_allocated INTEGER
);
CREATE ROLE manager_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO analyst_user;
GRANT SELECT, INSERT, UPDATE ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON tasks TO analyst_user;
GRANT SELECT ON task_comments TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;
GRANT manager_role TO analyst_user;
INSERT INTO departments (dept_id, dept_name, budget, location, established_date, manager_name) VALUES (1, 'Engineering', 500000, 'Building A', '2020-01-01', 'Alice');
INSERT INTO departments (dept_id, dept_name, budget, location, established_date, manager_name) VALUES (2, 'Marketing', 250000, 'Building B', '2020-02-01', 'Bob');
INSERT INTO employees (emp_id, dept_id, full_name, email, salary, hire_date, job_title, is_active) VALUES (1, 1, 'John Doe', 'john@company.com', 80000, '2021-01-01', 'Developer', TRUE);
INSERT INTO employees (emp_id, dept_id, full_name, email, salary, hire_date, job_title, is_active) VALUES (2, 2, 'Jane Smith', 'jane@company.com', 75000, '2021-02-01', 'Analyst', TRUE);
INSERT INTO projects (project_id, project_name, start_date, end_date, priority_level, assigned_dept_id, status) VALUES (1, 'Cloud Migration', '2023-01-01', '2023-12-31', 1, 1, 'In Progress');
INSERT INTO projects (project_id, project_name, start_date, end_date, priority_level, assigned_dept_id, status) VALUES (2, 'Brand Refresh', '2023-06-01', '2023-09-01', 2, 2, 'Planned');
INSERT INTO tasks (task_id, project_id, task_description, assigned_to, due_date, estimated_hours) VALUES (1, 1, 'Setup environment', 1, '2023-02-01', 20);
INSERT INTO tasks (task_id, project_id, task_description, assigned_to, due_date, estimated_hours) VALUES (2, 2, 'Design logo', 2, '2023-07-01', 40);
INSERT INTO task_comments (comment_id, task_id, author_id, comment_text, created_at) VALUES (1, 1, 1, 'Initial setup complete', '2023-01-15 10:00:00');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description, hours_allocated) VALUES (1, 1, 1, 'Lead Dev', 160);
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description, hours_allocated) VALUES (2, 2, 2, 'Marketing Lead', 80);
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(150);
ALTER TABLE employees ADD COLUMN personal_email VARCHAR(150);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN gender VARCHAR(20);
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN nationality VARCHAR(50);
ALTER TABLE employees ADD COLUMN education_level VARCHAR(100);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15,2);
ALTER TABLE projects ADD COLUMN actual_spend NUMERIC(15,2);
ALTER TABLE projects ADD COLUMN kpi_goal VARCHAR(255);
ALTER TABLE projects ADD COLUMN risk_level INTEGER;
ALTER TABLE projects ADD COLUMN notes TEXT;
ALTER TABLE projects ADD COLUMN sponsor_name VARCHAR(150);
ALTER TABLE projects ADD COLUMN objective VARCHAR(500);
ALTER TABLE projects ADD COLUMN deliverables TEXT;
ALTER TABLE projects ADD COLUMN resource_requirements TEXT;
ALTER TABLE projects ADD COLUMN methodology VARCHAR(50);
ALTER TABLE tasks ADD COLUMN status VARCHAR(50);
ALTER TABLE tasks ADD COLUMN difficulty INTEGER;
ALTER TABLE tasks ADD COLUMN blocker_notes TEXT;
ALTER TABLE tasks ADD COLUMN verification_needed BOOLEAN;
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE tasks ADD COLUMN tags TEXT;
ALTER TABLE tasks ADD COLUMN audit_trail TEXT;
ALTER TABLE tasks ADD COLUMN attachment_ref VARCHAR(255);
ALTER TABLE tasks ADD COLUMN feedback_score INTEGER;
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE departments ADD COLUMN region VARCHAR(100);
ALTER TABLE departments ADD COLUMN cost_center_code VARCHAR(50);
ALTER TABLE departments ADD COLUMN facility_id INTEGER;
ALTER TABLE departments ADD COLUMN operating_hours VARCHAR(100);
ALTER TABLE departments ADD COLUMN security_level INTEGER;
ALTER TABLE departments ADD COLUMN emergency_plan_ref VARCHAR(255);
ALTER TABLE departments ADD COLUMN equipment_inventory_id INTEGER;
ALTER TABLE departments ADD COLUMN maintenance_cycle_days INTEGER;
ALTER TABLE departments ADD COLUMN tax_id_number VARCHAR(50);