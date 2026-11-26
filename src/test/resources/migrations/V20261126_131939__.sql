DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS application_manager;
DROP USER IF EXISTS report_viewer;
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    location_code VARCHAR(50),
    budget_limit NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary INTEGER,
    dept_id INTEGER REFERENCES departments(dept_id),
    rank_level INTEGER DEFAULT 1
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_code VARCHAR(20) UNIQUE NOT NULL,
    title VARCHAR(500) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned',
    manager_id INTEGER REFERENCES employees(emp_id)
);
CREATE TABLE project_milestones (
    milestone_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    milestone_name VARCHAR(255),
    deadline DATE,
    priority_level INTEGER
);
CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employees(emp_id),
    estimated_hours INTEGER,
    completion_percentage INTEGER DEFAULT 0
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(emp_id),
    role_name VARCHAR(100),
    start_date DATE,
    active_status BOOLEAN DEFAULT TRUE
);
CREATE USER application_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE departments TO application_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE employees TO application_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO application_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_milestones TO application_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_tasks TO application_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_assignments TO application_manager;
GRANT SELECT ON TABLE departments TO report_viewer;
GRANT SELECT ON TABLE employees TO report_viewer;
GRANT SELECT ON TABLE projects TO report_viewer;
GRANT SELECT ON TABLE project_milestones TO report_viewer;
GRANT SELECT ON TABLE project_tasks TO report_viewer;
GRANT SELECT ON TABLE project_assignments TO report_viewer;
INSERT INTO departments (dept_id, dept_name, location_code, budget_limit, is_active) VALUES (1, 'Engineering', 'LOC-001', 5000000.00, TRUE);
INSERT INTO departments (dept_id, dept_name, location_code, budget_limit, is_active) VALUES (2, 'Marketing', 'LOC-002', 2000000.00, TRUE);
INSERT INTO departments (dept_id, dept_name, location_code, budget_limit, is_active) VALUES (3, 'HR', 'LOC-003', 1000000.00, TRUE);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id, rank_level) VALUES (101, 'Alice', 'Smith', 'alice.smith@corp.com', '2020-01-15', 95000, 1, 5);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id, rank_level) VALUES (102, 'Bob', 'Jones', 'bob.jones@corp.com', '2021-03-22', 82000, 1, 4);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id, rank_level) VALUES (103, 'Charlie', 'Brown', 'charlie.brown@corp.com', '2019-11-05', 75000, 2, 3);
INSERT INTO projects (project_id, project_code, title, start_date, end_date, status, manager_id) VALUES (1001, 'PRJ-ALPHA', 'Cloud Migration', '2024-01-01', '2024-12-31', 'active', 101);
INSERT INTO projects (project_id, project_code, title, start_date, end_date, status, manager_id) VALUES (1002, 'PRJ-BETA', 'Marketing Campaign', '2024-02-01', '2024-06-01', 'active', 103);
INSERT INTO project_milestones (milestone_id, project_id, milestone_name, deadline, priority_level) VALUES (5001, 1001, 'Setup Dev Env', '2024-02-15', 1);
INSERT INTO project_milestones (milestone_id, project_id, milestone_name, deadline, priority_level) VALUES (5002, 1001, 'Data Sync', '2024-05-20', 2);
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, estimated_hours, completion_percentage) VALUES (9001, 1001, 'Database Schema Design', 102, 40, 100);
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, estimated_hours, completion_percentage) VALUES (9002, 1001, 'API Integration', 102, 80, 50);
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, estimated_hours, completion_percentage) VALUES (9003, 1002, 'Brand Strategy', 103, 20, 90);
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_name, start_date, active_status) VALUES (7001, 1001, 101, 'Lead', '2024-01-01', TRUE);
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_name, start_date, active_status) VALUES (7002, 1001, 102, 'Developer', '2024-01-10', TRUE);
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_name, start_date, active_status) VALUES (7003, 1002, 103, 'Marketing Lead', '2024-02-01', TRUE);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE employees ADD COLUMN access_key VARCHAR(100);
ALTER TABLE projects ADD COLUMN internal_notes TEXT;
ALTER TABLE projects ADD COLUMN priority_score INTEGER;
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE project_tasks ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN complexity_rating INTEGER;
ALTER TABLE project_milestones ADD COLUMN is_completed BOOLEAN DEFAULT FALSE;
ALTER TABLE project_milestones ADD COLUMN reviewer_id INTEGER;
ALTER TABLE departments ADD COLUMN regional_head VARCHAR(100);
ALTER TABLE departments ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN established_date DATE;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE project_assignments ADD COLUMN hours_allocated INTEGER;
ALTER TABLE project_assignments ADD COLUMN approval_status VARCHAR(20) DEFAULT 'pending';