DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS user_logs;
DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    manager_name VARCHAR(255),
    description TEXT
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary INTEGER,
    job_title VARCHAR(100),
    phone_number VARCHAR(20),
    address_street VARCHAR(255),
    address_city VARCHAR(100),
    is_full_time BOOLEAN DEFAULT TRUE,
    emergency_contact VARCHAR(255)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    budget_allocated INTEGER,
    status VARCHAR(50),
    priority_level INTEGER,
    owner_id INTEGER REFERENCES employees(employee_id),
    notes TEXT
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    complexity_score INTEGER,
    task_description TEXT
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description VARCHAR(255),
    assigned_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_lead BOOLEAN DEFAULT FALSE,
    allocation_percentage INTEGER
);

CREATE TABLE user_logs (
    log_id SERIAL PRIMARY KEY,
    username VARCHAR(100),
    action_type VARCHAR(50),
    target_table VARCHAR(50),
    timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    ip_address VARCHAR(45),
    details TEXT
);

CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO migration_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO migration_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO migration_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO migration_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO migration_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON user_logs TO migration_admin;

GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;
GRANT SELECT ON project_assignments TO data_analyst;
GRANT SELECT ON user_logs TO data_analyst;

INSERT INTO departments (department_id, name, budget, location, manager_name, description) VALUES (1, 'Engineering', 5000000, 'New York', 'Alice Smith', 'Core Software Development');
INSERT INTO departments (department_id, name, budget, location, manager_name, description) VALUES (2, 'HR', 1000000, 'San Francisco', 'Bob Jones', 'Human Resources Operations');
INSERT INTO departments (department_id, name, budget, location, manager_name, description) VALUES (3, 'Marketing', 2500000, 'London', 'Charlie Brown', 'Global Marketing Strategy');

INSERT INTO employees (employee_id, department_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (1, 1, 'John', 'Doe', 'jdoe@corp.com', '2020-01-15', 90000, 'Senior Developer');
INSERT INTO employees (employee_id, department_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (2, 1, 'Jane', 'Smith', 'jsmith@corp.com', '2021-03-22', 95000, 'Lead Developer');
INSERT INTO employees (employee_id, department_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (3, 2, 'Emily', 'Davis', 'edavis@corp.com', '2019-06-10', 75000, 'HR Manager');

INSERT INTO projects (project_id, name, start_date, end_date, budget_allocated, status, priority_level, owner_id) VALUES (101, 'Cloud Migration', '2023-01-01', '2023-12-31', 500000, 'IN_PROGRESS', 1, 2);
INSERT INTO projects (project_id, name, start_date, end_date, budget_allocated, status, priority_level, owner_id) VALUES (102, 'Internal Audit', '2023-05-01', '2023-08-01', 50000, 'PENDING', 2, 3);

INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, due_date, estimated_hours, actual_hours, complexity_score) VALUES (1, 101, 'Database Schema Setup', 1, '2023-02-01', 40, 35, 5);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, due_date, estimated_hours, actual_hours, complexity_score) VALUES (2, 101, 'API Integration', 2, '2023-03-01', 80, 78, 8);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, due_date, estimated_hours, actual_hours, complexity_score) VALUES (3, 102, 'Employee Records Review', 3, '2023-06-01', 20, 22, 3);

INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_description, is_lead, allocation_percentage) VALUES (1, 101, 1, 'Backend Developer', FALSE, 100);
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_description, is_lead, allocation_percentage) VALUES (2, 101, 2, 'Lead Architect', TRUE, 100);
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_description, is_lead, allocation_percentage) VALUES (3, 102, 3, 'Project Coordinator', TRUE, 50);

INSERT INTO user_logs (username, action_type, target_table, details) VALUES ('admin', 'CREATE', 'departments', 'Created core departments');
INSERT INTO user_logs (username, action_type, target_table, details) VALUES ('admin', 'CREATE', 'employees', 'Added initial employee workforce');
INSERT INTO user_logs (username, action_type, target_table, details) VALUES ('admin', 'CREATE', 'projects', 'Initialized new corporate projects');
INSERT INTO user_logs (username, action_type, target_table, details) VALUES ('admin', 'CREATE', 'project_tasks', 'Defined baseline project tasks');
INSERT INTO user_logs (username, action_type, target_table, details) VALUES ('admin', 'CREATE', 'project_assignments', 'Linked employees to project assignments');

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE departments ADD COLUMN retention_policy VARCHAR(100);
ALTER TABLE departments ADD COLUMN region_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN legacy_system_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN department_head_id INTEGER;
ALTER TABLE employees ADD COLUMN last_review_date DATE;
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN health_insurance_id VARCHAR(100);
ALTER TABLE projects ADD COLUMN sponsor_department_id INTEGER;
ALTER TABLE projects ADD COLUMN secondary_contact_id INTEGER;
ALTER TABLE projects ADD COLUMN project_logo_url VARCHAR(255);
ALTER TABLE projects ADD COLUMN cloud_provider VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN quality_assurance_passed BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN bug_count INTEGER;
ALTER TABLE project_tasks ADD COLUMN deployment_env VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN documentation_url VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN previous_assignment_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN performance_rating INTEGER;
ALTER TABLE project_assignments ADD COLUMN clearance_level INTEGER;
ALTER TABLE project_assignments ADD COLUMN team_name VARCHAR(100);