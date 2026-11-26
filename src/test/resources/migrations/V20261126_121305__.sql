DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_user;

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(50) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    office_location VARCHAR(255),
    budget NUMERIC(15, 2)
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE NOT NULL,
    salary INTEGER,
    job_title VARCHAR(100),
    is_manager BOOLEAN DEFAULT FALSE,
    termination_date DATE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE NOT NULL,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned',
    priority INTEGER DEFAULT 1,
    client_name VARCHAR(255),
    manager_id INTEGER REFERENCES employees(id)
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_in_project VARCHAR(100),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, employee_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    details TEXT,
    due_date TIMESTAMP WITH TIME ZONE,
    completed BOOLEAN DEFAULT FALSE,
    assigned_to INTEGER REFERENCES employees(id),
    estimated_hours INTEGER,
    actual_hours INTEGER,
    complexity_level INTEGER DEFAULT 1
);

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_admin;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user;

INSERT INTO departments (name, code, office_location, budget) VALUES ('Engineering', 'ENG-01', 'Floor 1', 500000);
INSERT INTO departments (name, code, office_location, budget) VALUES ('Sales', 'SAL-01', 'Floor 2', 200000);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, job_title) VALUES ('John', 'Doe', 'john.doe@corp.com', 1, '2020-01-10', 95000, 'Senior Dev');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, job_title) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 1, '2021-05-15', 92000, 'Backend Dev');
INSERT INTO projects (project_name, description, start_date, status, priority) VALUES ('Migration Alpha', 'Complex migration task', '2023-01-01', 'active', 5);
INSERT INTO project_tasks (project_id, title, assigned_to, estimated_hours) VALUES (1, 'Initial Schema setup', 1, 40);
INSERT INTO project_tasks (project_id, title, assigned_to, estimated_hours) VALUES (1, 'Data integrity tests', 2, 25);
INSERT INTO project_tasks (project_id, title, assigned_to, estimated_hours) VALUES (1, 'User permissions update', 1, 10);
INSERT INTO project_tasks (project_id, title, assigned_to, estimated_hours) VALUES (1, 'Query optimization', 2, 30);
INSERT INTO project_tasks (project_id, title, assigned_to, estimated_hours) VALUES (1, 'Documentation update', 1, 5);

ALTER TABLE employees ADD COLUMN last_login TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN priority_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN last_reviewed_by INTEGER;
ALTER TABLE departments ADD COLUMN region VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN cost_center VARCHAR(50);
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER;
ALTER TABLE employees ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE projects ADD COLUMN risk_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN approval_required BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN business_unit VARCHAR(100);
ALTER TABLE employees ADD COLUMN language_preference VARCHAR(20);
ALTER TABLE projects ADD COLUMN contract_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN tags VARCHAR(255);
ALTER TABLE departments ADD COLUMN internal_mail_stop VARCHAR(50);
ALTER TABLE employees ADD COLUMN preferred_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN stakeholder_email VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN resolution_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE departments ADD COLUMN site_id INTEGER;
ALTER TABLE employees ADD COLUMN work_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN project_lead_email VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN jira_ticket_ref VARCHAR(50);
ALTER TABLE departments ADD COLUMN legal_entity VARCHAR(100);
ALTER TABLE employees ADD COLUMN skills TEXT;
ALTER TABLE projects ADD COLUMN phase_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN reviewer_id INTEGER;
ALTER TABLE departments ADD COLUMN gl_account_code VARCHAR(50);
ALTER TABLE employees ADD COLUMN office_desk_number VARCHAR(10);
ALTER TABLE projects ADD COLUMN objective_statement TEXT;
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE departments ADD COLUMN supervisor_id INTEGER;
ALTER TABLE employees ADD COLUMN profile_picture_url TEXT;
ALTER TABLE projects ADD COLUMN delivery_date DATE;
ALTER TABLE project_tasks ADD COLUMN board_column_id INTEGER;
ALTER TABLE departments ADD COLUMN functional_group VARCHAR(100);
ALTER TABLE employees ADD COLUMN performance_rating INTEGER;
ALTER TABLE projects ADD COLUMN owner_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN effort_log_id INTEGER;
ALTER TABLE departments ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN last_promotion_date DATE;
ALTER TABLE projects ADD COLUMN milestone_count INTEGER;
ALTER TABLE project_tasks ADD COLUMN verification_status VARCHAR(50);
ALTER TABLE departments ADD COLUMN external_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN disciplinary_record TEXT;
ALTER TABLE projects ADD COLUMN client_segment VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN audit_timestamp TIMESTAMP WITH TIME ZONE;
ALTER TABLE departments ADD COLUMN active_date DATE;
ALTER TABLE employees ADD COLUMN training_status VARCHAR(50);
ALTER TABLE projects ADD COLUMN access_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN task_type_id INTEGER;
ALTER TABLE departments ADD COLUMN tier_level INTEGER;
ALTER TABLE employees ADD COLUMN salary_grade VARCHAR(10);
ALTER TABLE projects ADD COLUMN industry_type VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN archive_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE departments ADD COLUMN sort_order INTEGER;
ALTER TABLE employees ADD COLUMN employment_type VARCHAR(20);
ALTER TABLE projects ADD COLUMN launch_date DATE;
ALTER TABLE project_tasks ADD COLUMN block_reason TEXT;
ALTER TABLE departments ADD COLUMN classification_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN time_zone VARCHAR(50);
ALTER TABLE projects ADD COLUMN region_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN sequence_number INTEGER;
ALTER TABLE departments ADD COLUMN head_count_target INTEGER;
ALTER TABLE employees ADD COLUMN badge_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN billing_cycle VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN estimated_cost NUMERIC(15, 2)