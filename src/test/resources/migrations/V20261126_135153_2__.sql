DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS task_history;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;
CREATE TABLE departments (
    dept_id INT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    dept_id INT REFERENCES departments(dept_id),
    hire_date DATE,
    salary INT
);
CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    name VARCHAR(200),
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(20),
    manager_id INT REFERENCES employees(emp_id)
);
CREATE TABLE project_milestones (
    milestone_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    title VARCHAR(200),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_tasks (
    task_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    title VARCHAR(200),
    assigned_to INT REFERENCES employees(emp_id),
    priority INT,
    due_date TIMESTAMP
);
CREATE TABLE task_history (
    history_id INT PRIMARY KEY,
    task_id INT REFERENCES project_tasks(task_id),
    change_type VARCHAR(50),
    changed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    old_value TEXT,
    new_value TEXT
);
CREATE TABLE task_comments (
    comment_id INT PRIMARY KEY,
    task_id INT REFERENCES project_tasks(task_id),
    comment_text TEXT,
    commenter_id INT REFERENCES employees(emp_id),
    created_at TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    employee_id INT REFERENCES employees(emp_id),
    role_name VARCHAR(50),
    assigned_on DATE DEFAULT CURRENT_DATE
);
CREATE ROLE manager_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;
INSERT INTO departments (dept_id, name, location, budget) VALUES (1, 'Engineering', 'New York', 500000);
INSERT INTO departments (dept_id, name, location, budget) VALUES (2, 'Marketing', 'London', 250000);
INSERT INTO departments (dept_id, name, location, budget) VALUES (3, 'Human Resources', 'Paris', 150000);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (101, 'Alice', 'Smith', 'alice@company.com', 1, '2020-01-15', 95000);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (102, 'Bob', 'Jones', 'bob@company.com', 1, '2021-03-22', 88000);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', 2, '2019-06-10', 72000);
INSERT INTO projects (project_id, name, description, start_date, status, manager_id) VALUES (5001, 'Cloud Migration', 'Moving internal servers to AWS', '2023-01-01', 'Active', 101);
INSERT INTO projects (project_id, name, description, start_date, status, manager_id) VALUES (5002, 'Rebranding', 'Global marketing update', '2023-02-15', 'Planning', 103);
INSERT INTO project_tasks (task_id, project_id, title, assigned_to, priority, due_date) VALUES (9001, 5001, 'Review Architecture', 102, 1, '2023-05-01 10:00:00');
INSERT INTO project_tasks (task_id, project_id, title, assigned_to, priority, due_date) VALUES (9002, 5001, 'Configure Networking', 102, 2, '2023-06-01 10:00:00');
INSERT INTO project_tasks (task_id, project_id, title, assigned_to, priority, due_date) VALUES (9003, 5002, 'Brand Guidelines', 103, 1, '2023-07-01 09:00:00');
INSERT INTO project_milestones (milestone_id, project_id, title, due_date, is_completed) VALUES (10, 5001, 'Phase 1 Complete', '2023-04-01', FALSE);
INSERT INTO project_milestones (milestone_id, project_id, title, due_date, is_completed) VALUES (11, 5001, 'Go-Live', '2023-09-01', FALSE);
INSERT INTO project_milestones (milestone_id, project_id, title, due_date, is_completed) VALUES (12, 5002, 'Draft Proposal', '2023-03-01', TRUE);
INSERT INTO task_comments (comment_id, task_id, comment_text, commenter_id, created_at) VALUES (10001, 9001, 'Looks good.', 101, '2023-01-10 14:00:00');
INSERT INTO task_comments (comment_id, task_id, comment_text, commenter_id, created_at) VALUES (10002, 9001, 'Awaiting approval.', 102, '2023-01-11 09:00:00');
INSERT INTO task_comments (comment_id, task_id, comment_text, commenter_id, created_at) VALUES (10003, 9003, 'Needs more color.', 103, '2023-02-20 16:30:00');
INSERT INTO task_history (history_id, task_id, change_type, old_value, new_value) VALUES (1, 9001, 'PRIORITY_CHANGE', '2', '1');
INSERT INTO task_history (history_id, task_id, change_type, old_value, new_value) VALUES (2, 9002, 'STATUS_CHANGE', 'PENDING', 'IN_PROGRESS');
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_name) VALUES (1, 5001, 101, 'PM');
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_name) VALUES (2, 5001, 102, 'Engineer');
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_name) VALUES (3, 5002, 103, 'Designer');
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN completion_percentage INT;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN estimated_hours NUMERIC(5, 1);
ALTER TABLE task_comments ADD COLUMN is_private BOOLEAN DEFAULT FALSE;
ALTER TABLE task_history ADD COLUMN author_id INT REFERENCES employees(emp_id);
ALTER TABLE project_milestones ADD COLUMN description TEXT;
ALTER TABLE project_assignments ADD COLUMN notes TEXT;
ALTER TABLE employees ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE departments ADD COLUMN manager_id INT REFERENCES employees(emp_id);
ALTER TABLE project_tasks ADD COLUMN labels TEXT[];
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE projects ADD COLUMN sensitivity_level INT;
ALTER TABLE task_history ADD COLUMN source_ip VARCHAR(45);
ALTER TABLE project_milestones ADD COLUMN budget_impact NUMERIC(10, 2);
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE employees ADD COLUMN access_level INT;
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE projects ADD COLUMN tags TEXT[];
ALTER TABLE project_tasks ADD COLUMN milestone_id INT REFERENCES project_milestones(milestone_id);
ALTER TABLE task_comments ADD COLUMN edit_count INT DEFAULT 0;
ALTER TABLE task_history ADD COLUMN sync_status VARCHAR(20);
ALTER TABLE project_milestones ADD COLUMN priority_order INT;
ALTER TABLE project_assignments ADD COLUMN skill_level VARCHAR(20);
ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE departments ADD COLUMN fax_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_rating INT;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INT REFERENCES project_tasks(task_id);
ALTER TABLE task_comments ADD COLUMN reply_to_id INT REFERENCES task_comments(comment_id);
ALTER TABLE task_history ADD COLUMN machine_name VARCHAR(100);
ALTER TABLE project_milestones ADD COLUMN phase_name VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN department_id INT REFERENCES departments(dept_id);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE departments ADD COLUMN office_address TEXT;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN blocked_by_internal BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN reaction_code INT;
ALTER TABLE task_history ADD COLUMN duration_ms BIGINT;
ALTER TABLE project_milestones ADD COLUMN kpi_metric_name VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN approved_by INT REFERENCES employees(emp_id);
ALTER TABLE employees ADD COLUMN bio TEXT;
ALTER TABLE departments ADD COLUMN floor_number INT;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN sub_task_count INT DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE task_history ADD COLUMN transaction_id VARCHAR(50);
ALTER TABLE project_milestones ADD COLUMN target_audience VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN status VARCHAR(20) DEFAULT 'ACTIVE';
ALTER TABLE employees ADD COLUMN preference_theme VARCHAR(20);
ALTER TABLE departments ADD COLUMN building_name VARCHAR(50);
ALTER TABLE projects ADD COLUMN vendor_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN quality_score INT;
ALTER TABLE task_comments ADD COLUMN sentiment_score NUMERIC(3, 2);
ALTER TABLE task_history ADD COLUMN session_id VARCHAR(100);
ALTER TABLE project_milestones ADD COLUMN external_id VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN work_shift VARCHAR(20);
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE departments ADD COLUMN mailing_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN approval_date DATE;
ALTER TABLE project_tasks ADD COLUMN verification_status VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN attachment_path VARCHAR(255);
ALTER TABLE task_history ADD COLUMN server_cluster VARCHAR(50);
ALTER TABLE project_milestones ADD COLUMN stakeholder_group VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN time_zone VARCHAR(50);
ALTER TABLE employees ADD COLUMN years_of_service INT;
ALTER TABLE departments ADD COLUMN head_of_department INT REFERENCES employees(emp_id);
ALTER TABLE projects ADD COLUMN currency_type VARCHAR(3);
ALTER TABLE project_tasks ADD COLUMN effort_estimate_days INT;
ALTER TABLE task_comments ADD COLUMN visibility_scope VARCHAR(20);
ALTER TABLE task_history ADD COLUMN log_severity_level INT;
ALTER TABLE project_milestones ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN contract_type VARCHAR(50)