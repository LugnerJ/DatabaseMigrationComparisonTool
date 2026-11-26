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
    budget_allocation NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    manager_name VARCHAR(100),
    floor_number INTEGER
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary INTEGER,
    job_title VARCHAR(100),
    is_full_time BOOLEAN,
    performance_rating INTEGER,
    last_login TIMESTAMP,
    years_of_service INTEGER
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    start_date DATE,
    end_date DATE,
    priority_level INTEGER,
    project_status VARCHAR(50),
    is_confidential BOOLEAN,
    client_name VARCHAR(255),
    notes TEXT
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(emp_id),
    task_description TEXT,
    due_date TIMESTAMP,
    is_completed BOOLEAN,
    priority_weight FLOAT,
    hours_estimated FLOAT,
    hours_spent FLOAT,
    milestone_name VARCHAR(255),
    verification_code UUID,
    complexity_level INTEGER
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, UPDATE(is_completed, hours_spent) ON project_tasks TO developer_user;

ALTER TABLE employees ADD COLUMN middle_initial CHAR(1);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN remote_work_status BOOLEAN;
ALTER TABLE employees ADD COLUMN last_updated TIMESTAMP;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE projects ADD COLUMN risk_score FLOAT;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN sponsor_id INTEGER;
ALTER TABLE projects ADD COLUMN project_visibility VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN sub_task_count INTEGER;
ALTER TABLE project_tasks ADD COLUMN parent_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_billable BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN created_by VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN attachment_path VARCHAR(500);

INSERT INTO departments (dept_id, dept_name, office_location, budget_allocation) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_id, dept_name, office_location, budget_allocation) VALUES (2, 'Marketing', 'Building B', 250000.00);
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, job_title) VALUES (101, 1, 'John', 'Doe', 'john.doe@corp.com', 'Senior Developer');
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, job_title) VALUES (102, 1, 'Jane', 'Smith', 'jane.smith@corp.com', 'Lead Engineer');
INSERT INTO projects (project_id, project_name, dept_id, start_date, project_status) VALUES (5001, 'Cloud Migration', 1, '2023-01-01', 'Active');
INSERT INTO project_tasks (task_id, project_id, task_description, is_completed) VALUES (9001, 5001, 'Setup DB Cluster', FALSE);
INSERT INTO project_tasks (task_id, project_id, task_description, is_completed) VALUES (9002, 5001, 'Configure Networking', FALSE);
INSERT INTO project_tasks (task_id, project_id, task_description, is_completed) VALUES (9003, 5001, 'Migrate Data', FALSE);
INSERT INTO project_tasks (task_id, project_id, task_description, is_completed) VALUES (9004, 5001, 'Finalize Security', FALSE);
INSERT INTO project_tasks (task_id, project_id, task_description, is_completed) VALUES (9005, 5001, 'User Acceptance Test', FALSE);
INSERT INTO project_tasks (task_id, project_id, task_description, is_completed) VALUES (9006, 5001, 'Clean logs', FALSE);
INSERT INTO project_tasks (task_id, project_id, task_description, is_completed) VALUES (9007, 5001, 'Shutdown old servers', FALSE);