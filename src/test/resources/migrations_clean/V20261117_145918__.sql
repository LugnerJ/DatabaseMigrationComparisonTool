DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    budget_code VARCHAR(50),
    office_location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE,
    salary_level INTEGER,
    status VARCHAR(20)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    start_date DATE,
    deadline DATE,
    priority_rank INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_employee_id INTEGER REFERENCES employees(employee_id),
    task_description TEXT,
    estimated_hours NUMERIC(10, 2),
    completion_percentage INTEGER,
    difficulty_score INTEGER
);

CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_name VARCHAR(100),
    comment_text TEXT,
    is_public BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_title VARCHAR(100),
    allocation_start DATE,
    allocation_end DATE,
    is_lead BOOLEAN DEFAULT FALSE
);

CREATE ROLE manager_role;
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON task_comments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON tasks TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;

GRANT manager_role TO analyst_user;

INSERT INTO departments (department_id, department_name, budget_code, office_location) VALUES (1, 'Engineering', 'ENG-001', 'Floor 1');
INSERT INTO departments (department_id, department_name, budget_code, office_location) VALUES (2, 'Sales', 'SLS-002', 'Floor 2');
INSERT INTO departments (department_id, department_name, budget_code, office_location) VALUES (3, 'HR', 'HR-003', 'Floor 3');

INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, salary_level, status) VALUES (101, 'John', 'Doe', 'jdoe@corp.com', 1, '2020-01-15', 5, 'Active');
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, salary_level, status) VALUES (102, 'Jane', 'Smith', 'jsmith@corp.com', 1, '2021-03-22', 4, 'Active');
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, salary_level, status) VALUES (103, 'Bob', 'Brown', 'bbrown@corp.com', 2, '2019-11-02', 3, 'On Leave');

INSERT INTO projects (project_id, project_name, department_id, start_date, deadline, priority_rank, is_active) VALUES (501, 'Migration A', 1, '2023-01-01', '2023-12-31', 1, TRUE);
INSERT INTO projects (project_id, project_name, department_id, start_date, deadline, priority_rank, is_active) VALUES (502, 'Sales Expansion', 2, '2023-06-01', '2024-06-01', 2, TRUE);

INSERT INTO tasks (task_id, project_id, assigned_employee_id, task_description, estimated_hours, completion_percentage, difficulty_score) VALUES (901, 501, 101, 'Database Schema Redesign', 40.5, 80, 9);
INSERT INTO tasks (task_id, project_id, assigned_employee_id, task_description, estimated_hours, completion_percentage, difficulty_score) VALUES (902, 501, 102, 'Unit Testing', 20.0, 50, 5);
INSERT INTO tasks (task_id, project_id, assigned_employee_id, task_description, estimated_hours, completion_percentage, difficulty_score) VALUES (903, 502, 103, 'Market Research', 100.0, 10, 7);

INSERT INTO task_comments (comment_id, task_id, author_name, comment_text, is_public) VALUES (1, 901, 'Supervisor', 'Keep moving forward', TRUE);
INSERT INTO task_comments (comment_id, task_id, author_name, comment_text, is_public) VALUES (2, 902, 'Team Lead', 'Documentation needs update', FALSE);
INSERT INTO task_comments (comment_id, task_id, author_name, comment_text, is_public) VALUES (3, 903, 'Manager', 'Critical delay noticed', TRUE);

INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_title, allocation_start, allocation_end, is_lead) VALUES (201, 501, 101, 'Lead Architect', '2023-01-01', '2023-12-31', TRUE);
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_title, allocation_start, allocation_end, is_lead) VALUES (202, 501, 102, 'Developer', '2023-01-01', '2023-12-31', FALSE);
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_title, allocation_start, allocation_end, is_lead) VALUES (203, 502, 103, 'Analyst', '2023-06-01', '2024-06-01', TRUE);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN cost_center VARCHAR(20);
ALTER TABLE projects ADD COLUMN budget_total NUMERIC(15, 2);
ALTER TABLE tasks ADD COLUMN created_by_user VARCHAR(100);
ALTER TABLE task_comments ADD COLUMN timestamp_recorded TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN skill_tags TEXT;
ALTER TABLE departments ADD COLUMN manager_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE departments ADD COLUMN region_code VARCHAR(5);
ALTER TABLE departments ADD COLUMN is_remote_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN certification_level INTEGER;
ALTER TABLE projects ADD COLUMN documentation_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN stakeholders TEXT;
ALTER TABLE tasks ADD COLUMN dependency_task_id INTEGER REFERENCES tasks(task_id);
ALTER TABLE tasks ADD COLUMN priority_level VARCHAR(10);
ALTER TABLE task_comments ADD COLUMN importance_rating INTEGER;
ALTER TABLE project_assignments ADD COLUMN hourly_bill_rate NUMERIC(10, 2);
ALTER TABLE project_assignments ADD COLUMN reporting_line VARCHAR(100);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE departments ADD COLUMN security_level INTEGER;
ALTER TABLE employees ADD COLUMN shift_pattern VARCHAR(50);
ALTER TABLE employees ADD COLUMN union_member BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN compliance_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN audit_trail_id VARCHAR(50);
ALTER TABLE tasks ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN resolution_date DATE;
ALTER TABLE task_comments ADD COLUMN attachment_path VARCHAR(500);
ALTER TABLE task_comments ADD COLUMN encryption_type VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN clearance_level INTEGER;
ALTER TABLE project_assignments ADD COLUMN team_name VARCHAR(100)