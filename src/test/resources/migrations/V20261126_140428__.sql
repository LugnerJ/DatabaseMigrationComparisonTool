DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(200),
    manager_id INTEGER REFERENCES employees(employee_id)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    dept_id INTEGER REFERENCES departments(dept_id)
);

CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_name VARCHAR(100)
);

CREATE TABLE project_milestones (
    milestone_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    milestone_name VARCHAR(255),
    deadline DATE,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    milestone_id INTEGER REFERENCES project_milestones(milestone_id),
    task_description TEXT,
    priority INTEGER,
    estimated_hours NUMERIC(5, 1)
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    assigned_date DATE
);

GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_milestones TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;

GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_members TO data_analyst;
GRANT SELECT ON project_milestones TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;
GRANT SELECT ON project_assignments TO data_analyst;

INSERT INTO employees VALUES (1, 'Alice', 'Smith', 'alice@company.com', '2020-01-01', 85000.00, TRUE);
INSERT INTO employees VALUES (2, 'Bob', 'Jones', 'bob@company.com', '2021-02-15', 72000.00, TRUE);
INSERT INTO employees VALUES (3, 'Charlie', 'Brown', 'charlie@company.com', '2022-03-10', 65000.00, TRUE);

INSERT INTO departments VALUES (10, 'Engineering', 'Building A', 1);
INSERT INTO departments VALUES (20, 'Marketing', 'Building B', 2);

INSERT INTO projects VALUES (100, 'Cloud Migration', '2023-01-01', '2023-12-31', 500000.00, 10);
INSERT INTO projects VALUES (101, 'Brand Refresh', '2023-06-01', '2023-11-30', 150000.00, 20);

INSERT INTO project_members VALUES (1, 100, 1, 'Lead Architect');
INSERT INTO project_members VALUES (2, 100, 3, 'Backend Developer');
INSERT INTO project_members VALUES (3, 101, 2, 'Creative Director');

INSERT INTO project_milestones VALUES (1, 100, 'Phase 1 MVP', '2023-04-01', TRUE);
INSERT INTO project_milestones VALUES (2, 100, 'Phase 2 Scaling', '2023-08-01', FALSE);

INSERT INTO project_tasks VALUES (1000, 1, 'Setup Kubernetes Cluster', 1, 40.0);
INSERT INTO project_tasks VALUES (1001, 1, 'Database Schema Design', 1, 20.0);
INSERT INTO project_tasks VALUES (1002, 2, 'API Endpoint Development', 2, 80.0);

INSERT INTO project_assignments VALUES (1, 1000, 1, '2023-01-05');
INSERT INTO project_assignments VALUES (2, 1001, 3, '2023-01-10');
INSERT INTO project_assignments VALUES (3, 1002, 3, '2023-05-01');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address VARCHAR(500);
ALTER TABLE projects ADD COLUMN status VARCHAR(50);
ALTER TABLE departments ADD COLUMN budget_code VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE project_tasks ADD COLUMN is_urgent BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 3;
ALTER TABLE employees ADD COLUMN department_id INTEGER;
ALTER TABLE employees ADD COLUMN job_title VARCHAR(100);
ALTER TABLE employees ADD COLUMN office_location VARCHAR(100);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE project_milestones ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_milestones ADD COLUMN budget_allocation NUMERIC(12,2);
ALTER TABLE project_tasks ADD COLUMN difficulty_rating INTEGER;
ALTER TABLE project_tasks ADD COLUMN qa_verified BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN hours_per_week INTEGER;
ALTER TABLE project_members ADD COLUMN start_date DATE;
ALTER TABLE project_members ADD COLUMN end_date DATE;
ALTER TABLE departments ADD COLUMN head_count_limit INTEGER;
ALTER TABLE departments ADD COLUMN region VARCHAR(100);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN status VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN completion_percentage INTEGER;
ALTER TABLE project_assignments ADD COLUMN notes TEXT;