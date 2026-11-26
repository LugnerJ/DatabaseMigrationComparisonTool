DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS company_departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS manager_user;
DROP USER IF EXISTS dev_user;

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    is_active BOOLEAN DEFAULT TRUE,
    salary_grade INTEGER
);

CREATE TABLE company_departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(150) NOT NULL,
    department_code VARCHAR(20) UNIQUE NOT NULL,
    manager_id INTEGER REFERENCES employees(employee_id),
    budget_limit NUMERIC(15, 2)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    department_id INTEGER REFERENCES company_departments(department_id),
    status VARCHAR(50)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role VARCHAR(100),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    description TEXT,
    priority INTEGER,
    assigned_to INTEGER REFERENCES employees(employee_id),
    deadline DATE,
    completed BOOLEAN DEFAULT FALSE
);

CREATE USER manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER dev_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO manager_user;
GRANT SELECT ON employees, company_departments, projects, project_tasks TO dev_user;

INSERT INTO employees (first_name, last_name, email, salary_grade) VALUES ('John', 'Doe', 'john.doe@example.com', 5);
INSERT INTO employees (first_name, last_name, email, salary_grade) VALUES ('Jane', 'Smith', 'jane.smith@example.com', 8);
INSERT INTO company_departments (department_name, department_code, manager_id, budget_limit) VALUES ('Engineering', 'ENG001', 2, 500000.00);
INSERT INTO projects (project_name, start_date, department_id, status) VALUES ('Database Migration', '2023-10-01', 1, 'In-Progress');
INSERT INTO project_tasks (project_id, task_name, description, priority, assigned_to, deadline) VALUES (1, 'Schema Design', 'Define table structures', 1, 1, '2023-12-01');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN performance_rating INTEGER;
ALTER TABLE employees ADD COLUMN certifications TEXT;

ALTER TABLE projects ADD COLUMN project_manager_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE projects ADD COLUMN funding_source VARCHAR(255);
ALTER TABLE projects ADD COLUMN risk_assessment TEXT;
ALTER TABLE projects ADD COLUMN security_classification VARCHAR(50);

ALTER TABLE company_departments ADD COLUMN floor_number INTEGER;
ALTER TABLE company_departments ADD COLUMN office_number VARCHAR(10);
ALTER TABLE company_departments ADD COLUMN building_name VARCHAR(100);
ALTER TABLE company_departments ADD COLUMN shift_pattern VARCHAR(50);
ALTER TABLE company_departments ADD COLUMN contact_extension VARCHAR(10);

ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN blocker_notes TEXT;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER REFERENCES project_tasks(task_id);

INSERT INTO employees (first_name, last_name, email, salary_grade) VALUES ('Alice', 'Brown', 'alice.b@example.com', 4);
INSERT INTO employees (first_name, last_name, email, salary_grade) VALUES ('Bob', 'White', 'bob.w@example.com', 3);
INSERT INTO employees (first_name, last_name, email, salary_grade) VALUES ('Charlie', 'Black', 'charlie.b@example.com', 2);
INSERT INTO company_departments (department_name, department_code, manager_id, budget_limit) VALUES ('HR', 'HR001', 1, 100000.00);
INSERT INTO projects (project_name, start_date, department_id, status) VALUES ('Staff Audit', '2023-11-01', 2, 'Pending');
INSERT INTO project_tasks (project_id, task_name, description, priority, assigned_to, deadline) VALUES (2, 'Review', 'Check logs', 2, 3, '2023-12-15');
INSERT INTO project_tasks (project_id, task_name, description, priority, assigned_to, deadline) VALUES (2, 'Submit', 'File report', 1, 4, '2023-12-20');
INSERT INTO project_tasks (project_id, task_name, description, priority, assigned_to, deadline) VALUES (2, 'Archive', 'Clean up', 3, 5, '2023-12-25');
INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 1, 'Developer');
INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 2, 'Lead');
INSERT INTO project_members (project_id, employee_id, role) VALUES (2, 3, 'Analyst');

ALTER TABLE project_members ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE project_members ADD COLUMN assigned_node_id INTEGER;
ALTER TABLE project_members ADD COLUMN remote_access_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN time_allocation_pct INTEGER;
ALTER TABLE project_members ADD COLUMN hardware_id VARCHAR(50);

ALTER TABLE employees ADD COLUMN bank_account_number VARCHAR(30);
ALTER TABLE employees ADD COLUMN tax_id_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN health_insurance_id VARCHAR(50);

ALTER TABLE projects ADD COLUMN internal_code_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN cloud_provider_alias VARCHAR(100);
ALTER TABLE projects ADD COLUMN vpn_access_required BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN data_retention_period_days INTEGER;
ALTER TABLE projects ADD COLUMN audit_trail_log_path TEXT;

ALTER TABLE company_departments ADD COLUMN region_code VARCHAR(10);
ALTER TABLE company_departments ADD COLUMN time_zone_id VARCHAR(50);
ALTER TABLE company_departments ADD COLUMN fiscal_year_start_month INTEGER;
ALTER TABLE company_departments ADD COLUMN audit_required BOOLEAN DEFAULT TRUE;
ALTER TABLE company_departments ADD COLUMN primary_vendor_name VARCHAR(100);

ALTER TABLE project_tasks ADD COLUMN validation_checksum VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN git_commit_hash VARCHAR(64);
ALTER TABLE project_tasks ADD COLUMN error_log_count INTEGER;
ALTER TABLE project_tasks ADD COLUMN last_modified_by INTEGER;
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;