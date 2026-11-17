DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS projects;
DROP USER IF EXISTS report_user;
DROP USER IF EXISTS admin_user;
CREATE USER report_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    manager_id INTEGER,
    description TEXT,
    is_active BOOLEAN DEFAULT TRUE,
    office_code VARCHAR(10),
    floor_number INTEGER
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INTEGER,
    total_estimated_hours INTEGER,
    phase_name VARCHAR(100),
    department_id INTEGER,
    project_lead VARCHAR(100),
    billing_type VARCHAR(20),
    internal_notes TEXT
);
CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    job_title VARCHAR(100),
    department_id INTEGER,
    is_manager BOOLEAN DEFAULT FALSE,
    years_of_experience INTEGER,
    contact_phone VARCHAR(20),
    emergency_contact VARCHAR(200),
    birth_date DATE,
    address_line1 TEXT,
    address_line2 TEXT,
    city VARCHAR(100),
    postal_code VARCHAR(20),
    country VARCHAR(100),
    security_clearance_level INTEGER,
    last_login_date TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    project_id INTEGER REFERENCES projects(project_id),
    assignment_date DATE,
    role_description VARCHAR(255),
    hours_allocated INTEGER,
    is_billable BOOLEAN,
    complexity_rating INTEGER,
    approval_status VARCHAR(20),
    created_by VARCHAR(50),
    updated_at TIMESTAMP
);
GRANT SELECT ON ALL TABLES IN SCHEMA public TO report_user;
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO admin_user;
INSERT INTO departments (name, location, budget, floor_number) VALUES ('Engineering', 'New York', 500000.00, 5);
INSERT INTO departments (name, location, budget, floor_number) VALUES ('Marketing', 'Chicago', 200000.00, 2);
INSERT INTO projects (project_name, status, priority, department_id) VALUES ('Migration Project', 'In Progress', 1, 1);
INSERT INTO projects (project_name, status, priority, department_id) VALUES ('Campaign Alpha', 'Planned', 2, 2);
INSERT INTO employees (first_name, last_name, email, job_title, department_id) VALUES ('John', 'Doe', 'john.doe@corp.com', 'Developer', 1);
INSERT INTO employees (first_name, last_name, email, job_title, department_id) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 'Manager', 1);
INSERT INTO project_assignments (employee_id, project_id, role_description, hours_allocated) VALUES (1, 1, 'Lead', 40);
INSERT INTO project_assignments (employee_id, project_id, role_description, hours_allocated) VALUES (2, 1, 'Support', 20);
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN gender CHAR(1);
ALTER TABLE employees ADD COLUMN timezone VARCHAR(50);
ALTER TABLE employees ADD COLUMN employee_rank INTEGER;
ALTER TABLE employees ADD COLUMN remote_worker BOOLEAN;
ALTER TABLE projects ADD COLUMN parent_project_id INTEGER;
ALTER TABLE projects ADD COLUMN access_token VARCHAR(255);
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(50);
ALTER TABLE projects ADD COLUMN documentation_url TEXT;
ALTER TABLE projects ADD COLUMN git_repository_url TEXT;
ALTER TABLE departments ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN site_manager_name VARCHAR(200);
ALTER TABLE departments ADD COLUMN work_hours_start TIME;
ALTER TABLE departments ADD COLUMN work_hours_end TIME;
ALTER TABLE departments ADD COLUMN is_remote_enabled BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN milestone_name VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN completion_percentage INTEGER;
ALTER TABLE project_assignments ADD COLUMN last_review_date DATE;
ALTER TABLE project_assignments ADD COLUMN reviewer_comments TEXT;
ALTER TABLE project_assignments ADD COLUMN is_active BOOLEAN;