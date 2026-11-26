DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS company_departments;
DROP TABLE IF EXISTS companies;
DROP TABLE IF EXISTS app_users;
DROP USER IF EXISTS app_manager;
DROP USER IF EXISTS app_readonly;

CREATE TABLE companies (
    company_id INT PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    industry VARCHAR(100),
    established_year INT,
    hq_location VARCHAR(255),
    is_active BOOLEAN DEFAULT TRUE,
    annual_revenue DECIMAL(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE company_departments (
    department_id INT PRIMARY KEY,
    company_id INT REFERENCES companies(company_id),
    name VARCHAR(255) NOT NULL,
    budget DECIMAL(15, 2),
    manager_name VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE app_users (
    user_id INT PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    role_type VARCHAR(50),
    is_locked BOOLEAN DEFAULT FALSE,
    last_login TIMESTAMP,
    account_created TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    company_id INT REFERENCES companies(company_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    priority_level INT,
    status VARCHAR(50),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_members (
    member_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    user_id INT REFERENCES app_users(user_id),
    role_assignment VARCHAR(100),
    joined_date DATE,
    is_lead BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_tasks (
    task_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    assigned_user_id INT REFERENCES app_users(user_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INT,
    actual_hours INT,
    difficulty_rating INT
);

CREATE USER app_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_readonly WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE companies TO app_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE company_departments TO app_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE app_users TO app_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO app_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_members TO app_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_tasks TO app_manager;

GRANT SELECT ON TABLE companies TO app_readonly;
GRANT SELECT ON TABLE company_departments TO app_readonly;
GRANT SELECT ON TABLE app_users TO app_readonly;
GRANT SELECT ON TABLE projects TO app_readonly;
GRANT SELECT ON TABLE project_members TO app_readonly;
GRANT SELECT ON TABLE project_tasks TO app_readonly;

INSERT INTO companies VALUES (1, 'TechCorp', 'Software', 2010, 'San Francisco', TRUE, 5000000.00, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);
INSERT INTO companies VALUES (2, 'DataSystems', 'Analytics', 2015, 'New York', TRUE, 2500000.00, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);
INSERT INTO companies VALUES (3, 'GreenEnergy', 'Utilities', 2020, 'Austin', TRUE, 1200000.00, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO app_users VALUES (1, 'admin_user', 'admin@tech.com', 'ADMIN', FALSE, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);
INSERT INTO app_users VALUES (2, 'dev_lead', 'dev@tech.com', 'MANAGER', FALSE, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);
INSERT INTO app_users VALUES (3, 'analyst_1', 'ana@data.com', 'USER', FALSE, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO company_departments VALUES (1, 1, 'Engineering', 1000000.00, 'John Doe', CURRENT_TIMESTAMP);
INSERT INTO company_departments VALUES (2, 2, 'R&D', 500000.00, 'Jane Smith', CURRENT_TIMESTAMP);

INSERT INTO projects VALUES (1, 1, 'Cloud Migration', 'Migrate servers to cloud', '2024-01-01', '2024-12-31', 1, 'IN_PROGRESS', CURRENT_TIMESTAMP);
INSERT INTO projects VALUES (2, 2, 'Data Cleanse', 'Remove duplicate entries', '2024-03-01', '2024-06-01', 2, 'NOT_STARTED', CURRENT_TIMESTAMP);

INSERT INTO project_members VALUES (1, 1, 1, 'Lead Architect', '2024-01-01', TRUE);
INSERT INTO project_members VALUES (2, 1, 2, 'Backend Dev', '2024-01-05', FALSE);
INSERT INTO project_members VALUES (3, 2, 3, 'Data Analyst', '2024-03-01', TRUE);

INSERT INTO project_tasks VALUES (1, 1, 1, 'Setup VPC', 'Network config', '2024-02-01', FALSE, 40, 0, 3);
INSERT INTO project_tasks VALUES (2, 1, 2, 'Implement Auth', 'OAuth setup', '2024-03-01', FALSE, 80, 0, 4);
INSERT INTO project_tasks VALUES (3, 2, 3, 'SQL Cleanup', 'Run delete scripts', '2024-04-01', FALSE, 20, 0, 2);

ALTER TABLE companies ADD COLUMN region VARCHAR(50);
ALTER TABLE companies ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN budget_limit DECIMAL(15, 2);
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE app_users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE app_users ADD COLUMN bio TEXT;
ALTER TABLE companies RENAME TO organization_data;
ALTER TABLE organization_data RENAME TO companies;
ALTER TABLE companies ALTER COLUMN name SET DATA TYPE VARCHAR(300);
ALTER TABLE projects ALTER COLUMN title SET DATA TYPE VARCHAR(300);
ALTER TABLE project_tasks ALTER COLUMN title SET DATA TYPE VARCHAR(300);
ALTER TABLE company_departments ALTER COLUMN name SET DATA TYPE VARCHAR(300);
ALTER TABLE app_users ALTER COLUMN username SET DATA TYPE VARCHAR(100);
ALTER TABLE app_users ALTER COLUMN email SET DATA TYPE VARCHAR(300);
ALTER TABLE project_members ALTER COLUMN role_assignment SET DATA TYPE VARCHAR(150);
ALTER TABLE company_departments ADD COLUMN floor_number INT;
ALTER TABLE project_tasks ADD COLUMN flag_priority BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN project_manager_id INT;
ALTER TABLE app_users ADD COLUMN last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE companies ADD COLUMN registration_code VARCHAR(50);
ALTER TABLE companies ADD COLUMN vat_number VARCHAR(50);
ALTER TABLE company_departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN status_code INT;
ALTER TABLE project_members ADD COLUMN security_clearance INT;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE app_users ADD COLUMN department_id INT;
ALTER TABLE projects ADD COLUMN department_id INT;
ALTER TABLE companies ADD COLUMN parent_company_id INT;
ALTER TABLE projects ADD COLUMN phase_number INT;
ALTER TABLE project_tasks ADD COLUMN tag_category VARCHAR(50);
ALTER TABLE app_users ADD COLUMN timezone VARCHAR(50);
ALTER TABLE project_members ADD COLUMN assignment_type VARCHAR(50);
ALTER TABLE company_departments ADD COLUMN office_building VARCHAR(100);
ALTER TABLE companies ADD COLUMN tax_status VARCHAR(20);
ALTER TABLE projects ADD COLUMN methodology VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INT;
ALTER TABLE app_users ADD COLUMN secondary_email VARCHAR(300);
ALTER TABLE companies ADD COLUMN is_public_traded BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN estimated_budget DECIMAL(15, 2);
ALTER TABLE project_tasks ADD COLUMN milestone_id INT;
ALTER TABLE company_departments ADD COLUMN contact_phone VARCHAR(20);
ALTER TABLE app_users ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE project_members ADD COLUMN is_remote BOOLEAN DEFAULT TRUE;
ALTER TABLE companies ADD COLUMN country_code VARCHAR(5);
ALTER TABLE projects ADD COLUMN client_id INT;
ALTER TABLE project_tasks ADD COLUMN attachment_count INT;
ALTER TABLE company_departments ADD COLUMN is_autonomous BOOLEAN DEFAULT TRUE;
ALTER TABLE app_users ADD COLUMN access_level INT;
ALTER TABLE project_members ADD COLUMN working_hours_per_week INT;
ALTER TABLE companies ADD COLUMN founded_date DATE;
ALTER TABLE projects ADD COLUMN complexity_score INT;
ALTER TABLE project_tasks ADD COLUMN verification_status VARCHAR(20);
ALTER TABLE company_departments ADD COLUMN head_office_id INT;
ALTER TABLE app_users ADD COLUMN birth_date DATE;
ALTER TABLE project_members ADD COLUMN manager_id INT;
ALTER TABLE companies ADD COLUMN legal_form VARCHAR(50);
ALTER TABLE projects ADD COLUMN target_market VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN sprint_id INT;
ALTER TABLE company_departments ADD COLUMN parent_dept_id INT;
ALTER TABLE app_users ADD COLUMN profile_picture_url VARCHAR(500);
ALTER TABLE project_members ADD COLUMN team_id INT;
ALTER TABLE companies ADD COLUMN website_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN kpi_goal VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN review_date TIMESTAMP;
ALTER TABLE company_departments ADD COLUMN floor_area_sqft DECIMAL(10, 2);
ALTER TABLE app_users ADD COLUMN status_indicator VARCHAR(20);
ALTER TABLE project_members ADD COLUMN skill_level INT;
ALTER TABLE companies ADD COLUMN primary_currency VARCHAR(3);
ALTER TABLE projects ADD COLUMN milestone_count INT;
ALTER TABLE project_tasks ADD COLUMN auto_generated_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE company_departments ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE app_users ADD COLUMN login_attempts INT DEFAULT 0;
ALTER TABLE project_members ADD COLUMN active_flag BOOLEAN DEFAULT TRUE;
ALTER TABLE companies ADD COLUMN audit_required BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN sustainability_score INT;
ALTER TABLE project_tasks ADD COLUMN recurring_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE company_departments ADD COLUMN operating_hours VARCHAR(100);
ALTER TABLE app_users ADD COLUMN recovery_code VARCHAR(100);
ALTER TABLE project_members ADD COLUMN project_access_token VARCHAR(255);
ALTER TABLE companies ADD COLUMN insurance_provider VARCHAR(100);
ALTER TABLE projects ADD COLUMN technical_debt_score INT;
ALTER TABLE project_tasks ADD COLUMN comment_count INT;
ALTER TABLE company_departments ADD COLUMN secondary_manager VARCHAR(255);
ALTER TABLE app_users ADD COLUMN last_password_change TIMESTAMP;
ALTER TABLE project_members ADD COLUMN note_about_user TEXT;
ALTER TABLE companies ADD COLUMN environmental_rating VARCHAR(10);
ALTER TABLE projects ADD COLUMN business_value_score INT;
ALTER TABLE project_tasks ADD COLUMN validation_code VARCHAR(20);
ALTER TABLE company_departments ADD COLUMN storage_capacity_gb INT;
ALTER TABLE app_users ADD COLUMN auth_method VARCHAR(20);
ALTER TABLE project_members ADD COLUMN temporary_access_until TIMESTAMP;
ALTER TABLE companies ADD COLUMN compliance_date DATE;
ALTER TABLE projects ADD COLUMN archived_status BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN resolution_date TIMESTAMP;
ALTER TABLE company_departments ADD COLUMN building_code VARCHAR(20);
ALTER TABLE app_users ADD COLUMN session_id VARCHAR(100);
ALTER TABLE project_members ADD COLUMN performance_rating INT;
ALTER TABLE companies ADD COLUMN support_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN risk_rating VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN ticket_id_external VARCHAR(50);