DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS analyst_user;
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    dept_id INT REFERENCES departments(dept_id),
    hire_date DATE,
    salary INT,
    status VARCHAR(20)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200),
    start_date DATE,
    end_date DATE,
    lead_emp_id INT REFERENCES employees(emp_id),
    priority INT
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_name VARCHAR(255),
    assigned_to INT REFERENCES employees(emp_id),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INT REFERENCES project_tasks(task_id),
    comment_text TEXT,
    author_id INT REFERENCES employees(emp_id),
    commented_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    emp_id INT REFERENCES employees(emp_id),
    role_description VARCHAR(100)
);
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO project_manager;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_user;
INSERT INTO departments (dept_name, location, budget) VALUES ('Engineering', 'New York', 500000.00);
INSERT INTO departments (dept_name, location, budget) VALUES ('HR', 'Chicago', 150000.00);
INSERT INTO employees (first_name, last_name, email, dept_id, hire_date, salary, status) VALUES ('Alice', 'Smith', 'alice@company.com', 1, '2020-01-15', 95000, 'active');
INSERT INTO employees (first_name, last_name, email, dept_id, hire_date, salary, status) VALUES ('Bob', 'Jones', 'bob@company.com', 1, '2021-03-22', 85000, 'active');
INSERT INTO projects (project_name, start_date, end_date, lead_emp_id, priority) VALUES ('Cloud Migration', '2023-01-01', '2023-12-31', 1, 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date) VALUES (1, 'Setup VPC', 2, '2023-02-01');
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (1, 'VPC initialized successfully', 1);
INSERT INTO project_assignments (project_id, emp_id, role_description) VALUES (1, 2, 'Lead Developer');
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN middle_initial CHAR(1);
ALTER TABLE projects ADD COLUMN project_status VARCHAR(50);
ALTER TABLE projects ADD COLUMN progress_percentage INT;
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INT;
ALTER TABLE task_comments ADD COLUMN importance_level INT;
ALTER TABLE employees ALTER COLUMN status SET DEFAULT 'active';
ALTER TABLE projects ALTER COLUMN priority SET DEFAULT 3;
ALTER TABLE projects ALTER COLUMN project_status SET DEFAULT 'planned';
ALTER TABLE project_tasks ALTER COLUMN is_completed SET DEFAULT false;
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE employees ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT false;
ALTER TABLE project_assignments ADD COLUMN start_date DATE DEFAULT CURRENT_DATE;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE departments ADD COLUMN office_floor INT;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN difficulty_rating INT;
ALTER TABLE task_comments ADD COLUMN internal_note BOOLEAN DEFAULT false;
ALTER TABLE employees ADD COLUMN shift_pattern VARCHAR(20);
ALTER TABLE departments ADD COLUMN building_id INT;
ALTER TABLE projects ADD COLUMN documentation_url TEXT;
ALTER TABLE project_tasks ADD COLUMN blocker_task_id INT;
ALTER TABLE project_assignments ADD COLUMN hourly_rate NUMERIC(10,2);
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(100);
ALTER TABLE departments ADD COLUMN head_of_department VARCHAR(100);
ALTER TABLE projects ADD COLUMN risk_score INT;
ALTER TABLE project_tasks ADD COLUMN last_reviewed_by INT;
ALTER TABLE task_comments ADD COLUMN visibility_level VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN years_of_experience INT;
ALTER TABLE departments ADD COLUMN remote_friendly BOOLEAN DEFAULT true;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15,2);
ALTER TABLE project_tasks ADD COLUMN task_type VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN reply_to_comment_id INT;
ALTER TABLE project_assignments ADD COLUMN assigned_manager_id INT;
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(20);
ALTER TABLE departments ADD COLUMN operational_hours VARCHAR(50);
ALTER TABLE projects ADD COLUMN deployment_environment VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN resolution_summary TEXT;
ALTER TABLE task_comments ADD COLUMN system_generated BOOLEAN DEFAULT false;
ALTER TABLE project_assignments ADD COLUMN is_billable BOOLEAN DEFAULT true;
ALTER TABLE employees ADD COLUMN profile_summary TEXT;
ALTER TABLE departments ADD COLUMN external_facing BOOLEAN DEFAULT false;
ALTER TABLE projects ADD COLUMN tech_stack_notes TEXT;
ALTER TABLE project_tasks ADD COLUMN original_due_date DATE;
ALTER TABLE task_comments ADD COLUMN reaction_code VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN access_level VARCHAR(20)