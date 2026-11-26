DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS department_staff;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS junior_developer;
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER junior_developer WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    internal_rating INTEGER
);
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100),
    budget NUMERIC(18, 2),
    location_code VARCHAR(10)
);
CREATE TABLE department_staff (
    dept_id INTEGER REFERENCES departments(dept_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_title VARCHAR(50),
    PRIMARY KEY (dept_id, employee_id)
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200),
    start_date DATE,
    end_date DATE,
    budget_allocated NUMERIC(18, 2),
    status VARCHAR(50),
    priority_level INTEGER
);
CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date TIMESTAMP,
    estimated_hours INTEGER
);
CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    commenter_id INTEGER REFERENCES employees(employee_id),
    comment_body TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    hours_logged NUMERIC(10, 2),
    assignment_date DATE
);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, internal_rating) VALUES (1, 'Alice', 'Smith', 'alice@company.com', '2020-01-15', 85000.00, 5);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, internal_rating) VALUES (2, 'Bob', 'Jones', 'bob@company.com', '2021-03-22', 65000.00, 4);
INSERT INTO departments (dept_id, dept_name, budget, location_code) VALUES (10, 'Engineering', 500000.00, 'NYC');
INSERT INTO departments (dept_id, dept_name, budget, location_code) VALUES (20, 'Marketing', 250000.00, 'SFO');
INSERT INTO department_staff (dept_id, employee_id, role_title) VALUES (10, 1, 'Lead Engineer');
INSERT INTO department_staff (dept_id, employee_id, role_title) VALUES (20, 2, 'Coordinator');
INSERT INTO projects (project_id, project_name, start_date, end_date, budget_allocated, status, priority_level) VALUES (100, 'Cloud Migration', '2023-01-01', '2023-12-31', 100000.00, 'In Progress', 1);
INSERT INTO projects (project_id, project_name, start_date, end_date, budget_allocated, status, priority_level) VALUES (101, 'Mobile App', '2023-02-01', '2023-09-01', 75000.00, 'Planning', 2);
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, due_date, estimated_hours) VALUES (1, 100, 'Setup VPC', 1, '2023-02-01 10:00:00', 20);
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, due_date, estimated_hours) VALUES (2, 100, 'Database Schema', 1, '2023-03-01 12:00:00', 40);
INSERT INTO task_comments (comment_id, task_id, commenter_id, comment_body) VALUES (500, 1, 1, 'Completed initial VPC setup');
INSERT INTO task_comments (comment_id, task_id, commenter_id, comment_body) VALUES (501, 2, 1, 'Waiting for requirements');
INSERT INTO project_assignments (assignment_id, project_id, employee_id, hours_logged, assignment_date) VALUES (1000, 100, 1, 15.5, '2023-01-20');
INSERT INTO project_assignments (assignment_id, project_id, employee_id, hours_logged, assignment_date) VALUES (1001, 100, 2, 5.0, '2023-01-22');
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT ON department_staff TO junior_developer;
GRANT SELECT ON departments TO junior_developer;
GRANT SELECT ON project_tasks TO junior_developer;
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN address VARCHAR(500);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN bank_account_iban VARCHAR(50);
ALTER TABLE projects ADD COLUMN manager_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE projects ADD COLUMN project_notes TEXT;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN compliance_level INTEGER;
ALTER TABLE projects ADD COLUMN risk_score INTEGER;
ALTER TABLE projects ADD COLUMN documentation_url VARCHAR(1024);
ALTER TABLE projects ADD COLUMN storage_bucket_name VARCHAR(255);
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER REFERENCES departments(dept_id);
ALTER TABLE departments ADD COLUMN administrative_head_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE departments ADD COLUMN is_remote BOOLEAN;
ALTER TABLE departments ADD COLUMN office_hours_start TIME;
ALTER TABLE departments ADD COLUMN office_hours_end TIME;
ALTER TABLE departments ADD COLUMN access_code VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN;
ALTER TABLE task_comments ADD COLUMN severity_level INTEGER;
ALTER TABLE task_comments ADD COLUMN attachment_path VARCHAR(1024);
ALTER TABLE task_comments ADD COLUMN reply_to_comment_id INTEGER REFERENCES task_comments(comment_id);
ALTER TABLE task_comments ADD COLUMN edit_count INTEGER;
ALTER TABLE task_comments ADD COLUMN last_edited_at TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN approved_by_manager BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN is_billable BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN cost_center_code VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN remote_work_indicator BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN equipment_used_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN travel_expenses_amount NUMERIC(12, 2)