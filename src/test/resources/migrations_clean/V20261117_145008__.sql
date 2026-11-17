DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS project_details;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS service_user;
CREATE USER service_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget_allocation NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP
);
CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary INTEGER,
    dept_id INTEGER REFERENCES departments(dept_id),
    is_active BOOLEAN DEFAULT TRUE,
    role_level INTEGER DEFAULT 1
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_code VARCHAR(20) UNIQUE NOT NULL,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    status_code VARCHAR(50),
    priority_level INTEGER
);
CREATE TABLE project_details (
    detail_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    description TEXT,
    milestones TEXT,
    resource_url VARCHAR(512),
    is_public BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    assigned_role VARCHAR(100),
    contribution_score INTEGER DEFAULT 0
);
CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    estimated_hours INTEGER,
    actual_hours INTEGER,
    is_completed BOOLEAN DEFAULT FALSE,
    assigned_to INTEGER REFERENCES employees(emp_id)
);
CREATE INDEX idx_emp_dept ON employees(dept_id);
CREATE INDEX idx_project_status ON projects(status_code);
CREATE INDEX idx_task_emp ON project_tasks(assigned_to);
GRANT SELECT, INSERT, UPDATE ON departments TO service_user;
GRANT SELECT, INSERT, UPDATE ON employees TO service_user;
GRANT SELECT, INSERT, UPDATE ON projects TO service_user;
GRANT SELECT, INSERT, UPDATE ON project_details TO service_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO service_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO service_user;
INSERT INTO departments (dept_id, dept_name, location, budget_allocation) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_id, dept_name, location, budget_allocation) VALUES (2, 'Operations', 'Building B', 250000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id) VALUES (101, 'Alice', 'Smith', 'alice@company.com', '2020-01-10', 85000, 1);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id) VALUES (102, 'Bob', 'Johnson', 'bob@company.com', '2021-03-15', 72000, 2);
INSERT INTO projects (project_id, project_code, project_name, start_date, status_code, priority_level) VALUES (500, 'P-001', 'Cloud Migration', '2023-01-01', 'ACTIVE', 1);
INSERT INTO projects (project_id, project_code, project_name, start_date, status_code, priority_level) VALUES (501, 'P-002', 'Database Upgrade', '2023-06-01', 'PLANNING', 2);
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours, assigned_to) VALUES (1001, 500, 'Analysis', 40, 101);
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours, assigned_to) VALUES (1002, 500, 'Implementation', 120, 101);
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours, assigned_to) VALUES (1003, 501, 'Cleanup', 20, 102);
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE projects ADD COLUMN internal_note VARCHAR(1000);
ALTER TABLE project_tasks ADD COLUMN priority_value INTEGER;
ALTER TABLE departments ADD COLUMN department_head_id INTEGER;
ALTER TABLE projects ADD COLUMN archive_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN last_login_date TIMESTAMP;
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(12, 2);
ALTER TABLE employees ADD COLUMN certification_status VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN deadline_date DATE;
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE projects ADD COLUMN last_reviewed_by VARCHAR(100);
ALTER TABLE employees ADD COLUMN remote_work_eligibility BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN team_size_estimate INTEGER;
ALTER TABLE employees ADD COLUMN bonus_percentage NUMERIC(5, 2);
ALTER TABLE departments ADD COLUMN fiscal_year_start INTEGER;
ALTER TABLE projects ADD COLUMN stakeholders_list TEXT;
ALTER TABLE employees ADD COLUMN supervisor_id INTEGER;