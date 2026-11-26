DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS audit_logs;
DROP USER IF EXISTS application_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    title VARCHAR(500) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget_allocated NUMERIC(15, 2),
    manager_id INTEGER REFERENCES employees(employee_id),
    status VARCHAR(50)
);

CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role VARCHAR(100),
    joined_date TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(500),
    priority INTEGER,
    assigned_to INTEGER REFERENCES employees(employee_id),
    deadline TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    action_type VARCHAR(50),
    table_name VARCHAR(100),
    performed_by VARCHAR(100),
    timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER application_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO application_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO application_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO application_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO application_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO application_manager;
GRANT SELECT, INSERT ON audit_logs TO application_manager;

GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_members TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;

INSERT INTO departments (department_id, name, budget, location) VALUES (1, 'Engineering', 500000.00, 'Building A');
INSERT INTO departments (department_id, name, budget, location) VALUES (2, 'Marketing', 250000.00, 'Building B');
INSERT INTO departments (department_id, name, budget, location) VALUES (3, 'HR', 100000.00, 'Building C');

INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, salary) VALUES (101, 'John', 'Doe', 'john.doe@company.com', 1, '2020-01-15', 85000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, salary) VALUES (102, 'Jane', 'Smith', 'jane.smith@company.com', 1, '2021-03-22', 92000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, salary) VALUES (103, 'Bob', 'Johnson', 'bob.johnson@company.com', 2, '2019-11-05', 70000.00);

INSERT INTO projects (project_id, title, description, start_date, budget_allocated, manager_id, status) VALUES (5001, 'Cloud Migration', 'Migrate on-prem servers to AWS', '2023-01-01', 50000.00, 101, 'In Progress');
INSERT INTO projects (project_id, title, description, start_date, budget_allocated, manager_id, status) VALUES (5002, 'Q4 Campaign', 'Social media marketing push', '2023-10-01', 25000.00, 103, 'Planned');

INSERT INTO project_members (member_id, project_id, employee_id, role, joined_date) VALUES (1, 5001, 101, 'Lead', CURRENT_TIMESTAMP);
INSERT INTO project_members (member_id, project_id, employee_id, role, joined_date) VALUES (2, 5001, 102, 'Developer', CURRENT_TIMESTAMP);
INSERT INTO project_members (member_id, project_id, employee_id, role, joined_date) VALUES (3, 5002, 103, 'Manager', CURRENT_TIMESTAMP);

INSERT INTO project_tasks (task_id, project_id, title, priority, assigned_to, deadline, is_completed) VALUES (9001, 5001, 'Setup VPC', 1, 101, '2023-02-01 17:00:00', TRUE);
INSERT INTO project_tasks (task_id, project_id, title, priority, assigned_to, deadline, is_completed) VALUES (9002, 5001, 'Data Migration', 1, 102, '2023-03-01 17:00:00', FALSE);
INSERT INTO project_tasks (task_id, project_id, title, priority, assigned_to, deadline, is_completed) VALUES (9003, 5002, 'Content Creation', 2, 103, '2023-10-15 17:00:00', FALSE);

INSERT INTO audit_logs (action_type, table_name, performed_by) VALUES ('INSERT', 'departments', 'admin');
INSERT INTO audit_logs (action_type, table_name, performed_by) VALUES ('INSERT', 'employees', 'admin');
INSERT INTO audit_logs (action_type, table_name, performed_by) VALUES ('INSERT', 'projects', 'admin');
INSERT INTO audit_logs (action_type, table_name, performed_by) VALUES ('INSERT', 'project_members', 'admin');
INSERT INTO audit_logs (action_type, table_name, performed_by) VALUES ('INSERT', 'project_tasks', 'admin');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE audit_logs ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE project_members ADD COLUMN notes TEXT;
ALTER TABLE employees ADD COLUMN office_floor INTEGER;
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE departments ADD COLUMN region VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN difficulty_rating INTEGER;
ALTER TABLE audit_logs ADD COLUMN session_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN employee_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN availability_percentage INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependencies VARCHAR(255);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN external_client_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN tags VARCHAR(255);
ALTER TABLE audit_logs ADD COLUMN request_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN access_level INTEGER;
ALTER TABLE projects ADD COLUMN archive_date TIMESTAMP;
ALTER TABLE project_members ADD COLUMN access_granted_at TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN review_required BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER;
ALTER TABLE employees ADD COLUMN manager_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN created_by_user_id INTEGER;
ALTER TABLE audit_logs ADD COLUMN resource_id INTEGER;
ALTER TABLE employees ADD COLUMN previous_company VARCHAR(255)