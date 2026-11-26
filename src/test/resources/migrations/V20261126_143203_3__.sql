DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS junior_developer;
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER junior_developer WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget_allocation NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    dept_id INT REFERENCES departments(dept_id),
    hire_date DATE,
    is_active BOOLEAN DEFAULT TRUE,
    salary_grade INT
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    manager_id INT REFERENCES employees(emp_id),
    priority_level INT,
    status VARCHAR(50)
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_title VARCHAR(500),
    description TEXT,
    assigned_to INT REFERENCES employees(emp_id),
    due_date TIMESTAMP WITH TIME ZONE,
    estimated_hours NUMERIC(10, 2)
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INT REFERENCES project_tasks(task_id),
    author_id INT REFERENCES employees(emp_id),
    comment_body TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    emp_id INT REFERENCES employees(emp_id),
    role_description TEXT,
    assignment_date DATE DEFAULT CURRENT_DATE
);
GRANT SELECT ON departments TO junior_developer;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager;
GRANT SELECT, INSERT ON task_comments TO junior_developer;
GRANT SELECT ON project_assignments TO junior_developer;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE employees ADD COLUMN remote_work_eligibility BOOLEAN;
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(50);
ALTER TABLE projects ADD COLUMN project_code VARCHAR(50);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN project_milestones TEXT;
ALTER TABLE projects ADD COLUMN security_classification VARCHAR(20);
ALTER TABLE projects ADD COLUMN internal_notes TEXT;
ALTER TABLE project_tasks ADD COLUMN difficulty_score INT;
ALTER TABLE project_tasks ADD COLUMN is_completed BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN attachment_path VARCHAR(1024);
ALTER TABLE project_tasks ADD COLUMN parent_task_id INT;
ALTER TABLE project_tasks ADD COLUMN category VARCHAR(100);
ALTER TABLE task_comments ADD COLUMN visibility_flag VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN reaction_count INT DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN edited_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE task_comments ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE task_comments ADD COLUMN system_log_id VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN hours_allocated NUMERIC(10, 2);
ALTER TABLE project_assignments ADD COLUMN skill_required VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN access_level_granted VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN manager_approval_status VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN performance_rating INT;
INSERT INTO departments (dept_name, office_location, budget_allocation) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_name, office_location, budget_allocation) VALUES ('Human Resources', 'Building B', 150000.00);
INSERT INTO employees (first_name, last_name, email, dept_id, hire_date, salary_grade) VALUES ('John', 'Doe', 'john.doe@corp.com', 1, '2023-01-15', 5);
INSERT INTO employees (first_name, last_name, email, dept_id, hire_date, salary_grade) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 1, '2022-06-20', 7);
INSERT INTO projects (project_name, start_date, manager_id, status) VALUES ('Cloud Migration', '2024-01-01', 1, 'Active');
INSERT INTO project_tasks (project_id, task_title, assigned_to, estimated_hours) VALUES (1, 'Database Schema Design', 2, 40.50);
INSERT INTO task_comments (task_id, author_id, comment_body) VALUES (1, 1, 'Initial phase started.');
INSERT INTO project_assignments (project_id, emp_id, role_description) VALUES (1, 2, 'Lead Architect');
INSERT INTO departments (dept_name, office_location, budget_allocation) VALUES ('Marketing', 'Building C', 200000.00);
INSERT INTO departments (dept_name, office_location, budget_allocation) VALUES ('Finance', 'Building A', 300000.00);
INSERT INTO employees (first_name, last_name, email, dept_id, hire_date, salary_grade) VALUES ('Alice', 'Brown', 'alice.b@corp.com', 3, '2021-11-10', 4);
INSERT INTO employees (first_name, last_name, email, dept_id, hire_date, salary_grade) VALUES ('Bob', 'White', 'bob.w@corp.com', 4, '2020-03-05', 6);
INSERT INTO projects (project_name, start_date, manager_id, status) VALUES ('Audit Q1', '2024-02-01', 4, 'Planning');
INSERT INTO project_tasks (project_id, task_title, assigned_to, estimated_hours) VALUES (2, 'Review Ledger', 4, 120.00);
INSERT INTO task_comments (task_id, author_id, comment_body) VALUES (2, 4, 'Auditing in progress.');
INSERT INTO project_assignments (project_id, emp_id, role_description) VALUES (2, 4, 'Auditor');