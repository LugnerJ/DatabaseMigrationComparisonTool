DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_logs;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS report_user;
DROP USER IF EXISTS app_admin;

CREATE TABLE departments (
    dept_id INT PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    dept_id INT REFERENCES departments(dept_id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INT,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    dept_id INT REFERENCES departments(dept_id),
    name VARCHAR(255) NOT NULL,
    start_date DATE,
    deadline DATE,
    status VARCHAR(50) DEFAULT 'planned'
);

CREATE TABLE tasks (
    task_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    assigned_to INT REFERENCES employees(emp_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    priority INT,
    estimated_hours INT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE task_logs (
    log_id SERIAL PRIMARY KEY,
    task_id INT REFERENCES tasks(task_id),
    performed_by INT REFERENCES employees(emp_id),
    action_type VARCHAR(50),
    details TEXT,
    recorded_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    emp_id INT REFERENCES employees(emp_id),
    role VARCHAR(100),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO report_user;

INSERT INTO departments (dept_id, name, location, budget) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_id, name, location, budget) VALUES (2, 'Marketing', 'Building B', 250000.00);
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, salary) VALUES (101, 1, 'Alice', 'Smith', 'alice@company.com', 95000);
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, salary) VALUES (102, 1, 'Bob', 'Jones', 'bob@company.com', 85000);
INSERT INTO projects (project_id, dept_id, name, start_date, deadline, status) VALUES (50, 1, 'Cloud Migration', '2023-01-01', '2023-12-31', 'active');
INSERT INTO tasks (task_id, project_id, assigned_to, title, priority, estimated_hours) VALUES (1, 50, 101, 'Setup VPC', 1, 40);
INSERT INTO tasks (task_id, project_id, assigned_to, title, priority, estimated_hours) VALUES (2, 50, 102, 'Database Migration', 1, 80);
INSERT INTO project_assignments (project_id, emp_id, role) VALUES (50, 101, 'Lead Architect');
INSERT INTO project_assignments (project_id, emp_id, role) VALUES (50, 102, 'Database Engineer');
INSERT INTO task_logs (task_id, performed_by, action_type, details) VALUES (1, 101, 'CREATE', 'Task created by Alice');
INSERT INTO task_logs (task_id, performed_by, action_type, details) VALUES (2, 102, 'CREATE', 'Task created by Bob');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE departments ADD COLUMN department_head_id INT REFERENCES employees(emp_id);
ALTER TABLE tasks ADD COLUMN completed_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE tasks ADD COLUMN complexity_score INT;
ALTER TABLE projects ADD COLUMN manager_id INT REFERENCES employees(emp_id);
ALTER TABLE project_assignments ADD COLUMN is_primary BOOLEAN DEFAULT TRUE;

CREATE INDEX idx_employees_dept ON employees(dept_id);
CREATE INDEX idx_tasks_project ON tasks(project_id);
CREATE INDEX idx_tasks_assigned ON tasks(assigned_to);
CREATE INDEX idx_logs_task ON task_logs(task_id);
CREATE INDEX idx_assignments_emp ON project_assignments(emp_id);
CREATE INDEX idx_projects_dept ON projects(dept_id);

INSERT INTO task_logs (task_id, performed_by, action_type, details) SELECT task_id, assigned_to, 'AUDIT', 'Batch update logging entry' FROM tasks;
UPDATE employees SET salary = salary * 1.05 WHERE dept_id = 1;
UPDATE projects SET status = 'completed' WHERE deadline < CURRENT_DATE;
DELETE FROM task_logs WHERE details LIKE '%unused%';
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email) VALUES (999, 2, 'Temporary', 'User', 'temp@company.com');
UPDATE departments SET department_head_id = 101 WHERE dept_id = 1;
UPDATE projects SET manager_id = 101 WHERE project_id = 50;
ALTER TABLE tasks ALTER COLUMN title SET NOT NULL;
ALTER TABLE projects ALTER COLUMN name SET NOT NULL;
ALTER TABLE departments ALTER COLUMN name SET NOT NULL;
ALTER TABLE employees ALTER COLUMN email SET NOT NULL;
ALTER TABLE employees ALTER COLUMN first_name SET NOT NULL;
ALTER TABLE employees ALTER COLUMN last_name SET NOT NULL;
ALTER TABLE project_assignments ALTER COLUMN project_id SET NOT NULL;
ALTER TABLE project_assignments ALTER COLUMN emp_id SET NOT NULL;
ALTER TABLE task_logs ALTER COLUMN task_id SET NOT NULL;
ALTER TABLE tasks ADD COLUMN tags TEXT[];
ALTER TABLE employees ADD COLUMN certifications TEXT[];
ALTER TABLE projects ADD COLUMN metadata TEXT;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE tasks ADD COLUMN severity_level VARCHAR(20);
UPDATE tasks SET severity_level = 'medium';
ALTER TABLE employees ADD COLUMN office_number INT;
ALTER TABLE employees ADD COLUMN parking_spot INT;
ALTER TABLE projects ADD COLUMN priority_level INT;
ALTER TABLE tasks ADD COLUMN blocker_task_id INT;
ALTER TABLE task_logs ADD COLUMN status_before VARCHAR(50);
ALTER TABLE task_logs ADD COLUMN status_after VARCHAR(50);
ALTER TABLE projects ADD COLUMN quarterly_review_date DATE;
ALTER TABLE departments ADD COLUMN sector VARCHAR(100);
ALTER TABLE employees ADD COLUMN work_anniversary DATE;
ALTER TABLE tasks ADD COLUMN expected_completion DATE;
ALTER TABLE projects ADD COLUMN budget_approved BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN allocated_percentage INT;
ALTER TABLE task_logs ADD COLUMN system_origin VARCHAR(100);
ALTER TABLE tasks ADD COLUMN category VARCHAR(50);
ALTER TABLE projects ADD COLUMN access_level VARCHAR(50);
ALTER TABLE employees ADD COLUMN profile_summary TEXT;
ALTER TABLE departments ADD COLUMN building_id INT;
ALTER TABLE tasks ADD COLUMN validation_required BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN client_id INT;
ALTER TABLE task_logs ADD COLUMN request_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE departments ADD COLUMN contact_extension VARCHAR(10);
ALTER TABLE tasks ADD COLUMN reference_url VARCHAR(255);
ALTER TABLE projects ADD COLUMN repository_link VARCHAR(255);
ALTER TABLE tasks ADD COLUMN created_by INT;
ALTER TABLE projects ADD COLUMN created_by INT;
ALTER TABLE employees ADD COLUMN access_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN cost_center VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE task_logs ADD COLUMN failure_code INT;
ALTER TABLE tasks ADD COLUMN last_reviewed_by INT;
ALTER TABLE projects ADD COLUMN visibility_flag BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN emergency_phone VARCHAR(20);
ALTER TABLE departments ADD COLUMN floor_number INT;
ALTER TABLE tasks ADD COLUMN milestone_id INT;
ALTER TABLE projects ADD COLUMN steering_committee_id INT;
ALTER TABLE tasks ADD COLUMN draft_mode BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN phase_id INT;
ALTER TABLE employees ADD COLUMN desk_id INT;
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE tasks ADD COLUMN board_column VARCHAR(50);
ALTER TABLE projects ADD COLUMN risk_score INT;
ALTER TABLE employees ADD COLUMN security_clearance_level INT;
ALTER TABLE departments ADD COLUMN operating_hours VARCHAR(100);
ALTER TABLE tasks ADD COLUMN sprint_id INT;
ALTER TABLE projects ADD COLUMN portfolio_id INT;
ALTER TABLE employees ADD COLUMN home_office_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN manager_email VARCHAR(255);
ALTER TABLE tasks ADD COLUMN dependencies TEXT;
ALTER TABLE projects ADD COLUMN owner_id INT;
ALTER TABLE employees ADD COLUMN timezone VARCHAR(50);
ALTER TABLE departments ADD COLUMN parent_dept_id INT;
ALTER TABLE tasks ADD COLUMN reporter_id INT;
ALTER TABLE projects ADD COLUMN sponsor_id INT;
ALTER TABLE employees ADD COLUMN badge_number INT;
ALTER TABLE departments ADD COLUMN audit_required BOOLEAN DEFAULT TRUE;
ALTER TABLE tasks ADD COLUMN sprint_backlog_index INT;
ALTER TABLE projects ADD COLUMN governance_level INT;
ALTER TABLE employees ADD COLUMN hire_type VARCHAR(20);
ALTER TABLE departments ADD COLUMN reporting_line_id INT;
ALTER TABLE tasks ADD COLUMN feedback_text TEXT;
ALTER TABLE projects ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN last_review_date DATE;
ALTER TABLE departments ADD COLUMN functional_group VARCHAR(50);
ALTER TABLE tasks ADD COLUMN next_action_date DATE;
ALTER TABLE projects ADD COLUMN template_id INT;
ALTER TABLE employees ADD COLUMN contract_expiry_date DATE;
ALTER TABLE departments ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE tasks ADD COLUMN task_type_id INT;
ALTER TABLE projects ADD COLUMN migration_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN remote_work_percentage INT;
ALTER TABLE departments ADD COLUMN head_count_target INT;
ALTER TABLE tasks ADD COLUMN visibility_config VARCHAR(50);
ALTER TABLE projects ADD COLUMN billing_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN payroll_id INT;
ALTER TABLE departments ADD COLUMN global_id VARCHAR(50)