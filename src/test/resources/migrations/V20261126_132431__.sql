DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS company_departments;
DROP TABLE IF EXISTS companies;
DROP TABLE IF EXISTS audit_logs;
DROP USER IF EXISTS app_user_read_write;
DROP USER IF EXISTS app_user_read_only;

CREATE TABLE companies (
    company_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    tax_id VARCHAR(50),
    established_date DATE,
    contact_email VARCHAR(255),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE company_departments (
    department_id SERIAL PRIMARY KEY,
    company_id INTEGER REFERENCES companies(company_id),
    department_name VARCHAR(100) NOT NULL,
    budget NUMERIC(15, 2),
    head_of_department VARCHAR(100),
    floor_number INTEGER
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES company_departments(department_id),
    project_name VARCHAR(255) NOT NULL,
    priority_level INTEGER DEFAULT 1,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    description TEXT
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    full_name VARCHAR(255) NOT NULL,
    role_title VARCHAR(100),
    hourly_rate NUMERIC(10, 2),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    assigned_to_member_id INTEGER REFERENCES project_members(member_id),
    due_date TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    comments TEXT
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    action_type VARCHAR(50),
    table_name VARCHAR(50),
    affected_row_id INTEGER,
    executed_by VARCHAR(100),
    execution_time TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE USER app_user_read_write WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user_read_only WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON companies TO app_user_read_write;
GRANT SELECT, INSERT, UPDATE, DELETE ON company_departments TO app_user_read_write;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO app_user_read_write;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO app_user_read_write;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO app_user_read_write;
GRANT SELECT, INSERT, UPDATE, DELETE ON audit_logs TO app_user_read_write;

GRANT SELECT ON companies TO app_user_read_only;
GRANT SELECT ON company_departments TO app_user_read_only;
GRANT SELECT ON projects TO app_user_read_only;
GRANT SELECT ON project_members TO app_user_read_only;
GRANT SELECT ON project_tasks TO app_user_read_only;
GRANT SELECT ON audit_logs TO app_user_read_only;

ALTER TABLE companies ADD COLUMN last_modified_by VARCHAR(100);
ALTER TABLE companies ADD COLUMN region_code VARCHAR(10);
ALTER TABLE companies ADD COLUMN compliance_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE companies ADD COLUMN internal_notes TEXT;
ALTER TABLE companies ADD COLUMN parent_company_id INTEGER;

ALTER TABLE company_departments ADD COLUMN office_building VARCHAR(100);
ALTER TABLE company_departments ADD COLUMN shift_pattern VARCHAR(50);
ALTER TABLE company_departments ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE company_departments ADD COLUMN is_remote_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE company_departments ADD COLUMN secondary_contact VARCHAR(100);

ALTER TABLE projects ADD COLUMN progress_percentage INTEGER;
ALTER TABLE projects ADD COLUMN budget_allocated NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN project_manager_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN milestone_count INTEGER;
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;

ALTER TABLE project_members ADD COLUMN skill_set TEXT;
ALTER TABLE project_members ADD COLUMN availability_status VARCHAR(50);
ALTER TABLE project_members ADD COLUMN employee_id_number VARCHAR(50);
ALTER TABLE project_members ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE project_members ADD COLUMN vacation_days_remaining INTEGER;

ALTER TABLE project_tasks ADD COLUMN difficulty_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN quality_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN review_status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN attachment_path TEXT;

ALTER TABLE audit_logs ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE audit_logs ADD COLUMN user_agent TEXT;
ALTER TABLE audit_logs ADD COLUMN session_id VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE audit_logs ADD COLUMN raw_data_snapshot TEXT;

INSERT INTO companies (name, tax_id, established_date, contact_email) VALUES ('Global Tech Solutions', 'TX-998877', '2010-05-20', 'admin@globaltech.com');
INSERT INTO company_departments (company_id, department_name, budget, head_of_department, floor_number) VALUES (1, 'Engineering', 5000000.00, 'Jane Doe', 5);
INSERT INTO projects (department_id, project_name, priority_level, start_date, status) VALUES (1, 'Cloud Migration', 1, '2023-01-01', 'In-Progress');
INSERT INTO project_members (project_id, full_name, role_title, hourly_rate) VALUES (1, 'John Smith', 'Lead Developer', 150.00);
INSERT INTO project_tasks (project_id, task_name, assigned_to_member_id, due_date, estimated_hours) VALUES (1, 'Database Schema Design', 1, '2023-12-31', 40);
INSERT INTO audit_logs (action_type, table_name, affected_row_id, executed_by) VALUES ('INSERT', 'projects', 1, 'admin');