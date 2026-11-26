DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS system_logs;
DROP USER IF EXISTS app_user_read;
DROP USER IF EXISTS app_user_write;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    department_id INTEGER,
    salary INTEGER,
    hire_date DATE,
    is_active BOOLEAN DEFAULT TRUE,
    FOREIGN KEY (department_id) REFERENCES departments(department_id)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER,
    budget INTEGER,
    FOREIGN KEY (manager_id) REFERENCES employees(employee_id)
);

CREATE TABLE project_members (
    project_id INTEGER,
    employee_id INTEGER,
    role VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, employee_id),
    FOREIGN KEY (project_id) REFERENCES projects(project_id),
    FOREIGN KEY (employee_id) REFERENCES employees(employee_id)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER,
    task_description TEXT,
    priority INTEGER,
    status VARCHAR(50),
    due_date DATE,
    FOREIGN KEY (project_id) REFERENCES projects(project_id)
);

CREATE TABLE system_logs (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(50),
    event_message TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    severity_level INTEGER
);

CREATE USER app_user_read WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user_write WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_user_read;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_user_write;

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'Building A', 500000);
INSERT INTO departments (name, location, budget) VALUES ('HR', 'Building B', 100000);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'Building C', 200000);

INSERT INTO employees (first_name, last_name, email, department_id, salary, hire_date) VALUES ('Alice', 'Smith', 'alice@company.com', 1, 95000, '2020-01-15');
INSERT INTO employees (first_name, last_name, email, department_id, salary, hire_date) VALUES ('Bob', 'Jones', 'bob@company.com', 1, 85000, '2021-03-22');
INSERT INTO employees (first_name, last_name, email, department_id, salary, hire_date) VALUES ('Charlie', 'Brown', 'charlie@company.com', 2, 70000, '2019-11-05');

INSERT INTO projects (project_name, start_date, end_date, manager_id, budget) VALUES ('Cloud Migration', '2023-01-01', '2023-12-31', 1, 150000);
INSERT INTO projects (project_name, start_date, end_date, manager_id, budget) VALUES ('Mobile App', '2023-06-01', '2024-06-01', 2, 250000);

INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 1, 'Lead');
INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 2, 'Developer');
INSERT INTO project_members (project_id, employee_id, role) VALUES (2, 2, 'Lead');

INSERT INTO project_tasks (project_id, task_description, priority, status) VALUES (1, 'Setup Database', 1, 'Completed');
INSERT INTO project_tasks (project_id, task_description, priority, status) VALUES (1, 'Configure Networking', 2, 'In Progress');
INSERT INTO project_tasks (project_id, task_description, priority, status) VALUES (2, 'Design UI', 1, 'Pending');

INSERT INTO system_logs (event_type, event_message, severity_level) VALUES ('INFO', 'Database initialized', 1);
INSERT INTO system_logs (event_type, event_message, severity_level) VALUES ('WARNING', 'High memory usage detected', 2);
INSERT INTO system_logs (event_type, event_message, severity_level) VALUES ('ERROR', 'Connection failure to external API', 3);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN status VARCHAR(20);
ALTER TABLE system_logs ADD COLUMN user_id INTEGER;
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN assigned_to INTEGER;
ALTER TABLE employees ADD COLUMN bonus_percentage NUMERIC(5, 2);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE system_logs ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN hours_worked INTEGER;
ALTER TABLE departments ADD COLUMN extension_number VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE system_logs ADD COLUMN session_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN skills TEXT;
ALTER TABLE projects ADD COLUMN git_repository_url TEXT;
ALTER TABLE project_members ADD COLUMN leave_date DATE;
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE system_logs ADD COLUMN module_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE projects ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE project_members ADD COLUMN is_active BOOLEAN;
ALTER TABLE departments ADD COLUMN department_head_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN reviewer_id INTEGER;
ALTER TABLE system_logs ADD COLUMN transaction_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN employment_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN priority_score INTEGER;
ALTER TABLE project_members ADD COLUMN work_location VARCHAR(100);
ALTER TABLE departments ADD COLUMN active_flag BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN notes TEXT;
ALTER TABLE system_logs ADD COLUMN request_method VARCHAR(10);
ALTER TABLE employees ADD COLUMN internal_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN deployment_environment VARCHAR(50);
ALTER TABLE project_members ADD COLUMN performance_rating INTEGER;
ALTER TABLE departments ADD COLUMN accounting_code VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN is_milestone BOOLEAN;
ALTER TABLE system_logs ADD COLUMN response_time_ms INTEGER;
ALTER TABLE employees ADD COLUMN supervisor_id INTEGER;
ALTER TABLE projects ADD COLUMN architecture_type VARCHAR(50);
ALTER TABLE project_members ADD COLUMN access_level VARCHAR(50);
ALTER TABLE departments ADD COLUMN building_code VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN tags TEXT;
ALTER TABLE system_logs ADD COLUMN source_application VARCHAR(100);
ALTER TABLE employees ADD COLUMN years_of_experience INTEGER;
ALTER TABLE projects ADD COLUMN technology_stack TEXT;
ALTER TABLE project_members ADD COLUMN approval_status VARCHAR(50);
ALTER TABLE departments ADD COLUMN regional_office_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN creation_source VARCHAR(50);
ALTER TABLE system_logs ADD COLUMN error_code VARCHAR(20)