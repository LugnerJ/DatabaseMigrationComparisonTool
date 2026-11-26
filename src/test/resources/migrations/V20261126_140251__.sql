DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS company_departments;
DROP TABLE IF EXISTS companies;
DROP TABLE IF EXISTS system_logs;
DROP USER IF EXISTS service_app_user;
CREATE USER service_app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE companies (
    company_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    industry VARCHAR(100),
    registration_date DATE DEFAULT CURRENT_DATE,
    active BOOLEAN DEFAULT TRUE,
    tax_identifier VARCHAR(50),
    website_url VARCHAR(255)
);
CREATE TABLE company_departments (
    department_id SERIAL PRIMARY KEY,
    company_id INTEGER REFERENCES companies(company_id),
    name VARCHAR(100) NOT NULL,
    floor_number INTEGER,
    budget NUMERIC(15, 2)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES company_departments(department_id),
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INTEGER,
    total_estimated_hours INTEGER
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    full_name VARCHAR(255) NOT NULL,
    email VARCHAR(255),
    role_title VARCHAR(100),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_member_id INTEGER REFERENCES project_members(member_id),
    task_description TEXT,
    deadline TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    severity_level VARCHAR(20)
);
CREATE TABLE system_logs (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(50),
    event_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    actor_user VARCHAR(100),
    details TEXT
);
GRANT SELECT, INSERT, UPDATE ON companies TO service_app_user;
GRANT SELECT, INSERT, UPDATE ON company_departments TO service_app_user;
GRANT SELECT, INSERT, UPDATE ON projects TO service_app_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO service_app_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO service_app_user;
GRANT SELECT, INSERT ON system_logs TO service_app_user;
INSERT INTO companies (name, industry, tax_identifier) VALUES ('Tech Innovations Inc', 'Software', 'TAX-12345');
INSERT INTO company_departments (company_id, name, floor_number, budget) VALUES (1, 'Engineering', 2, 500000.00);
INSERT INTO projects (department_id, project_name, status, total_estimated_hours) VALUES (1, 'Cloud Migration', 'In Progress', 1200);
INSERT INTO project_members (project_id, full_name, role_title) VALUES (1, 'Alice Johnson', 'Lead Developer');
INSERT INTO project_tasks (project_id, assigned_member_id, task_description, severity_level) VALUES (1, 1, 'Setup Kubernetes Cluster', 'High');
INSERT INTO system_logs (event_type, actor_user, details) VALUES ('INIT', 'admin', 'System initialized with schema version 1.0.0');
ALTER TABLE companies ADD COLUMN last_audit_date DATE;
ALTER TABLE companies ADD COLUMN region_code VARCHAR(10);
ALTER TABLE companies ADD COLUMN contact_person VARCHAR(255);
ALTER TABLE companies ADD COLUMN internal_rating INTEGER;
ALTER TABLE companies ADD COLUMN is_public_listed BOOLEAN;
ALTER TABLE companies ADD COLUMN founder_name VARCHAR(255);
ALTER TABLE companies ADD COLUMN office_address TEXT;
ALTER TABLE companies ADD COLUMN primary_currency VARCHAR(5);
ALTER TABLE companies ADD COLUMN annual_revenue NUMERIC(20, 2);
ALTER TABLE companies ADD COLUMN employee_count INTEGER;
ALTER TABLE company_departments ADD COLUMN manager_name VARCHAR(255);
ALTER TABLE company_departments ADD COLUMN office_phone VARCHAR(50);
ALTER TABLE company_departments ADD COLUMN is_active BOOLEAN;
ALTER TABLE company_departments ADD COLUMN room_count INTEGER;
ALTER TABLE company_departments ADD COLUMN has_remote_policy BOOLEAN;
ALTER TABLE company_departments ADD COLUMN department_code VARCHAR(10);
ALTER TABLE company_departments ADD COLUMN creation_reason TEXT;
ALTER TABLE company_departments ADD COLUMN security_clearance_level VARCHAR(20);
ALTER TABLE company_departments ADD COLUMN alternate_email VARCHAR(255);
ALTER TABLE company_departments ADD COLUMN working_hours_range VARCHAR(50);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN project_lead VARCHAR(255);
ALTER TABLE projects ADD COLUMN documentation_url VARCHAR(255);
ALTER TABLE projects ADD COLUMN risk_score INTEGER;
ALTER TABLE projects ADD COLUMN git_repository_link VARCHAR(500);
ALTER TABLE projects ADD COLUMN meeting_room_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN project_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN deployment_frequency VARCHAR(50);
ALTER TABLE projects ADD COLUMN language_stack VARCHAR(100);
ALTER TABLE projects ADD COLUMN is_under_maintenance BOOLEAN;
ALTER TABLE project_members ADD COLUMN phone_number VARCHAR(50);
ALTER TABLE project_members ADD COLUMN address TEXT;
ALTER TABLE project_members ADD COLUMN social_security_number VARCHAR(20);
ALTER TABLE project_members ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE project_members ADD COLUMN emergency_phone VARCHAR(50);
ALTER TABLE project_members ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE project_members ADD COLUMN years_of_experience INTEGER;
ALTER TABLE project_members ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE project_members ADD COLUMN previous_employer VARCHAR(255);
ALTER TABLE project_members ADD COLUMN skype_handle VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN priority_order INTEGER;
ALTER TABLE project_tasks ADD COLUMN estimated_cost NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN blocker_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN resolution_notes TEXT;
ALTER TABLE project_tasks ADD COLUMN verification_status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN related_jira_ticket VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN is_automated BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN platform_target VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN test_coverage_percentage INTEGER;
ALTER TABLE project_tasks ADD COLUMN deployment_environment VARCHAR(50);
ALTER TABLE system_logs ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE system_logs ADD COLUMN session_id VARCHAR(100);
ALTER TABLE system_logs ADD COLUMN severity VARCHAR(20);
ALTER TABLE system_logs ADD COLUMN component_name VARCHAR(100);
ALTER TABLE system_logs ADD COLUMN stack_trace TEXT;
ALTER TABLE system_logs ADD COLUMN retry_count INTEGER;
ALTER TABLE system_logs ADD COLUMN request_id VARCHAR(100);
ALTER TABLE system_logs ADD COLUMN latency_ms INTEGER;
ALTER TABLE system_logs ADD COLUMN browser_info VARCHAR(255);
ALTER TABLE system_logs ADD COLUMN is_resolved BOOLEAN;