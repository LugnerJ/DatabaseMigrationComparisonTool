DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_logs;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS api_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    location VARCHAR(100),
    is_active BOOLEAN DEFAULT TRUE,
    manager_id INTEGER
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE,
    salary INTEGER,
    job_title VARCHAR(50),
    is_full_time BOOLEAN,
    performance_score INTEGER,
    skills TEXT[],
    emergency_contact_name VARCHAR(200),
    emergency_contact_phone VARCHAR(50)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    priority INTEGER,
    status VARCHAR(50),
    owner_id INTEGER REFERENCES employees(id),
    budget_allocated INTEGER,
    client_name VARCHAR(200),
    tags TEXT[]
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES employees(id),
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours NUMERIC(5, 2),
    actual_hours NUMERIC(5, 2),
    complexity_level INTEGER,
    notes TEXT
);

CREATE TABLE task_logs (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    log_entry TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    author_id INTEGER REFERENCES employees(id),
    system_event BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_description VARCHAR(100),
    hours_allocated NUMERIC(5, 2),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE USER api_user WITH PASSWORD 'iAmAHighlySecure!Password!';

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO manager_role;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO developer_role;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO manager_role;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO developer_role;
GRANT SELECT ON departments, employees, projects, tasks TO api_user;

INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000.00, 'Building A');
INSERT INTO departments (name, budget, location) VALUES ('Human Resources', 150000.00, 'Building B');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 300000.00, 'Building C');
INSERT INTO departments (name, budget, location) VALUES ('Finance', 250000.00, 'Building D');

INSERT INTO employees (first_name, last_name, email, department_id, job_title) VALUES ('Alice', 'Smith', 'alice@company.com', 1, 'Senior Dev');
INSERT INTO employees (first_name, last_name, email, department_id, job_title) VALUES ('Bob', 'Jones', 'bob@company.com', 1, 'Junior Dev');
INSERT INTO employees (first_name, last_name, email, department_id, job_title) VALUES ('Charlie', 'Brown', 'charlie@company.com', 2, 'HR Lead');

INSERT INTO projects (title, description, priority, status) VALUES ('Cloud Migration', 'Migrate on-prem to cloud', 1, 'In Progress');
INSERT INTO projects (title, description, priority, status) VALUES ('Website Redesign', 'Update UI components', 2, 'Planned');

INSERT INTO tasks (project_id, title, assigned_to, estimated_hours) VALUES (1, 'Setup VPC', 1, 10.5);
INSERT INTO tasks (project_id, title, assigned_to, estimated_hours) VALUES (1, 'Configure Load Balancer', 2, 8.0);
INSERT INTO tasks (project_id, title, assigned_to, estimated_hours) VALUES (2, 'Design Homepage', 1, 15.0);

INSERT INTO project_assignments (project_id, employee_id, role_description, hours_allocated) VALUES (1, 1, 'Lead', 40.0);
INSERT INTO project_assignments (project_id, employee_id, role_description, hours_allocated) VALUES (1, 2, 'Support', 20.0);

INSERT INTO task_logs (task_id, log_entry, author_id) VALUES (1, 'Initial setup completed', 1);
INSERT INTO task_logs (task_id, log_entry, author_id) VALUES (2, 'Started load balancer configs', 2);

ALTER TABLE employees ADD COLUMN last_login_ip VARCHAR(45);
ALTER TABLE employees ADD COLUMN is_locked BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN internal_rank INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE tasks ADD COLUMN severity VARCHAR(20);
ALTER TABLE tasks ADD COLUMN impact_score NUMERIC(3, 1);
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE task_logs ADD COLUMN severity_level INTEGER;
ALTER TABLE employees ADD COLUMN office_number INTEGER;
ALTER TABLE projects ADD COLUMN version_number VARCHAR(10);
ALTER TABLE tasks ADD COLUMN ticket_reference VARCHAR(50);
ALTER TABLE employees ADD COLUMN certification_count INTEGER;
ALTER TABLE departments ADD COLUMN region_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN stakeholder_email VARCHAR(255);
ALTER TABLE tasks ADD COLUMN retry_count INTEGER DEFAULT 0;
ALTER TABLE task_logs ADD COLUMN request_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN profile_picture_url VARCHAR(500);
ALTER TABLE departments ADD COLUMN head_of_department_id INTEGER;
ALTER TABLE projects ADD COLUMN approval_date TIMESTAMP;
ALTER TABLE tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE task_logs ADD COLUMN execution_time_ms INTEGER;
ALTER TABLE employees ADD COLUMN timezone VARCHAR(50);
ALTER TABLE departments ADD COLUMN extension_number VARCHAR(10);
ALTER TABLE projects ADD COLUMN business_unit VARCHAR(50);
ALTER TABLE tasks ADD COLUMN completion_percentage INTEGER;
ALTER TABLE task_logs ADD COLUMN client_ip VARCHAR(45);
ALTER TABLE employees ADD COLUMN contract_type VARCHAR(20);
ALTER TABLE departments ADD COLUMN fiscal_year_start DATE;
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE tasks ADD COLUMN archived_date TIMESTAMP;
ALTER TABLE task_logs ADD COLUMN session_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_level VARCHAR(20);
ALTER TABLE departments ADD COLUMN compliance_status VARCHAR(50);
ALTER TABLE projects ADD COLUMN parent_project_id INTEGER;
ALTER TABLE tasks ADD COLUMN validation_code VARCHAR(20);
ALTER TABLE task_logs ADD COLUMN trace_id VARCHAR(100);