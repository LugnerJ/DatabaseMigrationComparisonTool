DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS user_audit_logs;
DROP TABLE IF EXISTS system_parameters;
DROP TABLE IF EXISTS employee_performance;
DROP TABLE IF EXISTS department_budgets;
DROP TABLE IF EXISTS audit_trails;
DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS reporting_user;

CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    cost_center_code VARCHAR(50)
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(15, 2),
    department_id INTEGER REFERENCES departments(department_id)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255),
    description TEXT,
    priority_level INTEGER
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    task_id INTEGER REFERENCES project_tasks(task_id),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE user_audit_logs (
    log_id SERIAL PRIMARY KEY,
    user_name VARCHAR(100),
    action_type VARCHAR(50),
    executed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE system_parameters (
    parameter_key VARCHAR(100) PRIMARY KEY,
    parameter_value VARCHAR(1000),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employee_performance (
    performance_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    review_date DATE,
    score INTEGER,
    comments TEXT
);

CREATE TABLE department_budgets (
    budget_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    fiscal_year INTEGER,
    amount NUMERIC(15, 2)
);

CREATE TABLE audit_trails (
    id SERIAL PRIMARY KEY,
    entity_name VARCHAR(100),
    entity_id INTEGER,
    change_details TEXT,
    changed_by VARCHAR(100)
);

INSERT INTO departments (name, location, cost_center_code) VALUES ('Engineering', 'Building A', 'ENG001');
INSERT INTO departments (name, location, cost_center_code) VALUES ('Sales', 'Building B', 'SLS001');
INSERT INTO departments (name, location, cost_center_code) VALUES ('HR', 'Building C', 'HR001');
INSERT INTO departments (name, location, cost_center_code) VALUES ('Marketing', 'Building D', 'MKT001');
INSERT INTO departments (name, location, cost_center_code) VALUES ('Finance', 'Building E', 'FIN001');

INSERT INTO employees (first_name, last_name, email, salary, department_id) VALUES ('John', 'Doe', 'john.doe@company.com', 85000, 1);
INSERT INTO employees (first_name, last_name, email, salary, department_id) VALUES ('Jane', 'Smith', 'jane.smith@company.com', 92000, 1);
INSERT INTO employees (first_name, last_name, email, salary, department_id) VALUES ('Alice', 'Brown', 'alice.brown@company.com', 75000, 2);
INSERT INTO employees (first_name, last_name, email, salary, department_id) VALUES ('Bob', 'White', 'bob.white@company.com', 65000, 3);
INSERT INTO employees (first_name, last_name, email, salary, department_id) VALUES ('Charlie', 'Green', 'charlie.green@company.com', 88000, 4);

INSERT INTO projects (project_name, start_date, status) VALUES ('Cloud Migration', '2023-01-01', 'Active');
INSERT INTO projects (project_name, start_date, status) VALUES ('Database Upgrade', '2023-06-01', 'In Progress');
INSERT INTO projects (project_name, start_date, status) VALUES ('Security Audit', '2024-01-01', 'Planned');

INSERT INTO project_tasks (project_id, title, description, priority_level) VALUES (1, 'Schema Design', 'Define tables', 1);
INSERT INTO project_tasks (project_id, title, description, priority_level) VALUES (1, 'Data Migration', 'Move data', 2);
INSERT INTO project_tasks (project_id, title, description, priority_level) VALUES (2, 'Patching', 'Apply security patches', 1);

GRANT SELECT ON ALL TABLES IN SCHEMA public TO reporting_user;
GRANT INSERT, UPDATE ON audit_trails TO migration_admin;
GRANT USAGE ON ALL SEQUENCES IN SCHEMA public TO reporting_user;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(3);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN office_number VARCHAR(20);
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE departments ADD COLUMN established_date DATE;
ALTER TABLE departments ADD COLUMN department_website VARCHAR(255);
ALTER TABLE departments ADD COLUMN internal_phone_extension VARCHAR(10);
ALTER TABLE departments ADD COLUMN head_count_limit INTEGER;
ALTER TABLE projects ADD COLUMN budget_total NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN primary_contact_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN project_lead_id INTEGER;
ALTER TABLE projects ADD COLUMN project_scope_details TEXT;
ALTER TABLE projects ADD COLUMN documentation_link VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN completion_percentage INTEGER;
ALTER TABLE project_tasks ADD COLUMN blocker_notes TEXT;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE system_parameters ADD COLUMN description TEXT;
ALTER TABLE system_parameters ADD COLUMN updated_by VARCHAR(100);
ALTER TABLE system_parameters ADD COLUMN access_level INTEGER;
ALTER TABLE system_parameters ADD COLUMN expiration_date TIMESTAMP;
ALTER TABLE system_parameters ADD COLUMN category VARCHAR(50);
ALTER TABLE employee_performance ADD COLUMN reviewer_id INTEGER;
ALTER TABLE employee_performance ADD COLUMN self_assessment TEXT;
ALTER TABLE employee_performance ADD COLUMN peer_feedback TEXT;
ALTER TABLE employee_performance ADD COLUMN goals_achieved BOOLEAN;
ALTER TABLE employee_performance ADD COLUMN training_recommendations TEXT;
ALTER TABLE department_budgets ADD COLUMN currency_code VARCHAR(3);
ALTER TABLE department_budgets ADD COLUMN adjustment_history TEXT;
ALTER TABLE department_budgets ADD COLUMN authorized_by VARCHAR(100);
ALTER TABLE department_budgets ADD COLUMN is_locked BOOLEAN DEFAULT FALSE;
ALTER TABLE department_budgets ADD COLUMN comments TEXT;
ALTER TABLE audit_trails ADD COLUMN timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE audit_trails ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE audit_trails ADD COLUMN session_id VARCHAR(100);
ALTER TABLE audit_trails ADD COLUMN module_affected VARCHAR(100);
ALTER TABLE audit_trails ADD COLUMN error_code VARCHAR(20)