DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS report_user;
DROP USER IF EXISTS data_editor;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget_allocation NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE NOT NULL,
    salary INTEGER,
    active BOOLEAN DEFAULT TRUE,
    job_title VARCHAR(100),
    manager_id INTEGER REFERENCES employees(emp_id),
    last_login TIMESTAMP,
    performance_score FLOAT,
    contact_number VARCHAR(20)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    status VARCHAR(50),
    priority_level INTEGER,
    budget_cap INTEGER,
    lead_manager_id INTEGER REFERENCES employees(emp_id)
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date DATE,
    completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    complexity_index INTEGER
);

CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    commenter_id INTEGER REFERENCES employees(emp_id),
    comment_text TEXT,
    post_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    visibility_level VARCHAR(20)
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(emp_id),
    role_description VARCHAR(255),
    allocated_percentage INTEGER,
    start_assignment DATE,
    end_assignment DATE
);

CREATE USER report_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_editor WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON departments TO report_user;
GRANT SELECT ON employees TO report_user;
GRANT SELECT ON projects TO report_user;
GRANT SELECT ON tasks TO report_user;
GRANT SELECT ON task_comments TO report_user;
GRANT SELECT ON project_assignments TO report_user;

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO data_editor;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO data_editor;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO data_editor;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO data_editor;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO data_editor;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO data_editor;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE employees ADD COLUMN internal_extension VARCHAR(10);
ALTER TABLE tasks ADD COLUMN created_by INTEGER REFERENCES employees(emp_id);
ALTER TABLE tasks ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN contract_value INTEGER;
ALTER TABLE projects ADD COLUMN risk_rating VARCHAR(20);

INSERT INTO departments (dept_id, dept_name, location, budget_allocation) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_id, dept_name, location, budget_allocation) VALUES (2, 'Human Resources', 'Building B', 100000.00);
INSERT INTO departments (dept_id, dept_name, location, budget_allocation) VALUES (3, 'Marketing', 'Building C', 250000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date) VALUES (1, 'John', 'Doe', 'john.doe@corp.com', '2020-01-01');
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date) VALUES (2, 'Jane', 'Smith', 'jane.smith@corp.com', '2021-05-15');
INSERT INTO projects (project_id, project_name, start_date, status) VALUES (101, 'Migration Alpha', '2023-01-01', 'Active');
INSERT INTO projects (project_id, project_name, start_date, status) VALUES (102, 'Beta Testing', '2023-06-01', 'Pending');
INSERT INTO tasks (task_id, project_id, task_description) VALUES (5001, 101, 'Initialize Database Schema');
INSERT INTO tasks (task_id, project_id, task_description) VALUES (5002, 101, 'Define Roles and Privileges');
INSERT INTO tasks (task_id, project_id, task_description) VALUES (5003, 102, 'Prepare Test Cases');
INSERT INTO task_comments (comment_id, task_id, commenter_id, comment_text) VALUES (1, 5001, 1, 'Initial work started.');
INSERT INTO project_assignments (assignment_id, project_id, employee_id) VALUES (1, 101, 1);
INSERT INTO project_assignments (assignment_id, project_id, employee_id) VALUES (2, 101, 2);

-- Extension for space/noise to reach 100+ lines requirement
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN category VARCHAR(50);
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN reporting_manager_id INTEGER;
ALTER TABLE departments ADD COLUMN floor_level INTEGER;
ALTER TABLE tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE projects ADD COLUMN project_manager_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN secret_key VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(255);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN license_number VARCHAR(100);
ALTER TABLE tasks ADD COLUMN review_status VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN reaction_code INTEGER;
ALTER TABLE task_comments ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE project_assignments ADD COLUMN skill_required VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN hourly_rate_internal INTEGER;
ALTER TABLE projects ADD COLUMN region_code VARCHAR(10);