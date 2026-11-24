DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS api_service_user;
DROP USER IF EXISTS reporting_analyst;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    cost_center_code VARCHAR(50) UNIQUE,
    head_of_department VARCHAR(255),
    budget_allocation NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employee_profiles (
    id SERIAL PRIMARY KEY,
    employee_id VARCHAR(50) UNIQUE NOT NULL,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE,
    salary_grade INTEGER,
    access_level VARCHAR(20),
    employment_status VARCHAR(50),
    emergency_contact VARCHAR(255),
    office_location VARCHAR(100)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    project_code VARCHAR(20) UNIQUE NOT NULL,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    department_id INTEGER REFERENCES departments(id),
    status VARCHAR(50),
    priority_level INTEGER,
    total_estimated_hours INTEGER,
    manager_id INTEGER REFERENCES employee_profiles(id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name VARCHAR(255),
    assigned_to INTEGER REFERENCES employee_profiles(id),
    due_date TIMESTAMP,
    completion_percentage INTEGER,
    task_complexity VARCHAR(50),
    is_urgent BOOLEAN DEFAULT FALSE,
    milestone_id INTEGER
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(id),
    comment_text TEXT,
    author_id INTEGER REFERENCES employee_profiles(id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_internal_note BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employee_profiles(id),
    role_description VARCHAR(255),
    hours_allocated INTEGER,
    start_assignment DATE,
    end_assignment DATE
);

CREATE USER api_service_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO api_service_user;
GRANT SELECT, INSERT, UPDATE ON employee_profiles TO api_service_user;
GRANT SELECT, INSERT, UPDATE ON projects TO api_service_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO api_service_user;
GRANT SELECT, INSERT, UPDATE ON task_comments TO api_service_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO api_service_user;

GRANT SELECT ON departments TO reporting_analyst;
GRANT SELECT ON employee_profiles TO reporting_analyst;
GRANT SELECT ON projects TO reporting_analyst;
GRANT SELECT ON project_tasks TO reporting_analyst;
GRANT SELECT ON task_comments TO reporting_analyst;
GRANT SELECT ON project_assignments TO reporting_analyst;

ALTER TABLE departments ADD COLUMN internal_notes TEXT;
ALTER TABLE departments ADD COLUMN region_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN last_audit_date DATE;
ALTER TABLE employee_profiles ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE employee_profiles ADD COLUMN bio_data TEXT;
ALTER TABLE employee_profiles ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE projects ADD COLUMN methodology_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN compliance_flag BOOLEAN;
ALTER TABLE projects ADD COLUMN vendor_reference VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN technical_debt_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN sprint_cycle_number INTEGER;
ALTER TABLE project_tasks ADD COLUMN resource_group_tag VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN reaction_code VARCHAR(10);
ALTER TABLE task_comments ADD COLUMN thread_reference_id INTEGER;
ALTER TABLE task_comments ADD COLUMN visibility_mode VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN skill_tag_list TEXT;
ALTER TABLE project_assignments ADD COLUMN billing_rate_multiplier NUMERIC(5, 2);
ALTER TABLE project_assignments ADD COLUMN reporting_line_id INTEGER;

INSERT INTO departments (name, cost_center_code, head_of_department, budget_allocation) VALUES ('Engineering', 'ENG-001', 'Dr. Smith', 500000.00);
INSERT INTO departments (name, cost_center_code, head_of_department, budget_allocation) VALUES ('Product', 'PROD-002', 'Jane Doe', 300000.00);
INSERT INTO employee_profiles (employee_id, first_name, last_name, email, department_id) VALUES ('E001', 'John', 'Smith', 'john.smith@corp.com', 1);
INSERT INTO projects (project_code, project_name, department_id) VALUES ('P-2024-ALPHA', 'Cloud Migration', 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to) VALUES (1, 'Refactor Auth Module', 1);
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (1, 'Initial assessment complete', 1);
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 1, 'Lead Architect');