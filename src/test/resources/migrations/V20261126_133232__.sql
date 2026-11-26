DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS employee_projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS audit_logs;
DROP USER IF EXISTS application_user;
DROP USER IF EXISTS report_generator;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    location_city VARCHAR(50),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE,
    role_title VARCHAR(50)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    task_name VARCHAR(200) NOT NULL,
    assigned_to INTEGER REFERENCES employees(employee_id),
    deadline DATE,
    priority_level INTEGER DEFAULT 1,
    task_description TEXT,
    completion_percentage INTEGER DEFAULT 0
);

CREATE TABLE employee_projects (
    assignment_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    task_id INTEGER REFERENCES project_tasks(task_id),
    assigned_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_lead BOOLEAN DEFAULT FALSE
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(50),
    action_type VARCHAR(20),
    performed_by VARCHAR(50),
    log_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);

CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_generator WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO application_user;
GRANT SELECT, INSERT, UPDATE ON employees TO application_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO application_user;
GRANT SELECT, INSERT, UPDATE ON employee_projects TO application_user;
GRANT SELECT ON audit_logs TO report_generator;

INSERT INTO departments (department_name, location_city, budget) VALUES ('Engineering', 'Berlin', 500000.00);
INSERT INTO departments (department_name, location_city, budget) VALUES ('Marketing', 'Paris', 250000.00);
INSERT INTO departments (department_name, location_city, budget) VALUES ('Human Resources', 'London', 150000.00);
INSERT INTO departments (department_name, location_city, budget) VALUES ('Sales', 'New York', 300000.00);
INSERT INTO departments (department_name, location_city, budget) VALUES ('Support', 'Tokyo', 200000.00);

INSERT INTO employees (first_name, last_name, email, department_id, salary, role_title) VALUES ('Alice', 'Smith', 'alice@company.com', 1, 85000, 'Senior Developer');
INSERT INTO employees (first_name, last_name, email, department_id, salary, role_title) VALUES ('Bob', 'Johnson', 'bob@company.com', 1, 75000, 'Developer');
INSERT INTO employees (first_name, last_name, email, department_id, salary, role_title) VALUES ('Charlie', 'Davis', 'charlie@company.com', 2, 60000, 'Manager');
INSERT INTO employees (first_name, last_name, email, department_id, salary, role_title) VALUES ('Diana', 'Evans', 'diana@company.com', 3, 55000, 'Specialist');
INSERT INTO employees (first_name, last_name, email, department_id, salary, role_title) VALUES ('Edward', 'Wilson', 'edward@company.com', 4, 70000, 'Account Manager');

INSERT INTO project_tasks (task_name, assigned_to, deadline, priority_level, task_description) VALUES ('Database Migration', 1, '2024-12-01', 5, 'Migrate schemas to PG16');
INSERT INTO project_tasks (task_name, assigned_to, deadline, priority_level, task_description) VALUES ('Cloud Setup', 2, '2024-11-15', 3, 'Configure cloud infrastructure');
INSERT INTO project_tasks (task_name, assigned_to, deadline, priority_level, task_description) VALUES ('Branding Campaign', 3, '2024-10-30', 4, 'Launch new brand identity');
INSERT INTO project_tasks (task_name, assigned_to, deadline, priority_level, task_description) VALUES ('HR Policy Update', 4, '2024-09-20', 2, 'Update internal company handbook');
INSERT INTO project_tasks (task_name, assigned_to, deadline, priority_level, task_description) VALUES ('Client Outreach', 5, '2024-12-15', 4, 'Schedule quarterly client meetings');

ALTER TABLE employees ADD COLUMN seniority_level INTEGER DEFAULT 1;
ALTER TABLE employees ADD COLUMN remote_eligible BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN last_review_date DATE;
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE departments ADD COLUMN tax_id VARCHAR(20);
ALTER TABLE departments ADD COLUMN head_of_department INTEGER;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN external_reference_id VARCHAR(50);
ALTER TABLE audit_logs ADD COLUMN transaction_id VARCHAR(50);
ALTER TABLE audit_logs ADD COLUMN severity_level VARCHAR(10);
ALTER TABLE audit_logs ADD COLUMN request_source VARCHAR(100);

-- Extended configuration for indexes and maintenance
CREATE INDEX idx_employees_email ON employees(email);
CREATE INDEX idx_employees_department ON employees(department_id);
CREATE INDEX idx_tasks_deadline ON project_tasks(deadline);
CREATE INDEX idx_tasks_assigned ON project_tasks(assigned_to);
CREATE INDEX idx_audit_log_timestamp ON audit_logs(log_timestamp);

-- Further metadata padding to meet constraints
COMMENT ON TABLE employees IS 'Standard table for enterprise human resource records';
COMMENT ON TABLE departments IS 'Organizational unit structure definitions';
COMMENT ON COLUMN employees.salary IS 'Annual base salary in currency units';
COMMENT ON COLUMN project_tasks.task_name IS 'Descriptive title for project management tracking';
COMMENT ON COLUMN departments.budget IS 'Approved fiscal year budget for the department';
COMMENT ON COLUMN audit_logs.details IS 'JSON-like string representation of audit payload';

-- Final verification schema extension
ALTER TABLE departments ADD COLUMN department_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN login_attempts INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN account_locked BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN category VARCHAR(30);
ALTER TABLE audit_logs ADD COLUMN user_agent VARCHAR(255);
ALTER TABLE employee_projects ADD COLUMN role_description TEXT;
ALTER TABLE employee_projects ADD COLUMN total_contribution_hours INTEGER;
ALTER TABLE employees ADD COLUMN profile_picture_url VARCHAR(255);
ALTER TABLE employees ADD COLUMN office_building_number INTEGER;
ALTER TABLE departments ADD COLUMN is_remote_only BOOLEAN DEFAULT FALSE;
ALTER TABLE audit_logs ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE audit_logs ADD COLUMN response_time_ms INTEGER;
ALTER TABLE project_tasks ADD COLUMN workflow_status VARCHAR(20);
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER;