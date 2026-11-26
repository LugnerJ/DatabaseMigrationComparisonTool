DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    location_code VARCHAR(50),
    budget_allocation NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    job_title VARCHAR(100),
    salary_grade INTEGER,
    phone_number VARCHAR(20)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    department_id INTEGER REFERENCES departments(department_id),
    project_status VARCHAR(50),
    priority_level INTEGER
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    description TEXT,
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date TIMESTAMP WITH TIME ZONE,
    estimated_hours INTEGER,
    completed_at TIMESTAMP WITH TIME ZONE
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES employees(employee_id),
    comment_text TEXT NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description VARCHAR(255),
    allocation_percentage INTEGER,
    assigned_at DATE DEFAULT CURRENT_DATE
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;
GRANT SELECT ON project_assignments TO developer_user;

INSERT INTO departments (department_name, location_code, budget_allocation) VALUES ('Engineering', 'BLD-A', 500000.00);
INSERT INTO departments (department_name, location_code, budget_allocation) VALUES ('Marketing', 'BLD-B', 250000.00);
INSERT INTO departments (department_name, location_code, budget_allocation) VALUES ('HR', 'BLD-C', 100000.00);
INSERT INTO departments (department_name, location_code, budget_allocation) VALUES ('Sales', 'BLD-D', 300000.00);
INSERT INTO departments (department_name, location_code, budget_allocation) VALUES ('Research', 'BLD-E', 750000.00);

INSERT INTO employees (first_name, last_name, email, hire_date, department_id) VALUES ('Alice', 'Smith', 'alice@company.com', '2020-01-15', 1);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id) VALUES ('Bob', 'Johnson', 'bob@company.com', '2021-03-22', 1);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id) VALUES ('Charlie', 'Brown', 'charlie@company.com', '2019-11-10', 2);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id) VALUES ('Diana', 'Prince', 'diana@company.com', '2022-05-05', 4);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id) VALUES ('Evan', 'Wright', 'evan@company.com', '2023-01-20', 5);

INSERT INTO projects (project_name, start_date, department_id, project_status, priority_level) VALUES ('Cloud Migration', '2023-06-01', 1, 'IN_PROGRESS', 1);
INSERT INTO projects (project_name, start_date, department_id, project_status, priority_level) VALUES ('Market Research', '2023-07-01', 2, 'PLANNED', 2);
INSERT INTO projects (project_name, start_date, department_id, project_status, priority_level) VALUES ('Staffing Audit', '2023-08-01', 3, 'IN_PROGRESS', 3);
INSERT INTO projects (project_name, start_date, department_id, project_status, priority_level) VALUES ('Lead Gen Campaign', '2023-09-01', 4, 'PLANNED', 1);
INSERT INTO projects (project_name, start_date, department_id, project_status, priority_level) VALUES ('AI R&D', '2023-10-01', 5, 'IN_PROGRESS', 1);

INSERT INTO tasks (project_id, task_name, description, assigned_to, estimated_hours) VALUES (1, 'Setup VPC', 'Configure VPC and subnets', 1, 20);
INSERT INTO tasks (project_id, task_name, description, assigned_to, estimated_hours) VALUES (1, 'Database Migration', 'Migrate DB instances', 2, 40);
INSERT INTO tasks (project_id, task_name, description, assigned_to, estimated_hours) VALUES (5, 'Model Training', 'Train baseline models', 5, 100);
INSERT INTO tasks (project_id, task_name, description, assigned_to, estimated_hours) VALUES (3, 'Review Contracts', 'Audit existing employee contracts', 3, 30);
INSERT INTO tasks (project_id, task_name, description, assigned_to, estimated_hours) VALUES (4, 'Email Blast', 'Setup mail automation', 4, 15);

INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'Initial configuration complete.');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 2, 'Waiting for security approval.');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (2, 2, 'Schema export in progress.');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (3, 5, 'Computing resources limited.');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (4, 3, 'Audit reports ready for review.');

ALTER TABLE employees ADD COLUMN active_status VARCHAR(20) DEFAULT 'active';
ALTER TABLE tasks ADD COLUMN severity_level INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN client_reference VARCHAR(100);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN is_lead BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN is_internal BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ALTER COLUMN phone_number SET DEFAULT '000-000-0000';
ALTER TABLE projects ALTER COLUMN priority_level SET DEFAULT 3;
ALTER TABLE tasks ALTER COLUMN task_name TYPE VARCHAR(500);
ALTER TABLE departments ALTER COLUMN department_name SET NOT NULL;
ALTER TABLE employees ALTER COLUMN last_name SET NOT NULL;
ALTER TABLE projects ALTER COLUMN project_name SET NOT NULL;
ALTER TABLE task_comments ALTER COLUMN comment_text SET NOT NULL;
ALTER TABLE project_assignments ALTER COLUMN assignment_id SET DEFAULT nextval('project_assignments_assignment_id_seq');
ALTER TABLE employees ALTER COLUMN hire_date SET DEFAULT CURRENT_DATE;
ALTER TABLE departments ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE tasks ALTER COLUMN assigned_to SET DEFAULT NULL;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE departments ADD COLUMN head_of_department_id INTEGER;
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE tasks ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE employees ADD COLUMN address_line1 VARCHAR(255);
ALTER TABLE employees ADD COLUMN city VARCHAR(100);
ALTER TABLE employees ADD COLUMN zip_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN deadline_date DATE;
ALTER TABLE tasks ADD COLUMN tags VARCHAR(255);
ALTER TABLE task_comments ADD COLUMN attachment_path VARCHAR(500);
ALTER TABLE project_assignments ADD COLUMN hours_logged INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(255);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(50);
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE tasks ADD COLUMN created_by_user VARCHAR(100);
ALTER TABLE task_comments ADD COLUMN reaction_code INTEGER;
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN building_id INTEGER;
ALTER TABLE projects ADD COLUMN project_lead_email VARCHAR(255);
ALTER TABLE tasks ADD COLUMN is_blocked BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN visibility_scope VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN personal_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN cost_center_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN edit_count INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN shift_pattern VARCHAR(50);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(100);
ALTER TABLE departments ADD COLUMN fiscal_year_start DATE;
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE tasks ADD COLUMN qa_status VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN reply_to_comment_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN access_level_id INTEGER;
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE departments ADD COLUMN region_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN partner_org_id INTEGER;
ALTER TABLE tasks ADD COLUMN resolution_notes TEXT;
ALTER TABLE task_comments ADD COLUMN sentiment_score NUMERIC(3, 2);
ALTER TABLE project_assignments ADD COLUMN hourly_rate NUMERIC(10, 2);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE departments ADD COLUMN audit_stamp TIMESTAMP;
ALTER TABLE projects ADD COLUMN completion_percentage INTEGER;
ALTER TABLE tasks ADD COLUMN recurrence_rule VARCHAR(255);
ALTER TABLE task_comments ADD COLUMN is_pinned BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN vacation_entitlement INTEGER;
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER;
ALTER TABLE projects ADD COLUMN compliance_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN linked_task_id INTEGER;
ALTER TABLE task_comments ADD COLUMN metadata_json TEXT;
ALTER TABLE project_assignments ADD COLUMN active_flag BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN social_security_last4 VARCHAR(4);
ALTER TABLE departments ADD COLUMN category_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN objective_statement TEXT;
ALTER TABLE tasks ADD COLUMN effort_units VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN mentions_list TEXT;
ALTER TABLE project_assignments ADD COLUMN remarks TEXT;
ALTER TABLE employees ADD COLUMN profile_picture_url VARCHAR(500);
ALTER TABLE departments ADD COLUMN contact_extension VARCHAR(10);
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE tasks ADD COLUMN phase_id INTEGER;
ALTER TABLE task_comments ADD COLUMN flag_count INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN skill_set_id INTEGER;
ALTER TABLE employees ADD COLUMN employment_type VARCHAR(50);
ALTER TABLE departments ADD COLUMN operational_status VARCHAR(50);
ALTER TABLE projects ADD COLUMN stakeholder_list TEXT;
ALTER TABLE tasks ADD COLUMN dependency_graph TEXT;
ALTER TABLE task_comments ADD COLUMN formatting_style VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN verification_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN secondary_phone VARCHAR(50);
ALTER TABLE departments ADD COLUMN primary_system_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN template_id INTEGER;
ALTER TABLE tasks ADD COLUMN archive_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN user_agent_info VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN approval_date DATE;
ALTER TABLE employees ADD COLUMN education_level VARCHAR(100);
ALTER TABLE departments ADD COLUMN zone_name VARCHAR(50);
ALTER TABLE projects ADD COLUMN launch_date DATE;
ALTER TABLE tasks ADD COLUMN milestone_marker BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN edit_history_log TEXT;
ALTER TABLE project_assignments ADD COLUMN role_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN salary_currency VARCHAR(5);
ALTER TABLE departments ADD COLUMN site_id VARCHAR(20);
ALTER TABLE projects ADD COLUMN access_rights_scope VARCHAR(50);
ALTER TABLE tasks ADD COLUMN escalation_threshold INTEGER;
ALTER TABLE task_comments ADD COLUMN language_code VARCHAR(5);
ALTER TABLE project_assignments ADD COLUMN performance_rating INTEGER;
ALTER TABLE employees ADD COLUMN bank_account_mask VARCHAR(20);
ALTER TABLE departments ADD COLUMN geo_region VARCHAR(100);
ALTER TABLE projects ADD COLUMN is_public BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN completion_criteria TEXT;
ALTER TABLE task_comments ADD COLUMN delivery_status VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN seniority_level VARCHAR(50)