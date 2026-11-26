DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS junior_dev_user;

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location_code VARCHAR(10) DEFAULT 'HQ',
    budget_limit NUMERIC(15, 2) DEFAULT 0.00
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    dept_id INTEGER REFERENCES departments(dept_id),
    is_active BOOLEAN DEFAULT TRUE,
    access_level INTEGER DEFAULT 1
);

CREATE TABLE projects (
    proj_id SERIAL PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status_code VARCHAR(20) DEFAULT 'PLANNED',
    priority_rank INTEGER DEFAULT 5
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    proj_id INTEGER REFERENCES projects(proj_id),
    assigned_to INTEGER REFERENCES employees(emp_id),
    task_name VARCHAR(150),
    task_details TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    due_date TIMESTAMP WITH TIME ZONE
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES employees(emp_id),
    content TEXT,
    created_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    proj_id INTEGER REFERENCES projects(proj_id),
    role_name VARCHAR(50),
    allocated_percentage INTEGER DEFAULT 100
);

CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER junior_dev_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager_user;
GRANT SELECT ON tasks TO junior_dev_user;
GRANT SELECT ON projects TO junior_dev_user;

INSERT INTO departments (dept_name, location_code, budget_limit) VALUES ('Engineering', 'B1', 500000.00);
INSERT INTO departments (dept_name, location_code, budget_limit) VALUES ('Human Resources', 'B2', 150000.00);
INSERT INTO departments (dept_name, location_code, budget_limit) VALUES ('Sales', 'C1', 300000.00);
INSERT INTO departments (dept_name, location_code, budget_limit) VALUES ('Marketing', 'C2', 200000.00);
INSERT INTO departments (dept_name, location_code, budget_limit) VALUES ('Operations', 'A1', 400000.00);

INSERT INTO employees (first_name, last_name, email, dept_id, access_level) VALUES ('Alice', 'Smith', 'alice@company.com', 1, 3);
INSERT INTO employees (first_name, last_name, email, dept_id, access_level) VALUES ('Bob', 'Jones', 'bob@company.com', 1, 2);
INSERT INTO employees (first_name, last_name, email, dept_id, access_level) VALUES ('Charlie', 'Brown', 'charlie@company.com', 2, 1);
INSERT INTO employees (first_name, last_name, email, dept_id, access_level) VALUES ('Diana', 'Prince', 'diana@company.com', 3, 2);
INSERT INTO employees (first_name, last_name, email, dept_id, access_level) VALUES ('Edward', 'Norton', 'edward@company.com', 1, 1);

INSERT INTO projects (title, description, status_code, priority_rank) VALUES ('Cloud Migration', 'Move all servers to cloud', 'IN_PROGRESS', 1);
INSERT INTO projects (title, description, status_code, priority_rank) VALUES ('Website Redesign', 'Update the UI', 'PLANNED', 2);
INSERT INTO projects (title, description, status_code, priority_rank) VALUES ('Mobile App', 'Launch new iOS app', 'IN_PROGRESS', 1);
INSERT INTO projects (title, description, status_code, priority_rank) VALUES ('Q4 Report', 'Financial review', 'PENDING', 3);
INSERT INTO projects (title, description, status_code, priority_rank) VALUES ('Networking', 'Upgrade office infra', 'COMPLETED', 4);

INSERT INTO tasks (proj_id, assigned_to, task_name) VALUES (1, 1, 'Setup VPC');
INSERT INTO tasks (proj_id, assigned_to, task_name) VALUES (1, 2, 'Configure IAM');
INSERT INTO tasks (proj_id, assigned_to, task_name) VALUES (3, 5, 'UI Design');
INSERT INTO tasks (proj_id, assigned_to, task_name) VALUES (2, 4, 'Market Research');
INSERT INTO tasks (proj_id, assigned_to, task_name) VALUES (3, 5, 'API integration');

INSERT INTO project_assignments (emp_id, proj_id, role_name) VALUES (1, 1, 'Lead');
INSERT INTO project_assignments (emp_id, proj_id, role_name) VALUES (2, 1, 'Engineer');
INSERT INTO project_assignments (emp_id, proj_id, role_name) VALUES (5, 3, 'Developer');
INSERT INTO project_assignments (emp_id, proj_id, role_name) VALUES (4, 2, 'Coordinator');
INSERT INTO project_assignments (emp_id, proj_id, role_name) VALUES (3, 4, 'Analyst');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN cost_estimate NUMERIC(15,2);
ALTER TABLE tasks ADD COLUMN severity_score INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(5);
ALTER TABLE task_comments ADD COLUMN is_read BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN manager_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP WITH TIME ZONE;
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE projects ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE employees ADD COLUMN office_building VARCHAR(10);
ALTER TABLE departments ADD COLUMN region_id INTEGER;
ALTER TABLE tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE task_comments ADD COLUMN edited BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN job_title VARCHAR(50);
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE tasks ADD COLUMN category VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN total_budget NUMERIC(15,2);
ALTER TABLE tasks ADD COLUMN blockers TEXT;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE task_comments ADD COLUMN importance_level INTEGER DEFAULT 1;
ALTER TABLE employees ADD COLUMN salary_grade INTEGER;
ALTER TABLE projects ADD COLUMN security_level INTEGER DEFAULT 1;
ALTER TABLE tasks ADD COLUMN resolution_notes TEXT;
ALTER TABLE project_assignments ADD COLUMN daily_hours NUMERIC(4,2);
ALTER TABLE departments ADD COLUMN cost_center VARCHAR(20);
ALTER TABLE tasks ADD COLUMN is_high_priority BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN is_public BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN contract_type VARCHAR(20);
ALTER TABLE departments ADD COLUMN head_of_dept VARCHAR(100);
ALTER TABLE tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN status VARCHAR(20);
ALTER TABLE projects ADD COLUMN risk_rating INTEGER;
ALTER TABLE employees ADD COLUMN nationality VARCHAR(50);
ALTER TABLE departments ADD COLUMN website_url VARCHAR(255);
ALTER TABLE tasks ADD COLUMN verification_status VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN notes TEXT;
ALTER TABLE projects ADD COLUMN completion_percentage INTEGER;
ALTER TABLE employees ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE departments ADD COLUMN room_number VARCHAR(10);
ALTER TABLE tasks ADD COLUMN reviewer_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE project_assignments ADD COLUMN shift_pattern VARCHAR(20);
ALTER TABLE projects ADD COLUMN deployment_date DATE;
ALTER TABLE employees ADD COLUMN languages VARCHAR(100);
ALTER TABLE departments ADD COLUMN timezone VARCHAR(50);
ALTER TABLE tasks ADD COLUMN complexity_level INTEGER;
ALTER TABLE project_assignments ADD COLUMN reporting_line VARCHAR(100);
ALTER TABLE projects ADD COLUMN stakeholder_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN clearance_level INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN building_name VARCHAR(100);
ALTER TABLE tasks ADD COLUMN testing_requirements TEXT;
ALTER TABLE project_assignments ADD COLUMN clearance_needed BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN methodology VARCHAR(50);
ALTER TABLE employees ADD COLUMN previous_employer VARCHAR(100);
ALTER TABLE departments ADD COLUMN department_head_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE tasks ADD COLUMN deadline_extension BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN performance_rating INTEGER;
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(50);
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE departments ADD COLUMN primary_email VARCHAR(100);
ALTER TABLE tasks ADD COLUMN feedback_required BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN project_mentor_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE projects ADD COLUMN business_unit VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_phone VARCHAR(20);
ALTER TABLE departments ADD COLUMN branch_code VARCHAR(10);
ALTER TABLE tasks ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN resource_type VARCHAR(20);
ALTER TABLE projects ADD COLUMN project_lead_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE departments ADD COLUMN service_level_agreement VARCHAR(100);
ALTER TABLE tasks ADD COLUMN task_type VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN capacity_percentage INTEGER;
ALTER TABLE projects ADD COLUMN project_vision TEXT;
ALTER TABLE employees ADD COLUMN tax_id_number VARCHAR(50);
ALTER TABLE departments ADD COLUMN access_code VARCHAR(20);
ALTER TABLE tasks ADD COLUMN milestone_marker BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN approval_required BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN legacy_system_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN bank_account_number VARCHAR(50);
ALTER TABLE departments ADD COLUMN facility_manager_name VARCHAR(100);
ALTER TABLE tasks ADD COLUMN effort_estimate_hours INTEGER;
ALTER TABLE project_assignments ADD COLUMN hourly_billing_rate NUMERIC(10,2);
ALTER TABLE projects ADD COLUMN strategic_alignment_score INTEGER;
ALTER TABLE employees ADD COLUMN health_insurance_number VARCHAR(50);
ALTER TABLE departments ADD COLUMN maintenance_status VARCHAR(20);
ALTER TABLE tasks ADD COLUMN environment_target VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN project_role_description TEXT;
ALTER TABLE projects ADD COLUMN documentation_url VARCHAR(255);
ALTER TABLE employees ADD COLUMN driving_license_number VARCHAR(50);
ALTER TABLE departments ADD COLUMN utility_cost_center VARCHAR(20);
ALTER TABLE tasks ADD COLUMN acceptance_criteria TEXT;
ALTER TABLE project_assignments ADD COLUMN secondary_lead_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE projects ADD COLUMN quality_control_lead_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE employees ADD COLUMN background_check_status VARCHAR(20);
ALTER TABLE departments ADD COLUMN security_clearance_level_req INTEGER;
ALTER TABLE tasks ADD COLUMN ticket_system_reference VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN travel_required BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN maintenance_window_requirement VARCHAR(100)