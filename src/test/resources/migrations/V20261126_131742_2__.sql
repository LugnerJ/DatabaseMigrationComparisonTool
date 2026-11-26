DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS data_analyst_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE,
    dept_id INTEGER,
    salary INTEGER,
    hire_date DATE,
    position VARCHAR(100),
    FOREIGN KEY (dept_id) REFERENCES departments(dept_id)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER,
    status VARCHAR(50),
    description TEXT,
    priority_level INTEGER,
    budget_allocated INTEGER,
    actual_cost INTEGER,
    is_internal BOOLEAN DEFAULT TRUE,
    FOREIGN KEY (manager_id) REFERENCES employees(emp_id)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL,
    emp_id INTEGER NOT NULL,
    role VARCHAR(100),
    joined_date DATE DEFAULT CURRENT_DATE,
    hours_allocated INTEGER,
    FOREIGN KEY (project_id) REFERENCES projects(project_id),
    FOREIGN KEY (emp_id) REFERENCES employees(emp_id)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL,
    task_name VARCHAR(255) NOT NULL,
    assigned_to INTEGER,
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    complexity_score INTEGER,
    notes TEXT,
    FOREIGN KEY (project_id) REFERENCES projects(project_id),
    FOREIGN KEY (assigned_to) REFERENCES employees(emp_id)
);

CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager_user;

GRANT SELECT ON departments TO data_analyst_user;
GRANT SELECT ON employees TO data_analyst_user;
GRANT SELECT ON projects TO data_analyst_user;
GRANT SELECT ON project_members TO data_analyst_user;
GRANT SELECT ON project_tasks TO data_analyst_user;

INSERT INTO departments VALUES (1, 'Engineering', 500000, 'New York');
INSERT INTO departments VALUES (2, 'Marketing', 200000, 'San Francisco');
INSERT INTO employees VALUES (101, 'Alice', 'Smith', 'alice@company.com', 1, 95000, '2020-01-15', 'Lead Engineer');
INSERT INTO employees VALUES (102, 'Bob', 'Jones', 'bob@company.com', 2, 85000, '2021-03-22', 'Manager');
INSERT INTO projects VALUES (1001, 'Cloud Migration', '2023-01-01', '2023-12-31', 101, 'In Progress', 'Migrate on-prem servers to AWS', 5, 100000, 45000, TRUE);
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, complexity_score) VALUES (1001, 'Setup VPC', 101, '2023-02-01', 8);
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, complexity_score) VALUES (1001, 'Database Schema Design', 101, '2023-03-01', 9);
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, complexity_score) VALUES (1001, 'API Documentation', 102, '2023-04-01', 4);
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, complexity_score) VALUES (1001, 'Load Balancer Config', 101, '2023-05-01', 7);
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, complexity_score) VALUES (1001, 'Security Audit', 102, '2023-06-01', 6);
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, complexity_score) VALUES (1001, 'Testing phase', 101, '2023-07-01', 5);
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, complexity_score) VALUES (1001, 'Performance Tuning', 101, '2023-08-01', 8);
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, complexity_score) VALUES (1001, 'Deployment Preparation', 102, '2023-09-01', 3);
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, complexity_score) VALUES (1001, 'Go-Live Support', 101, '2023-10-01', 7);
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, complexity_score) VALUES (1001, 'Post-Migration Review', 102, '2023-11-01', 2);
INSERT INTO project_members (project_id, emp_id, role, hours_allocated) VALUES (1001, 101, 'Developer', 160);
INSERT INTO project_members (project_id, emp_id, role, hours_allocated) VALUES (1001, 102, 'Manager', 80);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN certification_count INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN remote_work_eligibility BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN bonus_percentage NUMERIC(5, 2);
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN repository_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN documentation_url VARCHAR(500);
ALTER TABLE departments ADD COLUMN department_head_id INTEGER;
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE departments ADD COLUMN facility_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN blocker_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN environment_target VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN last_modified_by VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN deployment_gate_passed BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN feedback_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN tag_list TEXT;
ALTER TABLE project_tasks ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN severity_rating INTEGER;
ALTER TABLE project_tasks ADD COLUMN quality_assurance_passed BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN resolution_reason TEXT;
ALTER TABLE project_tasks ADD COLUMN legacy_system_ref VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN dependency_graph_nodes TEXT;
ALTER TABLE project_tasks ADD COLUMN audit_trail_id UUID DEFAULT gen_random_uuid();