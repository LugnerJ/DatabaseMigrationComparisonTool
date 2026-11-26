DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS team_lead;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    salary_grade INTEGER DEFAULT 1
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2) DEFAULT 0.00,
    start_date DATE NOT NULL,
    end_date DATE,
    department_id INTEGER REFERENCES departments(id),
    priority_level INTEGER DEFAULT 1
);
CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    status VARCHAR(50) DEFAULT 'pending',
    assigned_to INTEGER REFERENCES employees(id),
    due_date TIMESTAMP
);
CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    comment_text TEXT NOT NULL,
    author_id INTEGER REFERENCES employees(id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_description VARCHAR(255),
    allocated_hours INTEGER DEFAULT 0
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER team_lead WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT, INSERT ON task_comments TO project_manager;
GRANT SELECT, INSERT ON project_assignments TO project_manager;
GRANT SELECT ON departments TO team_lead;
GRANT SELECT, UPDATE ON tasks TO team_lead;
GRANT SELECT, INSERT ON task_comments TO team_lead;
INSERT INTO departments (name, code) VALUES ('Engineering', 'ENG');
INSERT INTO departments (name, code) VALUES ('Human Resources', 'HR');
INSERT INTO departments (name, code) VALUES ('Marketing', 'MKT');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date) VALUES ('John', 'Doe', 'john.doe@corp.com', 1, '2020-01-15');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 1, '2021-03-22');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date) VALUES ('Bob', 'Johnson', 'bob.j@corp.com', 2, '2019-11-01');
INSERT INTO projects (title, budget, start_date, department_id) VALUES ('Infrastructure Upgrade', 50000.00, '2023-01-01', 1);
INSERT INTO projects (title, budget, start_date, department_id) VALUES ('Q1 Marketing Campaign', 25000.00, '2023-02-01', 3);
INSERT INTO tasks (project_id, title, description, assigned_to) VALUES (1, 'Database Migration', 'Move data to new cluster', 1);
INSERT INTO tasks (project_id, title, description, assigned_to) VALUES (1, 'Load Balancer Config', 'Setup Nginx', 2);
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (1, 'Migration started successfully.', 1);
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (1, 'Checking for connectivity issues.', 2);
INSERT INTO project_assignments (project_id, employee_id, role_description, allocated_hours) VALUES (1, 1, 'Lead Engineer', 160);
INSERT INTO project_assignments (project_id, employee_id, role_description, allocated_hours) VALUES (1, 2, 'Support Engineer', 120);
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN status VARCHAR(20) DEFAULT 'open';
ALTER TABLE departments ADD COLUMN budget_allocation NUMERIC(15, 2);
ALTER TABLE employees ADD COLUMN remote_work BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN severity_level VARCHAR(20) DEFAULT 'low';
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE departments ADD COLUMN location VARCHAR(255);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE projects ADD COLUMN project_lead_id INTEGER REFERENCES employees(id);
ALTER TABLE tasks ADD COLUMN parent_task_id INTEGER REFERENCES tasks(id);
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE departments ADD COLUMN head_of_department INTEGER REFERENCES employees(id);
ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE tasks ADD COLUMN blocked_by INTEGER REFERENCES tasks(id);
ALTER TABLE task_comments ADD COLUMN last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ADD COLUMN currency VARCHAR(3) DEFAULT 'USD';
ALTER TABLE employees ADD COLUMN primary_language VARCHAR(50);
ALTER TABLE tasks ADD COLUMN milestone_marker BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN status VARCHAR(20);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE employees ADD COLUMN profile_picture_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN security_clearance_required INTEGER;
ALTER TABLE tasks ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN visibility_level VARCHAR(20) DEFAULT 'public';
ALTER TABLE project_assignments ADD COLUMN hourly_rate NUMERIC(10, 2);
ALTER TABLE departments ADD COLUMN office_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN phase VARCHAR(20);
ALTER TABLE tasks ADD COLUMN priority_order INTEGER;
ALTER TABLE task_comments ADD COLUMN attachment_url VARCHAR(500);
ALTER TABLE project_assignments ADD COLUMN department_override_id INTEGER REFERENCES departments(id);
ALTER TABLE departments ADD COLUMN website_url VARCHAR(255);
ALTER TABLE employees ADD COLUMN skills_summary TEXT;
ALTER TABLE projects ADD COLUMN risk_score INTEGER;
ALTER TABLE tasks ADD COLUMN tags VARCHAR(255);
ALTER TABLE task_comments ADD COLUMN reaction_code VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN bonus_percentage NUMERIC(5, 2);
ALTER TABLE departments ADD COLUMN cost_center_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN certification_list TEXT;
ALTER TABLE projects ADD COLUMN objective_statement TEXT;
ALTER TABLE tasks ADD COLUMN acceptance_criteria TEXT;
ALTER TABLE task_comments ADD COLUMN edit_history TEXT;
ALTER TABLE project_assignments ADD COLUMN task_authorization_level INTEGER;
ALTER TABLE departments ADD COLUMN operating_hours VARCHAR(100);
ALTER TABLE employees ADD COLUMN performance_rating INTEGER;
ALTER TABLE projects ADD COLUMN stakeholder_list TEXT;
ALTER TABLE tasks ADD COLUMN deployment_environment VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN parent_comment_id INTEGER REFERENCES task_comments(id);
ALTER TABLE project_assignments ADD COLUMN resource_group VARCHAR(50);
ALTER TABLE departments ADD COLUMN region VARCHAR(100);
ALTER TABLE employees ADD COLUMN tenure_status VARCHAR(50);
ALTER TABLE projects ADD COLUMN regulatory_compliance_id VARCHAR(50);
ALTER TABLE tasks ADD COLUMN verification_step_required BOOLEAN DEFAULT TRUE;
ALTER TABLE task_comments ADD COLUMN encryption_hash VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN reporting_manager_id INTEGER REFERENCES employees(id);
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER REFERENCES departments(id);
ALTER TABLE employees ADD COLUMN payroll_bank_account VARCHAR(50);
ALTER TABLE projects ADD COLUMN methodology VARCHAR(50);
ALTER TABLE tasks ADD COLUMN test_suite_id VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN session_id VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN access_scope VARCHAR(50);
ALTER TABLE departments ADD COLUMN building_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN home_office_address TEXT;
ALTER TABLE projects ADD COLUMN closure_reason TEXT;
ALTER TABLE tasks ADD COLUMN sprint_number INTEGER;
ALTER TABLE task_comments ADD COLUMN metadata_json VARCHAR(1000);
ALTER TABLE project_assignments ADD COLUMN overtime_eligible BOOLEAN;
ALTER TABLE departments ADD COLUMN business_unit_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE projects ADD COLUMN portfolio_id VARCHAR(50);
ALTER TABLE tasks ADD COLUMN rollback_plan TEXT;
ALTER TABLE task_comments ADD COLUMN view_count INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN project_role_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN security_zone VARCHAR(50);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE projects ADD COLUMN quality_score NUMERIC(5, 2);
ALTER TABLE tasks ADD COLUMN ticket_system_reference VARCHAR(100);
ALTER TABLE task_comments ADD COLUMN client_visible BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN skill_level_at_assignment INTEGER;
ALTER TABLE departments ADD COLUMN department_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN social_security_number_hash VARCHAR(255);
ALTER TABLE projects ADD COLUMN vendor_contact_id INTEGER REFERENCES employees(id);
ALTER TABLE tasks ADD COLUMN dependency_graph_node_id VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN thread_root_id INTEGER REFERENCES task_comments(id);
ALTER TABLE project_assignments ADD COLUMN allocation_start_time TIMESTAMP;
ALTER TABLE departments ADD COLUMN internal_billing_rate_multiplier NUMERIC(5, 2);
ALTER TABLE employees ADD COLUMN visa_status VARCHAR(50);
ALTER TABLE projects ADD COLUMN market_segment VARCHAR(100);
ALTER TABLE tasks ADD COLUMN manual_intervention_required BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN auto_generated_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN final_evaluation_score INTEGER;
ALTER TABLE departments ADD COLUMN physical_access_level INTEGER;
ALTER TABLE employees ADD COLUMN disciplinary_record_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN project_owner_organization VARCHAR(255);
ALTER TABLE tasks ADD COLUMN sub_task_count INTEGER DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN ip_address_log VARCHAR(45);
ALTER TABLE project_assignments ADD COLUMN contract_id VARCHAR(100)