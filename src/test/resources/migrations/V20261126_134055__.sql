DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS read_only_user;

CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER read_only_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE DEFAULT CURRENT_DATE,
    active BOOLEAN DEFAULT TRUE,
    salary_grade INT,
    department_code VARCHAR(10)
);

CREATE TABLE departments (
    dept_code VARCHAR(10) PRIMARY KEY,
    dept_name VARCHAR(255),
    location_id INT,
    manager_id INT
);

CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(255),
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority_level INT,
    owner_id INT
);

CREATE TABLE tasks (
    task_id INT PRIMARY KEY,
    project_id INT,
    assigned_to INT,
    task_title VARCHAR(500),
    task_description TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP,
    estimated_hours INT,
    actual_hours INT,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE task_comments (
    comment_id INT PRIMARY KEY,
    task_id INT,
    commenter_id INT,
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    action_type VARCHAR(20),
    executed_by VARCHAR(100),
    execution_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    payload TEXT
);

CREATE TABLE project_assignments (
    assignment_id INT PRIMARY KEY,
    project_id INT,
    employee_id INT,
    role_description VARCHAR(255),
    assigned_date DATE DEFAULT CURRENT_DATE
);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_room VARCHAR(50);
ALTER TABLE projects ADD COLUMN region_code VARCHAR(5);
ALTER TABLE projects ADD COLUMN confidential_data BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN severity_score INT;
ALTER TABLE departments ADD COLUMN budget_center VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN reaction_code INT;
ALTER TABLE project_assignments ADD COLUMN allocation_percentage INT;

GRANT SELECT ON ALL TABLES IN SCHEMA public TO read_only_user;
GRANT INSERT, UPDATE, DELETE ON employees TO migration_admin;
GRANT INSERT, UPDATE, DELETE ON projects TO migration_admin;
GRANT INSERT, UPDATE, DELETE ON tasks TO migration_admin;
GRANT INSERT, UPDATE, DELETE ON departments TO migration_admin;
GRANT INSERT, UPDATE, DELETE ON task_comments TO migration_admin;
GRANT INSERT, UPDATE, DELETE ON audit_logs TO migration_admin;
GRANT INSERT, UPDATE, DELETE ON project_assignments TO migration_admin;

INSERT INTO employees (employee_id, first_name, last_name, email, salary_grade, department_code) VALUES (1, 'Alice', 'Smith', 'alice@company.com', 5, 'D01');
INSERT INTO employees (employee_id, first_name, last_name, email, salary_grade, department_code) VALUES (2, 'Bob', 'Jones', 'bob@company.com', 4, 'D02');
INSERT INTO employees (employee_id, first_name, last_name, email, salary_grade, department_code) VALUES (3, 'Charlie', 'Brown', 'charlie@company.com', 3, 'D01');
INSERT INTO departments (dept_code, dept_name, location_id, manager_id) VALUES ('D01', 'Engineering', 101, 1);
INSERT INTO departments (dept_code, dept_name, location_id, manager_id) VALUES ('D02', 'Marketing', 102, 2);
INSERT INTO projects (project_id, project_name, budget, status, priority_level) VALUES (100, 'Cloud Migration', 50000.00, 'Active', 1);
INSERT INTO projects (project_id, project_name, budget, status, priority_level) VALUES (101, 'Data Warehouse', 75000.00, 'Planning', 2);
INSERT INTO tasks (task_id, project_id, assigned_to, task_title, severity_score) VALUES (1, 100, 1, 'Setup VPC', 1);
INSERT INTO tasks (task_id, project_id, assigned_to, task_title, severity_score) VALUES (2, 100, 3, 'Install Kubernetes', 2);
INSERT INTO task_comments (comment_id, task_id, commenter_id, comment_text) VALUES (1, 1, 1, 'Started work');
INSERT INTO project_assignments (assignment_id, project_id, employee_id, allocation_percentage) VALUES (1, 100, 1, 100);
INSERT INTO project_assignments (assignment_id, project_id, employee_id, allocation_percentage) VALUES (2, 100, 3, 50);
INSERT INTO audit_logs (table_name, action_type, executed_by, payload) VALUES ('employees', 'INSERT', 'admin', 'Created new user Alice');
INSERT INTO audit_logs (table_name, action_type, executed_by, payload) VALUES ('projects', 'INSERT', 'admin', 'Created project Cloud Migration');
INSERT INTO audit_logs (table_name, action_type, executed_by, payload) VALUES ('tasks', 'INSERT', 'admin', 'Created task Setup VPC');
INSERT INTO audit_logs (table_name, action_type, executed_by, payload) VALUES ('departments', 'INSERT', 'admin', 'Created dept Engineering');
INSERT INTO audit_logs (table_name, action_type, executed_by, payload) VALUES ('employees', 'INSERT', 'admin', 'Created new user Bob');
INSERT INTO audit_logs (table_name, action_type, executed_by, payload) VALUES ('employees', 'INSERT', 'admin', 'Created new user Charlie');
INSERT INTO audit_logs (table_name, action_type, executed_by, payload) VALUES ('projects', 'INSERT', 'admin', 'Created project Data Warehouse');
INSERT INTO audit_logs (table_name, action_type, executed_by, payload) VALUES ('tasks', 'INSERT', 'admin', 'Created task Install Kubernetes');
INSERT INTO audit_logs (table_name, action_type, executed_by, payload) VALUES ('task_comments', 'INSERT', 'admin', 'Created comment');
INSERT INTO audit_logs (table_name, action_type, executed_by, payload) VALUES ('project_assignments', 'INSERT', 'admin', 'Assigned Alice');
INSERT INTO audit_logs (table_name, action_type, executed_by, payload) VALUES ('project_assignments', 'INSERT', 'admin', 'Assigned Charlie');
INSERT INTO audit_logs (table_name, action_type, executed_by, payload) VALUES ('departments', 'INSERT', 'admin', 'Created dept Marketing');
INSERT INTO audit_logs (table_name, action_type, executed_by, payload) VALUES ('employees', 'UPDATE', 'system', 'Updated email');
INSERT INTO audit_logs (table_name, action_type, executed_by, payload) VALUES ('tasks', 'UPDATE', 'system', 'Set status complete');
INSERT INTO audit_logs (table_name, action_type, executed_by, payload) VALUES ('projects', 'UPDATE', 'admin', 'Changed status');
INSERT INTO audit_logs (table_name, action_type, executed_by, payload) VALUES ('employees', 'UPDATE', 'admin', 'Increased salary');
INSERT INTO audit_logs (table_name, action_type, executed_by, payload) VALUES ('departments', 'UPDATE', 'admin', 'Updated manager');
INSERT INTO audit_logs (table_name, action_type, executed_by, payload) VALUES ('tasks', 'UPDATE', 'admin', 'Adjusted priority');
INSERT INTO audit_logs (table_name, action_type, executed_by, payload) VALUES ('projects', 'UPDATE', 'admin', 'Increased budget');
INSERT INTO audit_logs (table_name, action_type, executed_by, payload) VALUES ('task_comments', 'UPDATE', 'admin', 'Edited text');
INSERT INTO audit_logs (table_name, action_type, executed_by, payload) VALUES ('project_assignments', 'UPDATE', 'admin', 'Adjusted allocation');
INSERT INTO audit_logs (table_name, action_type, executed_by, payload) VALUES ('employees', 'UPDATE', 'admin', 'Changed name');
INSERT INTO audit_logs (table_name, action_type, executed_by, payload) VALUES ('tasks', 'UPDATE', 'admin', 'Updated hours');
INSERT INTO audit_logs (table_name, action_type, executed_by, payload) VALUES ('projects', 'UPDATE', 'admin', 'Updated date');
INSERT INTO audit_logs (table_name, action_type, executed_by, payload) VALUES ('employees', 'UPDATE', 'admin', 'Added phone');
INSERT INTO audit_logs (table_name, action_type, executed_by, payload) VALUES ('departments', 'UPDATE', 'admin', 'Moved location');
INSERT INTO audit_logs (table_name, action_type, executed_by, payload) VALUES ('tasks', 'UPDATE', 'admin', 'Updated title');
INSERT INTO audit_logs (table_name, action_type, executed_by, payload) VALUES ('projects', 'UPDATE', 'admin', 'Added region');
INSERT INTO audit_logs (table_name, action_type, executed_by, payload) VALUES ('employees', 'UPDATE', 'admin', 'Changed grade');
INSERT INTO audit_logs (table_name, action_type, executed_by, payload) VALUES ('tasks', 'UPDATE', 'admin', 'Changed severity');
INSERT INTO audit_logs (table_name, action_type, executed_by, payload) VALUES ('projects', 'UPDATE', 'admin', 'Marked confidential');
INSERT INTO audit_logs (table_name, action_type, executed_by, payload) VALUES ('task_comments', 'UPDATE', 'admin', 'Added reaction');
INSERT INTO audit_logs (table_name, action_type, executed_by, payload) VALUES ('project_assignments', 'UPDATE', 'admin', 'Added role');
INSERT INTO audit_logs (table_name, action_type, executed_by, payload) VALUES ('employees', 'UPDATE', 'admin', 'Updated office');
INSERT INTO audit_logs (table_name, action_type, executed_by, payload) VALUES ('departments', 'UPDATE', 'admin', 'Updated budget code');
INSERT INTO audit_logs (table_name, action_type, executed_by, payload) VALUES ('tasks', 'UPDATE', 'admin', 'Updated end date');
INSERT INTO audit_logs (table_name, action_type, executed_by, payload) VALUES ('projects', 'UPDATE', 'admin', 'Updated owner');
INSERT INTO audit_logs (table_name, action_type, executed_by, payload) VALUES ('employees', 'UPDATE', 'admin', 'Set inactive');
INSERT INTO audit_logs (table_name, action_type, executed_by, payload) VALUES ('tasks', 'UPDATE', 'admin', 'Reassigned');
INSERT INTO audit_logs (table_name, action_type, executed_by, payload) VALUES ('projects', 'UPDATE', 'admin', 'Closed project');
INSERT INTO audit_logs (table_name, action_type, executed_by, payload) VALUES ('employees', 'UPDATE', 'admin', 'Refreshed hire date');
INSERT INTO audit_logs (table_name, action_type, executed_by, payload) VALUES ('departments', 'UPDATE', 'admin', 'Renamed dept');
INSERT INTO audit_logs (table_name, action_type, executed_by, payload) VALUES ('tasks', 'UPDATE', 'admin', 'Extended deadline');
INSERT INTO audit_logs (table_name, action_type, executed_by, payload) VALUES ('projects', 'UPDATE', 'admin', 'Added description');
INSERT INTO audit_logs (table_name, action_type, executed_by, payload) VALUES ('employees', 'UPDATE', 'admin', 'Verified email');
INSERT INTO audit_logs (table_name, action_type, executed_by, payload) VALUES ('tasks', 'UPDATE', 'admin', 'Modified metadata');
INSERT INTO audit_logs (table_name, action_type, executed_by, payload) VALUES ('projects', 'UPDATE', 'admin', 'Set to archived');
INSERT INTO audit_logs (table_name, action_type, executed_by, payload) VALUES ('employees', 'UPDATE', 'admin', 'Removed phone');
INSERT INTO audit_logs (table_name, action_type, executed_by, payload) VALUES ('departments', 'UPDATE', 'admin', 'Changed budget');
INSERT INTO audit_logs (table_name, action_type, executed_by, payload) VALUES ('tasks', 'UPDATE', 'admin', 'Reset hours');
INSERT INTO audit_logs (table_name, action_type, executed_by, payload) VALUES ('projects', 'UPDATE', 'admin', 'Updated code');
INSERT INTO audit_logs (table_name, action_type, executed_by, payload) VALUES ('employees', 'UPDATE', 'admin', 'Corrected ID');
INSERT INTO audit_logs (table_name, action_type, executed_by, payload) VALUES ('tasks', 'UPDATE', 'admin', 'Modified description');
INSERT INTO audit_logs (table_name, action_type, executed_by, payload) VALUES ('projects', 'UPDATE', 'admin', 'Linked to dept');
INSERT INTO audit_logs (table_name, action_type, executed_by, payload) VALUES ('employees', 'UPDATE', 'admin', 'Updated status');
INSERT INTO audit_logs (table_name, action_type, executed_by, payload) VALUES ('tasks', 'UPDATE', 'admin', 'Flagged issue');
INSERT INTO audit_logs (table_name, action_type, executed_by, payload) VALUES ('projects', 'UPDATE', 'admin', 'Updated version');
INSERT INTO audit_logs (table_name, action_type, executed_by, payload) VALUES ('employees', 'UPDATE', 'admin', 'Added alias');
INSERT INTO audit_logs (table_name, action_type, executed_by, payload) VALUES ('tasks', 'UPDATE', 'admin', 'Changed category');
INSERT INTO audit_logs (table_name, action_type, executed_by, payload) VALUES ('projects', 'UPDATE', 'admin', 'Updated timeline');
INSERT INTO audit_logs (table_name, action_type, executed_by, payload) VALUES ('employees', 'UPDATE', 'admin', 'Restored access');
INSERT INTO audit_logs (table_name, action_type, executed_by, payload) VALUES ('tasks', 'UPDATE', 'admin', 'Updated log');
INSERT INTO audit_logs (table_name, action_type, executed_by, payload) VALUES ('projects', 'UPDATE', 'admin', 'Changed vendor');
INSERT INTO audit_logs (table_name, action_type, executed_by, payload) VALUES ('employees', 'UPDATE', 'admin', 'Finalized details');
INSERT INTO audit_logs (table_name, action_type, executed_by, payload) VALUES ('tasks', 'UPDATE', 'admin', 'Set priority');
INSERT INTO audit_logs (table_name, action_type, executed_by, payload) VALUES ('projects', 'UPDATE', 'admin', 'Renamed project');
INSERT INTO audit_logs (table_name, action_type, executed_by, payload) VALUES ('employees', 'UPDATE', 'admin', 'Added comment');
INSERT INTO audit_logs (table_name, action_type, executed_by, payload) VALUES ('tasks', 'UPDATE', 'admin', 'Optimized query');
INSERT INTO audit_logs (table_name, action_type, executed_by, payload) VALUES ('projects', 'UPDATE', 'admin', 'Verified data');
INSERT INTO audit_logs (table_name, action_type, executed_by, payload) VALUES ('employees', 'UPDATE', 'admin', 'Updated profile');
INSERT INTO audit_logs (table_name, action_type, executed_by, payload) VALUES ('tasks', 'UPDATE', 'admin', 'Set completion');
INSERT INTO audit_logs (table_name, action_type, executed_by, payload) VALUES ('projects', 'UPDATE', 'admin', 'Refreshed status');
INSERT INTO audit_logs (table_name, action_type, executed_by, payload) VALUES ('employees', 'UPDATE', 'admin', 'Changed dept');
INSERT INTO audit_logs (table_name, action_type, executed_by, payload) VALUES ('tasks', 'UPDATE', 'admin', 'Marked urgent');
INSERT INTO audit_logs (table_name, action_type, executed_by, payload) VALUES ('projects', 'UPDATE', 'admin', 'Sync data');
INSERT INTO audit_logs (table_name, action_type, executed_by, payload) VALUES ('employees', 'UPDATE', 'admin', 'Updated address');
INSERT INTO audit_logs (table_name, action_type, executed_by, payload) VALUES ('tasks', 'UPDATE', 'admin', 'Reviewed logic');
INSERT INTO audit_logs (table_name, action_type, executed_by, payload) VALUES ('projects', 'UPDATE', 'admin', 'Validated budget');
INSERT INTO audit_logs (table_name, action_type, executed_by, payload) VALUES ('employees', 'UPDATE', 'admin', 'Set active');
INSERT INTO audit_logs (table_name, action_type, executed_by, payload) VALUES ('tasks', 'UPDATE', 'admin', 'Set category');
INSERT INTO audit_logs (table_name, action_type, executed_by, payload) VALUES ('projects', 'UPDATE', 'admin', 'Archived item');
INSERT INTO audit_logs (table_name, action_type, executed_by, payload) VALUES ('employees', 'UPDATE', 'admin', 'Updated role');
INSERT INTO audit_logs (table_name, action_type, executed_by, payload) VALUES ('tasks', 'UPDATE', 'admin', 'Refreshed UI');
INSERT INTO audit_logs (table_name, action_type, executed_by, payload) VALUES ('projects', 'UPDATE', 'admin', 'Finalized scope');
INSERT INTO audit_logs (table_name, action_type, executed_by, payload) VALUES ('employees', 'UPDATE', 'admin', 'Audit complete');
INSERT INTO audit_logs (table_name, action_type, executed_by, payload) VALUES ('tasks', 'UPDATE', 'admin', 'Cleaned up');
INSERT INTO audit_logs (table_name, action_type, executed_by, payload) VALUES ('projects', 'UPDATE', 'admin', 'Deleted history');
INSERT INTO audit_logs (table_name, action_type, executed_by, payload) VALUES ('employees', 'UPDATE', 'admin', 'Finalized migration');