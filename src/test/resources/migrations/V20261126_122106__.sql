DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS db_admin;
DROP USER IF EXISTS db_reader;
DROP USER IF EXISTS db_writer;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    office_location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    job_title VARCHAR(100),
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    manager_id INTEGER REFERENCES employees(id),
    priority_level INTEGER
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    details TEXT,
    assigned_to INTEGER REFERENCES employees(id),
    due_date TIMESTAMP,
    estimated_hours INTEGER,
    completed_at TIMESTAMP
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    author_id INTEGER REFERENCES employees(id),
    content TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_description TEXT,
    allocated_percentage INTEGER,
    assignment_start DATE
);

CREATE USER db_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER db_reader WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER db_writer WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO db_admin;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO db_reader;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO db_writer;

INSERT INTO departments (name, code, office_location, budget) VALUES ('Engineering', 'ENG', 'Building A', 500000.00);
INSERT INTO departments (name, code, office_location, budget) VALUES ('Human Resources', 'HR', 'Building B', 150000.00);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, job_title, salary) VALUES ('John', 'Doe', 'jdoe@corp.com', '2020-01-15', 1, 'Software Engineer', 95000);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, job_title, salary) VALUES ('Jane', 'Smith', 'jsmith@corp.com', '2019-05-20', 1, 'Senior Engineer', 120000);
INSERT INTO projects (title, description, start_date, end_date, status, manager_id, priority_level) VALUES ('Cloud Migration', 'Migrate on-prem servers to cloud', '2023-01-01', '2023-12-31', 'IN_PROGRESS', 2, 1);
INSERT INTO tasks (project_id, title, details, assigned_to, due_date, estimated_hours) VALUES (1, 'Setup VPC', 'Configure network VPC and subnets', 1, '2023-02-01', 40);
INSERT INTO tasks (project_id, title, details, assigned_to, due_date, estimated_hours) VALUES (1, 'Database Migration', 'Migrate legacy data', 2, '2023-03-01', 80);
INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 2, 'Starting initial configuration.');
INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 1, 'VPC peering requested.');
INSERT INTO project_assignments (project_id, employee_id, role_description, allocated_percentage, assignment_start) VALUES (1, 1, 'Backend Lead', 100, '2023-01-01');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE tasks ADD COLUMN blocker_task_id INTEGER;
ALTER TABLE tasks ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN address_line1 VARCHAR(255);
ALTER TABLE employees ADD COLUMN address_line2 VARCHAR(255);
ALTER TABLE employees ADD COLUMN city VARCHAR(100);
ALTER TABLE employees ADD COLUMN state VARCHAR(50);
ALTER TABLE employees ADD COLUMN zip_code VARCHAR(20);
ALTER TABLE tasks ADD COLUMN tags TEXT;
ALTER TABLE tasks ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN owner_team_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN created_by_user VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN last_modified TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE departments ADD COLUMN region VARCHAR(100);
ALTER TABLE departments ADD COLUMN cost_center_id INTEGER;
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(255);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN public_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN visibility_setting VARCHAR(50);
ALTER TABLE tasks ADD COLUMN testing_status VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN edit_count INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN performance_rating INTEGER;
ALTER TABLE projects ADD COLUMN repository_link VARCHAR(500);
ALTER TABLE employees ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE departments ADD COLUMN division_name VARCHAR(100);
ALTER TABLE tasks ADD COLUMN jira_ticket_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN phase VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN manager_approval BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE employees ADD COLUMN linkedin_url VARCHAR(500);
ALTER TABLE tasks ADD COLUMN effort_actual INTEGER;
ALTER TABLE task_comments ADD COLUMN parent_comment_id INTEGER;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE departments ADD COLUMN establishment_date DATE;
ALTER TABLE employees ADD COLUMN dietary_restrictions VARCHAR(255);
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE projects ADD COLUMN template_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN daily_standup_participation BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN has_external_contractors BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN social_security_number_hash VARCHAR(255);
ALTER TABLE projects ADD COLUMN total_milestones INTEGER;
ALTER TABLE tasks ADD COLUMN acceptance_criteria TEXT;
ALTER TABLE task_comments ADD COLUMN reaction_code VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN offboarding_complete BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN revenue_stream VARCHAR(100);
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(50);
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE tasks ADD COLUMN documentation_url VARCHAR(500);
ALTER TABLE task_comments ADD COLUMN visibility_group VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN resource_type VARCHAR(50);
ALTER TABLE departments ADD COLUMN building_id INTEGER;
ALTER TABLE employees ADD COLUMN remote_work_status BOOLEAN;
ALTER TABLE projects ADD COLUMN approval_date TIMESTAMP;
ALTER TABLE tasks ADD COLUMN dependency_graph_nodes TEXT;
ALTER TABLE task_comments ADD COLUMN sentiment_score NUMERIC(3, 2);
ALTER TABLE project_assignments ADD COLUMN contract_id VARCHAR(100);
ALTER TABLE departments ADD COLUMN head_count_target INTEGER;
ALTER TABLE employees ADD COLUMN probation_end_date DATE;
ALTER TABLE projects ADD COLUMN financial_account_id VARCHAR(100);
ALTER TABLE tasks ADD COLUMN review_required BOOLEAN;
ALTER TABLE task_comments ADD COLUMN file_attachment_path VARCHAR(500);
ALTER TABLE project_assignments ADD COLUMN hourly_billing_rate NUMERIC(10, 2);
ALTER TABLE departments ADD COLUMN annual_audit_date DATE;
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE projects ADD COLUMN legal_compliance_check BOOLEAN;
ALTER TABLE tasks ADD COLUMN last_status_change TIMESTAMP;
ALTER TABLE task_comments ADD COLUMN pinned_by_user VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN work_from_home_days INTEGER;
ALTER TABLE departments ADD COLUMN department_head_signature VARCHAR(255);
ALTER TABLE employees ADD COLUMN blood_donor BOOLEAN;
ALTER TABLE projects ADD COLUMN q1_goal VARCHAR(255);
ALTER TABLE projects ADD COLUMN q2_goal VARCHAR(255);
ALTER TABLE projects ADD COLUMN q3_goal VARCHAR(255);
ALTER TABLE projects ADD COLUMN q4_goal VARCHAR(255);
ALTER TABLE tasks ADD COLUMN qa_owner_id INTEGER;
ALTER TABLE task_comments ADD COLUMN system_log_entry BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN vacation_entitlement_days INTEGER;
ALTER TABLE departments ADD COLUMN fiscal_year_start_month INTEGER;
ALTER TABLE employees ADD COLUMN retirement_plan_enrolled BOOLEAN;