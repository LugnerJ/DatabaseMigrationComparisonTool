DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary INTEGER,
    job_title VARCHAR(50)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(150) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(20) DEFAULT 'planned',
    manager_id INTEGER REFERENCES employees(emp_id)
);

CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role VARCHAR(50),
    joined_date DATE
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(200) NOT NULL,
    priority INTEGER,
    due_date TIMESTAMP,
    assigned_to INTEGER REFERENCES employees(emp_id),
    completed BOOLEAN DEFAULT FALSE
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager;

GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;

INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (2, 'Marketing', 'Building B', 250000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, job_title) VALUES (101, 'Alice', 'Smith', 'alice@company.com', 1, '2020-01-15', 95000, 'Lead Engineer');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, job_title) VALUES (102, 'Bob', 'Jones', 'bob@company.com', 1, '2021-03-22', 85000, 'Developer');
INSERT INTO projects (project_id, project_name, start_date, end_date, status, manager_id) VALUES (1001, 'Cloud Migration', '2023-01-01', '2023-12-31', 'active', 101);
INSERT INTO project_tasks (task_id, project_id, task_name, priority, due_date, assigned_to, completed) VALUES (5001, 1001, 'Architecture Review', 1, '2023-02-01 10:00:00', 101, TRUE);
INSERT INTO project_tasks (task_id, project_id, task_name, priority, due_date, assigned_to, completed) VALUES (5002, 1001, 'DB Setup', 2, '2023-03-01 10:00:00', 102, FALSE);
INSERT INTO project_tasks (task_id, project_id, task_name, priority, due_date, assigned_to, completed) VALUES (5003, 1001, 'API Design', 3, '2023-04-01 10:00:00', 102, FALSE);

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_members ADD COLUMN hours_allocated INTEGER;

UPDATE departments SET internal_code = 'ENG-01' WHERE dept_id = 1;
UPDATE departments SET internal_code = 'MKT-01' WHERE dept_id = 2;
UPDATE employees SET active = TRUE WHERE emp_id IN (101, 102);
UPDATE project_tasks SET estimated_hours = 40 WHERE task_id = 5001;
UPDATE project_tasks SET estimated_hours = 80 WHERE task_id = 5002;
UPDATE project_tasks SET estimated_hours = 60 WHERE task_id = 5003;

CREATE TABLE audit_log (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(50),
    action_type VARCHAR(20),
    executed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO audit_log (table_name, action_type) VALUES ('departments', 'INIT');
INSERT INTO audit_log (table_name, action_type) VALUES ('employees', 'INIT');
INSERT INTO audit_log (table_name, action_type) VALUES ('projects', 'INIT');
INSERT INTO audit_log (table_name, action_type) VALUES ('project_tasks', 'INIT');

CREATE TABLE project_archives (
    archive_id INTEGER PRIMARY KEY,
    original_project_id INTEGER,
    archived_date TIMESTAMP,
    reason TEXT
);

ALTER TABLE project_archives ADD COLUMN is_permanent BOOLEAN DEFAULT FALSE;
ALTER TABLE project_archives ADD COLUMN archived_by VARCHAR(50);

INSERT INTO project_archives (archive_id, original_project_id, archived_date, reason, is_permanent, archived_by) VALUES (1, 999, CURRENT_TIMESTAMP, 'Old Project', FALSE, 'SYSTEM');

CREATE TABLE office_supplies (
    item_id INTEGER PRIMARY KEY,
    item_name VARCHAR(100),
    stock_count INTEGER,
    last_updated TIMESTAMP
);

INSERT INTO office_supplies (item_id, item_name, stock_count, last_updated) VALUES (1, 'Laptop', 50, CURRENT_TIMESTAMP);
INSERT INTO office_supplies (item_id, item_name, stock_count, last_updated) VALUES (2, 'Monitor', 100, CURRENT_TIMESTAMP);

CREATE TABLE user_preferences (
    user_id INTEGER PRIMARY KEY,
    theme VARCHAR(20),
    notifications_enabled BOOLEAN
);

INSERT INTO user_preferences (user_id, theme, notifications_enabled) VALUES (101, 'dark', TRUE);
INSERT INTO user_preferences (user_id, theme, notifications_enabled) VALUES (102, 'light', FALSE);

CREATE TABLE system_config (
    config_key VARCHAR(50) PRIMARY KEY,
    config_value VARCHAR(255)
);

INSERT INTO system_config (config_key, config_value) VALUES ('max_connections', '100');
INSERT INTO system_config (config_key, config_value) VALUES ('timeout_ms', '5000');

CREATE TABLE team_goals (
    goal_id INTEGER PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    goal_description TEXT,
    deadline DATE
);

INSERT INTO team_goals (goal_id, dept_id, goal_description, deadline) VALUES (1, 1, 'Release V1', '2024-12-31');

CREATE TABLE performance_reviews (
    review_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    rating INTEGER,
    reviewer_comments TEXT
);

INSERT INTO performance_reviews (review_id, emp_id, rating, reviewer_comments) VALUES (1, 101, 5, 'Excellent');

CREATE TABLE salary_history (
    history_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    old_salary INTEGER,
    new_salary INTEGER,
    change_date TIMESTAMP
);

INSERT INTO salary_history (history_id, emp_id, old_salary, new_salary, change_date) VALUES (1, 101, 90000, 95000, CURRENT_TIMESTAMP);

CREATE TABLE project_milestones (
    milestone_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    milestone_name VARCHAR(100),
    completion_date DATE
);

INSERT INTO project_milestones (milestone_id, project_id, milestone_name, completion_date) VALUES (1, 1001, 'Phase 1 Done', '2023-06-01');

CREATE TABLE helpdesk_tickets (
    ticket_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    issue_description TEXT,
    severity VARCHAR(10)
);

INSERT INTO helpdesk_tickets (ticket_id, emp_id, issue_description, severity) VALUES (1, 102, 'Printer broken', 'low');