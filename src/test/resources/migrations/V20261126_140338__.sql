DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    dept_id INTEGER REFERENCES departments(dept_id),
    salary INTEGER,
    job_title VARCHAR(100),
    phone_number VARCHAR(20),
    emergency_contact VARCHAR(255),
    address VARCHAR(500),
    city VARCHAR(100),
    zip_code VARCHAR(20),
    years_of_service INTEGER DEFAULT 0
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    lead_emp_id INTEGER REFERENCES employees(emp_id),
    status VARCHAR(50),
    priority INTEGER,
    description TEXT,
    is_confidential BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    budget_allocated INTEGER
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    assigned_to INTEGER REFERENCES employees(emp_id),
    deadline DATE,
    task_priority VARCHAR(20),
    is_completed BOOLEAN DEFAULT FALSE,
    notes TEXT,
    dependency_task_id INTEGER,
    created_by VARCHAR(100),
    modified_by VARCHAR(100),
    complexity_score INTEGER,
    estimated_cost INTEGER
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT, UPDATE(is_completed, notes) ON project_tasks TO developer_user;
GRANT SELECT ON employees TO developer_user;

INSERT INTO departments (dept_id, dept_name, office_location, budget) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_id, dept_name, office_location, budget) VALUES (2, 'Marketing', 'Building B', 200000.00);

INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id, salary, job_title) VALUES (101, 'Alice', 'Smith', 'alice@company.com', '2020-01-15', 1, 95000, 'Lead Engineer');
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id, salary, job_title) VALUES (102, 'Bob', 'Jones', 'bob@company.com', '2021-03-22', 1, 75000, 'Junior Developer');

INSERT INTO projects (project_id, project_name, start_date, lead_emp_id, status, priority, description) VALUES (5001, 'Cloud Migration', '2023-06-01', 101, 'In-Progress', 1, 'Migrate servers to AWS');
INSERT INTO projects (project_id, project_name, start_date, lead_emp_id, status, priority, description) VALUES (5002, 'UI Refactor', '2023-07-01', 101, 'Planning', 2, 'Upgrade frontend components');

INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, deadline, task_priority, complexity_score) VALUES (9001, 5001, 'Set up IAM roles', 102, '2023-08-01', 'High', 5);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, deadline, task_priority, complexity_score) VALUES (9002, 5001, 'Provision RDS', 102, '2023-08-15', 'Medium', 3);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, deadline, task_priority, complexity_score) VALUES (9003, 5002, 'Install React', 102, '2023-09-01', 'Low', 2);

ALTER TABLE employees ADD COLUMN country VARCHAR(100);
ALTER TABLE employees ADD COLUMN office_room_number VARCHAR(10);
ALTER TABLE employees ADD COLUMN skill_set TEXT;
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(50);
ALTER TABLE employees ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN emergency_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN dietary_restrictions VARCHAR(200);
ALTER TABLE projects ADD COLUMN version_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN documentation_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN cloud_provider VARCHAR(50);
ALTER TABLE projects ADD COLUMN repo_link VARCHAR(500);
ALTER TABLE projects ADD COLUMN jira_ticket_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN actual_start_date DATE;
ALTER TABLE project_tasks ADD COLUMN time_spent_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN quality_assurance_passed BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN peer_reviewer_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN architectural_impact TEXT;
ALTER TABLE project_tasks ADD COLUMN sprint_number INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;