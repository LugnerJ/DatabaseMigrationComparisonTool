DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    head_of_department VARCHAR(255),
    is_active BOOLEAN DEFAULT TRUE,
    office_code VARCHAR(10)
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE,
    salary INTEGER,
    job_title VARCHAR(100),
    is_manager BOOLEAN DEFAULT FALSE,
    phone_number VARCHAR(20),
    address_line1 VARCHAR(255),
    city VARCHAR(100),
    postal_code VARCHAR(20)
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(id),
    priority_level INTEGER,
    description TEXT,
    status VARCHAR(50),
    total_estimated_hours INTEGER,
    client_name VARCHAR(255)
);
CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255),
    assigned_to INTEGER REFERENCES employees(id),
    due_date DATE,
    completed BOOLEAN DEFAULT FALSE,
    complexity_score INTEGER,
    task_notes TEXT,
    category VARCHAR(100)
);
CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(id),
    author_id INTEGER REFERENCES employees(id),
    comment_body TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(id),
    project_id INTEGER REFERENCES projects(id),
    role_name VARCHAR(100),
    hours_allocated INTEGER,
    start_date DATE
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO project_manager;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO developer;
INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000.00, 'New York');
INSERT INTO departments (name, budget, location) VALUES ('Human Resources', 150000.00, 'San Francisco');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 200000.00, 'Chicago');
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('John', 'Doe', 'john.doe@corp.com', 1, 95000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 1, 105000);
INSERT INTO projects (project_name, start_date, manager_id, status) VALUES ('Migration Alpha', '2023-01-01', 1, 'In Progress');
INSERT INTO project_tasks (project_id, title, complexity_score) VALUES (1, 'Database Schema Setup', 5);
INSERT INTO project_tasks (project_id, title, complexity_score) VALUES (1, 'User Authentication', 8);
INSERT INTO project_assignments (employee_id, project_id, role_name) VALUES (1, 1, 'Lead Architect');
INSERT INTO task_comments (task_id, author_id, comment_body) VALUES (1, 1, 'Initial phase completed');
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER;
ALTER TABLE project_tasks ADD COLUMN priority_rank INTEGER;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(5);
ALTER TABLE employees ALTER COLUMN phone_number TYPE VARCHAR(30);
ALTER TABLE projects ALTER COLUMN description TYPE VARCHAR(1000);
ALTER TABLE task_comments ADD COLUMN is_read BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN budget_limit NUMERIC(18, 2);
ALTER TABLE project_assignments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE departments ADD COLUMN manager_email VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN verification_code UUID;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN attachment_path VARCHAR(500);
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE projects ADD COLUMN audit_trail VARCHAR(1000);
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN assignment_type VARCHAR(50);
ALTER TABLE departments ADD COLUMN operational_hours VARCHAR(100);
ALTER TABLE employees ADD COLUMN skills_summary TEXT;
ALTER TABLE projects ADD COLUMN project_tags VARCHAR(500);
ALTER TABLE task_comments ADD COLUMN thread_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN estimated_man_days NUMERIC(5, 2);
ALTER TABLE departments ADD COLUMN facility_id INTEGER;
ALTER TABLE employees ADD COLUMN nationality VARCHAR(50);
ALTER TABLE projects ADD COLUMN stakeholders VARCHAR(500);
ALTER TABLE project_assignments ADD COLUMN performance_rating INTEGER;
ALTER TABLE task_comments ADD COLUMN reaction_code INTEGER;
ALTER TABLE employees ADD COLUMN biometric_id VARCHAR(100);
ALTER TABLE projects ADD COLUMN deployment_environment VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN blocker_id INTEGER;
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER;
ALTER TABLE employees ADD COLUMN vaccination_status VARCHAR(50);
ALTER TABLE projects ADD COLUMN deployment_pipeline_url VARCHAR(500);
ALTER TABLE project_assignments ADD COLUMN overtime_hours INTEGER;
ALTER TABLE task_comments ADD COLUMN visibility_level VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(30);
ALTER TABLE projects ADD COLUMN quality_assurance_status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN milestone_marker VARCHAR(50);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE employees ADD COLUMN certifications_list VARCHAR(1000);
ALTER TABLE projects ADD COLUMN financial_code VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN weekly_hours_cap INTEGER;
ALTER TABLE task_comments ADD COLUMN priority_flag BOOLEAN;
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN error_tracking_id VARCHAR(100);
ALTER TABLE departments ADD COLUMN department_website VARCHAR(500);
ALTER TABLE employees ADD COLUMN previous_company VARCHAR(255);
ALTER TABLE projects ADD COLUMN resource_group_name VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE task_comments ADD COLUMN editing_history VARCHAR(1000);
ALTER TABLE employees ADD COLUMN payroll_bank_account VARCHAR(50);
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN regression_suite_id INTEGER;
ALTER TABLE departments ADD COLUMN fiscal_year_end VARCHAR(10);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE projects ADD COLUMN project_template_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN project_role_description TEXT;
ALTER TABLE task_comments ADD COLUMN digital_signature VARCHAR(500);
ALTER TABLE employees ADD COLUMN retirement_fund_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN project_closure_date DATE;
ALTER TABLE project_tasks ADD COLUMN dependency_graph_node VARCHAR(50);
ALTER TABLE departments ADD COLUMN regional_headquarters VARCHAR(100);
ALTER TABLE employees ADD COLUMN work_permit_expiry DATE;
ALTER TABLE projects ADD COLUMN legacy_system_id VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN resource_cost_center VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN ip_address VARCHAR(45)