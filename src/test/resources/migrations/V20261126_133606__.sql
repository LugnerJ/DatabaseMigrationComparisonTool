DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS department_employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS company_metadata;
DROP USER IF EXISTS application_user;
DROP USER IF EXISTS report_viewer;
CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE company_metadata (
    id SERIAL PRIMARY KEY,
    company_name VARCHAR(255) NOT NULL,
    founded_date DATE,
    tax_id VARCHAR(50),
    is_active BOOLEAN DEFAULT TRUE,
    last_audit_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary NUMERIC(12, 2),
    is_manager BOOLEAN DEFAULT FALSE,
    office_location VARCHAR(100)
);
CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(150) UNIQUE NOT NULL,
    floor_number INTEGER,
    head_employee_id INTEGER REFERENCES employees(employee_id)
);
CREATE TABLE department_employees (
    mapping_id SERIAL PRIMARY KEY,
    dept_id INTEGER NOT NULL REFERENCES departments(dept_id),
    employee_id INTEGER NOT NULL REFERENCES employees(employee_id),
    assignment_date DATE DEFAULT CURRENT_DATE
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned'
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    task_description TEXT,
    priority_level INTEGER DEFAULT 1,
    assigned_employee_id INTEGER REFERENCES employees(employee_id),
    due_date TIMESTAMP
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER NOT NULL REFERENCES project_tasks(task_id),
    comment_text TEXT,
    author_id INTEGER REFERENCES employees(employee_id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    employee_id INTEGER NOT NULL REFERENCES employees(employee_id),
    role_description VARCHAR(200)
);
INSERT INTO employees (first_name, last_name, email, hire_date, salary) VALUES ('John', 'Doe', 'john.doe@example.com', '2020-01-01', 75000.00);
INSERT INTO employees (first_name, last_name, email, hire_date, salary) VALUES ('Jane', 'Smith', 'jane.smith@example.com', '2021-03-15', 85000.00);
INSERT INTO departments (dept_name, floor_number) VALUES ('Engineering', 2);
INSERT INTO departments (dept_name, floor_number) VALUES ('Sales', 1);
INSERT INTO projects (project_name, budget) VALUES ('Cloud Migration', 500000.00);
INSERT INTO project_tasks (project_id, task_description, priority_level) VALUES (1, 'Setup infrastructure', 3);
GRANT SELECT ON ALL TABLES IN SCHEMA public TO report_viewer;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO application_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO application_user;
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN sponsor_name VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE departments ADD COLUMN budget_code VARCHAR(50);
ALTER TABLE company_metadata ADD COLUMN headquarters_address TEXT;
ALTER TABLE company_metadata ADD COLUMN registry_number VARCHAR(100);
ALTER TABLE employees ADD COLUMN profile_summary TEXT;
ALTER TABLE employees ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN building_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN department_owner_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE task_comments ADD COLUMN visibility_level VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE employees ADD COLUMN previous_employer VARCHAR(255);
ALTER TABLE projects ADD COLUMN project_manager_id INTEGER;
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN technical_debt_index INTEGER;
ALTER TABLE employees ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE projects ADD COLUMN deployment_region VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN is_blocked BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN operational_hours VARCHAR(100);
ALTER TABLE employees ADD COLUMN language_proficiency VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN allocation_percentage INTEGER;
ALTER TABLE projects ADD COLUMN objective_statement TEXT;
ALTER TABLE company_metadata ADD COLUMN currency_code VARCHAR(3);
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN completion_percentage INTEGER;
ALTER TABLE projects ADD COLUMN priority_score INTEGER;
ALTER TABLE employees ADD COLUMN home_phone VARCHAR(50);
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN verification_status VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN hours_logged INTEGER;
ALTER TABLE projects ADD COLUMN phase_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN certification_list TEXT;
ALTER TABLE company_metadata ADD COLUMN primary_contact_name VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN tag_list VARCHAR(500);
ALTER TABLE departments ADD COLUMN service_level_agreement VARCHAR(100);
ALTER TABLE projects ADD COLUMN risk_rating VARCHAR(50);
ALTER TABLE employees ADD COLUMN remote_work_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50)