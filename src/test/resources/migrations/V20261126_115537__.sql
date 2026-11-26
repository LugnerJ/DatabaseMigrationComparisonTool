DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;
CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget_allocation DECIMAL(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    salary NUMERIC(12, 2),
    dept_id INTEGER REFERENCES departments(department_id),
    hire_date DATE
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    lead_id INTEGER REFERENCES employees(employee_id),
    priority_level INTEGER
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    proj_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(500),
    description TEXT,
    assigned_to INTEGER REFERENCES employees(employee_id),
    status VARCHAR(50),
    due_date DATE
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    t_id INTEGER REFERENCES tasks(task_id),
    comment_text TEXT,
    author_id INTEGER REFERENCES employees(employee_id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    p_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(employee_id),
    role_description VARCHAR(200),
    hours_allocated INTEGER
);
CREATE ROLE manager_role;
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_role;
GRANT SELECT ON tasks TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
INSERT INTO departments (name, budget_allocation) VALUES ('Engineering', 500000.00);
INSERT INTO departments (name, budget_allocation) VALUES ('Human Resources', 150000.00);
INSERT INTO departments (name, budget_allocation) VALUES ('Sales', 300000.00);
INSERT INTO departments (name, budget_allocation) VALUES ('Marketing', 200000.00);
INSERT INTO departments (name, budget_allocation) VALUES ('Research', 400000.00);
INSERT INTO employees (first_name, last_name, email, salary, dept_id) VALUES ('Alice', 'Smith', 'alice@company.com', 85000.00, 1);
INSERT INTO employees (first_name, last_name, email, salary, dept_id) VALUES ('Bob', 'Jones', 'bob@company.com', 75000.00, 1);
INSERT INTO employees (first_name, last_name, email, salary, dept_id) VALUES ('Charlie', 'Brown', 'charlie@company.com', 65000.00, 2);
INSERT INTO employees (first_name, last_name, email, salary, dept_id) VALUES ('Diana', 'Prince', 'diana@company.com', 95000.00, 3);
INSERT INTO employees (first_name, last_name, email, salary, dept_id) VALUES ('Edward', 'Norton', 'ed@company.com', 70000.00, 4);
INSERT INTO projects (project_name, lead_id, priority_level) VALUES ('Alpha System', 1, 1);
INSERT INTO projects (project_name, lead_id, priority_level) VALUES ('Beta Migration', 2, 2);
INSERT INTO projects (project_name, lead_id, priority_level) VALUES ('Gamma Expansion', 4, 3);
INSERT INTO tasks (proj_id, title, status) VALUES (1, 'Setup DB', 'Completed');
INSERT INTO tasks (proj_id, title, status) VALUES (1, 'API Design', 'In Progress');
INSERT INTO tasks (proj_id, title, status) VALUES (2, 'Cleanup Data', 'Pending');
INSERT INTO tasks (proj_id, title, status) VALUES (3, 'Campaign Launch', 'Pending');
INSERT INTO task_comments (t_id, comment_text, author_id) VALUES (1, 'Initial setup looks good.', 1);
INSERT INTO task_comments (t_id, comment_text, author_id) VALUES (2, 'Waiting for requirements.', 2);
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(12, 2);
ALTER TABLE tasks ADD COLUMN severity_score INTEGER;
ALTER TABLE departments ADD COLUMN regional_office VARCHAR(100);
ALTER TABLE employees ADD COLUMN status VARCHAR(20) DEFAULT 'Full-time';
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE task_comments ADD COLUMN is_read BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE departments ADD COLUMN head_of_department_id INTEGER;
ALTER TABLE projects ADD COLUMN completion_percentage NUMERIC(5, 2);
ALTER TABLE tasks ADD COLUMN estimated_hours NUMERIC(6, 2);
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE departments ADD COLUMN description TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(200);
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE tasks ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN importance_level VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE employees ADD COLUMN social_security_hash TEXT;
ALTER TABLE projects ADD COLUMN sponsor_name VARCHAR(100);
ALTER TABLE tasks ADD COLUMN blocker_task_id INTEGER;
ALTER TABLE task_comments ADD COLUMN attachment_path VARCHAR(500);
ALTER TABLE project_assignments ADD COLUMN utilization_rate NUMERIC(5, 2);
ALTER TABLE departments ADD COLUMN fax_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_location VARCHAR(100);
ALTER TABLE projects ADD COLUMN technology_stack VARCHAR(255);
ALTER TABLE tasks ADD COLUMN last_updated TIMESTAMP;
ALTER TABLE task_comments ADD COLUMN system_generated BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN notes TEXT;
ALTER TABLE departments ADD COLUMN operational_hours VARCHAR(50);
ALTER TABLE employees ADD COLUMN preferred_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(50);
ALTER TABLE tasks ADD COLUMN task_type VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN edit_count INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN peer_review_required BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN building_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE projects ADD COLUMN security_level INTEGER;
ALTER TABLE tasks ADD COLUMN owner_id INTEGER;
ALTER TABLE task_comments ADD COLUMN tag_list VARCHAR(500);
ALTER TABLE project_assignments ADD COLUMN project_phase VARCHAR(50);
ALTER TABLE departments ADD COLUMN maintenance_day VARCHAR(20);
ALTER TABLE employees ADD COLUMN clearance_level INTEGER;
ALTER TABLE projects ADD COLUMN maintenance_window VARCHAR(100);
ALTER TABLE tasks ADD COLUMN resolution_notes TEXT;
ALTER TABLE task_comments ADD COLUMN reactions VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN shift_pattern VARCHAR(50);
ALTER TABLE departments ADD COLUMN safety_rating INTEGER;
ALTER TABLE employees ADD COLUMN remote_work_eligibility BOOLEAN;
ALTER TABLE projects ADD COLUMN stakeholder_list TEXT;
ALTER TABLE tasks ADD COLUMN verification_status VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN link_url VARCHAR(500);
ALTER TABLE project_assignments ADD COLUMN team_lead_id INTEGER;
ALTER TABLE departments ADD COLUMN power_consumption_unit VARCHAR(50);
ALTER TABLE employees ADD COLUMN performance_rating NUMERIC(3, 2);
ALTER TABLE projects ADD COLUMN external_reference_code VARCHAR(100);
ALTER TABLE tasks ADD COLUMN priority_weight NUMERIC(4, 2);
ALTER TABLE task_comments ADD COLUMN visibility_setting VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN access_rights VARCHAR(255);
ALTER TABLE departments ADD COLUMN access_card_required BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN job_grade INTEGER;
ALTER TABLE projects ADD COLUMN approval_date DATE;
ALTER TABLE tasks ADD COLUMN template_id INTEGER;
ALTER TABLE task_comments ADD COLUMN flags VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN overtime_eligible BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN fiscal_year_start VARCHAR(10);
ALTER TABLE employees ADD COLUMN pension_plan_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE tasks ADD COLUMN quality_assurance_passed BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN external_id VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN resource_group VARCHAR(50);
ALTER TABLE departments ADD COLUMN network_zone VARCHAR(50);
ALTER TABLE employees ADD COLUMN parking_spot_id VARCHAR(20);
ALTER TABLE projects ADD COLUMN cost_center_code VARCHAR(50);
ALTER TABLE tasks ADD COLUMN deployment_environment VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN metadata_blob TEXT;
ALTER TABLE project_assignments ADD COLUMN contract_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN emergency_exit_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN dietary_restrictions TEXT;
ALTER TABLE projects ADD COLUMN version_number VARCHAR(20);
ALTER TABLE tasks ADD COLUMN testing_cycle_id INTEGER;
ALTER TABLE task_comments ADD COLUMN history_log TEXT;
ALTER TABLE project_assignments ADD COLUMN billing_rate NUMERIC(10, 2)