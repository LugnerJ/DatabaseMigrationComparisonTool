DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS company_departments;
DROP TABLE IF EXISTS companies;
DROP TABLE IF EXISTS audit_logs;
DROP USER IF EXISTS app_user_manager;
DROP USER IF EXISTS app_user_read;

CREATE TABLE companies (
    company_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    tax_id VARCHAR(50) UNIQUE,
    founded_date DATE,
    is_active BOOLEAN DEFAULT TRUE,
    hq_country VARCHAR(100),
    hq_city VARCHAR(100),
    website_url VARCHAR(500),
    notes TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE company_departments (
    department_id SERIAL PRIMARY KEY,
    company_id INT NOT NULL REFERENCES companies(company_id),
    name VARCHAR(255) NOT NULL,
    manager_name VARCHAR(255),
    budget_allocation NUMERIC(15, 2),
    is_operational BOOLEAN DEFAULT TRUE,
    floor_number INT,
    contact_email VARCHAR(255),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    department_id INT NOT NULL REFERENCES company_departments(department_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    status VARCHAR(50),
    start_date DATE,
    estimated_end_date DATE,
    priority_level INT,
    total_budget NUMERIC(15, 2),
    is_public BOOLEAN DEFAULT FALSE,
    project_lead VARCHAR(255),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INT NOT NULL REFERENCES projects(project_id),
    full_name VARCHAR(255) NOT NULL,
    role_title VARCHAR(100),
    join_date DATE,
    hourly_rate NUMERIC(10, 2),
    email_address VARCHAR(255),
    is_contractor BOOLEAN DEFAULT FALSE,
    security_clearance_level INT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT NOT NULL REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    task_description TEXT,
    assigned_to_member_id INT REFERENCES project_members(member_id),
    due_date DATE,
    progress_percentage INT DEFAULT 0,
    is_blocked BOOLEAN DEFAULT FALSE,
    difficulty_score INT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    operation_type VARCHAR(50),
    user_identity VARCHAR(100),
    event_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    affected_row_id INT,
    old_value TEXT,
    new_value TEXT,
    ip_address VARCHAR(45),
    description TEXT
);

CREATE USER app_user_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user_read WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_user_manager;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_user_read;

ALTER TABLE companies ADD COLUMN IF NOT EXISTS internal_code VARCHAR(20);
ALTER TABLE companies ADD COLUMN IF NOT EXISTS region_code VARCHAR(10);
ALTER TABLE companies ADD COLUMN IF NOT EXISTS vat_number VARCHAR(50);
ALTER TABLE companies ADD COLUMN IF NOT EXISTS registration_number VARCHAR(100);
ALTER TABLE companies ADD COLUMN IF NOT EXISTS iso_standard_cert VARCHAR(50);

ALTER TABLE company_departments ADD COLUMN IF NOT EXISTS office_phone VARCHAR(50);
ALTER TABLE company_departments ADD COLUMN IF NOT EXISTS cost_center_id VARCHAR(50);
ALTER TABLE company_departments ADD COLUMN IF NOT EXISTS head_office_location VARCHAR(200);
ALTER TABLE company_departments ADD COLUMN IF NOT EXISTS is_remote_friendly BOOLEAN DEFAULT TRUE;

ALTER TABLE projects ADD COLUMN IF NOT EXISTS category_tag VARCHAR(100);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS currency_code VARCHAR(3);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS risk_assessment_score INT;

ALTER TABLE project_members ADD COLUMN IF NOT EXISTS phone_number VARCHAR(50);
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS department_ref VARCHAR(50);
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS emergency_contact VARCHAR(255);

ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS dependency_task_id INT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS time_logged_hours NUMERIC(10, 2);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS verification_status VARCHAR(50);

CREATE INDEX idx_companies_name ON companies(name);
CREATE INDEX idx_projects_status ON projects(status);
CREATE INDEX idx_tasks_due_date ON project_tasks(due_date);
CREATE INDEX idx_logs_timestamp ON audit_logs(event_timestamp);
CREATE INDEX idx_members_project ON project_members(project_id);
CREATE INDEX idx_dept_company ON company_departments(company_id);

INSERT INTO companies (name, tax_id, hq_country) VALUES ('Global Tech Solutions', 'TX-998877', 'USA');
INSERT INTO company_departments (company_id, name, budget_allocation) VALUES (1, 'Engineering', 500000.00);
INSERT INTO projects (department_id, title, status) VALUES (1, 'Database Migration Phase 1', 'In Progress');
INSERT INTO project_members (project_id, full_name) VALUES (1, 'System Administrator');
INSERT INTO project_tasks (project_id, task_name, progress_percentage) VALUES (1, 'Schema Creation', 100);
INSERT INTO audit_logs (table_name, operation_type, user_identity) VALUES ('companies', 'INSERT', 'admin');