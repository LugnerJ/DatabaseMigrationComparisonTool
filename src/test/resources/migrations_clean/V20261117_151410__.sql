DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS company_departments;
DROP TABLE IF EXISTS company_details;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS application_user;
DROP USER IF EXISTS audit_service;

CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER audit_service WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE company_details (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    tax_id VARCHAR(50) UNIQUE NOT NULL,
    founded_date DATE DEFAULT CURRENT_DATE,
    headquarters_city VARCHAR(100),
    is_active BOOLEAN DEFAULT TRUE,
    annual_revenue NUMERIC(15, 2),
    registration_number VARCHAR(100)
);

CREATE TABLE company_departments (
    id SERIAL PRIMARY KEY,
    company_id INTEGER REFERENCES company_details(id),
    name VARCHAR(100) NOT NULL,
    floor_number INTEGER,
    budget_limit NUMERIC(12, 2)
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES company_departments(id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary INTEGER,
    job_title VARCHAR(100),
    is_manager BOOLEAN DEFAULT FALSE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    description TEXT,
    start_date DATE,
    deadline DATE,
    priority_level INTEGER DEFAULT 1,
    status_code VARCHAR(20) DEFAULT 'OPEN'
);

CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_description VARCHAR(100)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES employees(id),
    task_name VARCHAR(255),
    estimated_hours INTEGER,
    actual_hours INTEGER,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(id),
    author_id INTEGER REFERENCES employees(id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    dept_id INTEGER REFERENCES company_departments(id),
    assignment_date DATE DEFAULT CURRENT_DATE
);

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO application_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO audit_service;

INSERT INTO company_details (name, tax_id, headquarters_city, annual_revenue) VALUES ('Global Tech Solutions', 'TX123456789', 'Berlin', 5000000.00);
INSERT INTO company_departments (company_id, name, floor_number, budget_limit) VALUES (1, 'Engineering', 2, 100000.00);
INSERT INTO company_departments (company_id, name, floor_number, budget_limit) VALUES (1, 'Marketing', 1, 50000.00);
INSERT INTO employees (department_id, first_name, last_name, email, job_title) VALUES (1, 'Alice', 'Smith', 'alice@company.com', 'Lead Developer');
INSERT INTO employees (department_id, first_name, last_name, email, job_title) VALUES (1, 'Bob', 'Jones', 'bob@company.com', 'System Admin');
INSERT INTO projects (title, description, priority_level) VALUES ('Cloud Migration', 'Moving infrastructure to AWS', 1);
INSERT INTO project_members (project_id, employee_id, role_description) VALUES (1, 1, 'Project Manager');
INSERT INTO project_tasks (project_id, assigned_to, task_name, estimated_hours) VALUES (1, 2, 'Setup VPC', 20);
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'Initial setup started');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(255);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN complexity_score INTEGER;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15,2);
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE projects ADD COLUMN client_reference VARCHAR(50);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE company_details ADD COLUMN registration_country VARCHAR(100);
ALTER TABLE company_details ADD COLUMN parent_company_name VARCHAR(255);
ALTER TABLE company_details ADD COLUMN website_url VARCHAR(255);
ALTER TABLE company_details ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE company_details ADD COLUMN office_phone VARCHAR(20);
ALTER TABLE company_departments ADD COLUMN manager_name VARCHAR(255);
ALTER TABLE company_departments ADD COLUMN meeting_room_id VARCHAR(10);
ALTER TABLE company_departments ADD COLUMN is_remote_friendly BOOLEAN DEFAULT TRUE;
ALTER TABLE company_departments ADD COLUMN core_business_hours_start TIME;
ALTER TABLE company_departments ADD COLUMN core_business_hours_end TIME;
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE project_tasks ADD COLUMN priority_value VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN blocker_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN last_updated_by VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN approved_by_manager_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN billing_code VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN contractual_obligation_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN project_phase VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN internal_audit_required BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN is_internal_note BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN severity_level INTEGER;
ALTER TABLE task_comments ADD COLUMN resolution_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN parent_comment_id INTEGER;
ALTER TABLE task_comments ADD COLUMN attachment_path VARCHAR(255);
ALTER TABLE employees ADD COLUMN status VARCHAR(20);
ALTER TABLE employees ADD COLUMN profile_summary TEXT;
ALTER TABLE employees ADD COLUMN years_of_experience INTEGER;
ALTER TABLE employees ADD COLUMN current_project_count INTEGER;
ALTER TABLE employees ADD COLUMN security_clearance_level VARCHAR(50);