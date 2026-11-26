DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS company_departments;
DROP TABLE IF EXISTS companies;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS application_user_01;
DROP USER IF EXISTS application_user_02;

CREATE USER application_user_01 WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER application_user_02 WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    role VARCHAR(50) DEFAULT 'user'
);

CREATE TABLE companies (
    company_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    registration_date DATE DEFAULT CURRENT_DATE,
    revenue_estimate NUMERIC(15, 2)
);

CREATE TABLE company_departments (
    department_id SERIAL PRIMARY KEY,
    company_id INTEGER REFERENCES companies(company_id),
    department_name VARCHAR(100),
    budget NUMERIC(15, 2),
    head_of_department VARCHAR(255)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES company_departments(department_id),
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    assigned_role VARCHAR(100),
    access_level INTEGER DEFAULT 1
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_title VARCHAR(255),
    priority INTEGER DEFAULT 0,
    deadline TIMESTAMP,
    assigned_to_user INTEGER REFERENCES users(user_id),
    description TEXT
);

INSERT INTO users (username, email, role) VALUES ('admin_user', 'admin@corp.com', 'admin');
INSERT INTO users (username, email, role) VALUES ('dev_user_01', 'dev1@corp.com', 'developer');
INSERT INTO users (username, email, role) VALUES ('dev_user_02', 'dev2@corp.com', 'developer');

INSERT INTO companies (name, location, revenue_estimate) VALUES ('Tech Corp', 'San Francisco', 5000000.00);
INSERT INTO company_departments (company_id, department_name, budget) VALUES (1, 'Engineering', 100000.00);
INSERT INTO projects (department_id, project_name, status) VALUES (1, 'Cloud Migration', 'IN_PROGRESS');
INSERT INTO project_tasks (project_id, task_title, priority, description) VALUES (1, 'Database Refactor', 5, 'Migrate schemas to new architecture');

GRANT SELECT ON users TO application_user_01;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO application_user_01;
GRANT SELECT ON companies TO application_user_02;
GRANT SELECT ON company_departments TO application_user_02;

ALTER TABLE users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE companies ADD COLUMN industry_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE projects ADD COLUMN manager_id INTEGER REFERENCES users(user_id);
ALTER TABLE users ADD COLUMN department_id INTEGER;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN address VARCHAR(255);
ALTER TABLE users ADD COLUMN zip_code VARCHAR(10);
ALTER TABLE users ADD COLUMN country VARCHAR(100);
ALTER TABLE users ADD COLUMN date_of_birth DATE;
ALTER TABLE users ADD COLUMN profile_picture_url VARCHAR(500);
ALTER TABLE companies ADD COLUMN ceo_name VARCHAR(255);
ALTER TABLE companies ADD COLUMN ticker_symbol VARCHAR(10);
ALTER TABLE companies ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE companies ADD COLUMN website_url VARCHAR(255);
ALTER TABLE companies ADD COLUMN employee_count INTEGER;
ALTER TABLE companies ADD COLUMN is_public BOOLEAN;
ALTER TABLE company_departments ADD COLUMN floor_number INTEGER;
ALTER TABLE company_departments ADD COLUMN extension_number VARCHAR(10);
ALTER TABLE company_departments ADD COLUMN is_remote_friendly BOOLEAN;
ALTER TABLE projects ADD COLUMN budget_allocated NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN documentation_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN git_repository_url VARCHAR(500);
ALTER TABLE project_members ADD COLUMN joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN is_milestone BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN complexity_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN blocked_by_task_id INTEGER;
ALTER TABLE users ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE users ADD COLUMN timezone VARCHAR(50);
ALTER TABLE users ADD COLUMN notification_preference VARCHAR(20);
ALTER TABLE users ADD COLUMN theme_preference VARCHAR(20);
ALTER TABLE companies ADD COLUMN foundation_year INTEGER;
ALTER TABLE companies ADD COLUMN hq_phone VARCHAR(20);
ALTER TABLE companies ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE company_departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN stakeholder_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN project_lead_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN internal_code_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN category_tag VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN created_by_user_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN last_updated_by_user_id INTEGER;
ALTER TABLE users ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE users ADD COLUMN office_building VARCHAR(100);
ALTER TABLE users ADD COLUMN cube_number VARCHAR(10);
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN dependency_graph TEXT;
ALTER TABLE project_tasks ADD COLUMN sub_task_count INTEGER;
ALTER TABLE project_tasks ADD COLUMN time_spent_total INTEGER;
ALTER TABLE users ADD COLUMN skill_set TEXT;
ALTER TABLE users ADD COLUMN certification_list TEXT;
ALTER TABLE users ADD COLUMN years_of_experience INTEGER;
ALTER TABLE companies ADD COLUMN stock_exchange VARCHAR(50);
ALTER TABLE company_departments ADD COLUMN is_outsourced BOOLEAN;
ALTER TABLE projects ADD COLUMN q1_goal TEXT;
ALTER TABLE projects ADD COLUMN q2_goal TEXT;
ALTER TABLE projects ADD COLUMN q3_goal TEXT;
ALTER TABLE projects ADD COLUMN q4_goal TEXT;
ALTER TABLE project_tasks ADD COLUMN is_verified BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN quality_rating INTEGER;
ALTER TABLE project_tasks ADD COLUMN qa_engineer_id INTEGER;
ALTER TABLE users ADD COLUMN emergency_contact_name VARCHAR(255);
ALTER TABLE users ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE users ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE users ADD COLUMN salary_band VARCHAR(20);
ALTER TABLE companies ADD COLUMN sector VARCHAR(100);
ALTER TABLE companies ADD COLUMN region VARCHAR(100);
ALTER TABLE company_departments ADD COLUMN performance_metric_score NUMERIC(5, 2);
ALTER TABLE projects ADD COLUMN environment_type VARCHAR(20);
ALTER TABLE projects ADD COLUMN deployment_frequency VARCHAR(50);
ALTER TABLE projects ADD COLUMN monitoring_url VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN ticket_system_reference VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN deployment_environment VARCHAR(20);
ALTER TABLE users ADD COLUMN last_password_change TIMESTAMP;
ALTER TABLE users ADD COLUMN password_reset_token VARCHAR(255);
ALTER TABLE users ADD COLUMN two_factor_enabled BOOLEAN;
ALTER TABLE companies ADD COLUMN privacy_policy_url VARCHAR(500);
ALTER TABLE companies ADD COLUMN terms_of_service_url VARCHAR(500);
ALTER TABLE company_departments ADD COLUMN office_capacity INTEGER;
ALTER TABLE projects ADD COLUMN project_type VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN peer_review_required BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN peer_reviewer_user_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN code_coverage_percentage NUMERIC(5, 2);
ALTER TABLE users ADD COLUMN hire_date DATE;
ALTER TABLE users ADD COLUMN termination_date DATE;
ALTER TABLE users ADD COLUMN manager_id INTEGER REFERENCES users(user_id);
ALTER TABLE users ADD COLUMN direct_report_count INTEGER;
ALTER TABLE users ADD COLUMN office_location_city VARCHAR(100);
ALTER TABLE companies ADD COLUMN is_subsidiary BOOLEAN;
ALTER TABLE companies ADD COLUMN parent_company_id INTEGER;
ALTER TABLE company_departments ADD COLUMN profit_center_id VARCHAR(20);
ALTER TABLE projects ADD COLUMN currency_code VARCHAR(3);
ALTER TABLE project_tasks ADD COLUMN archived_date TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN is_urgent BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN reminder_sent BOOLEAN;
ALTER TABLE users ADD COLUMN login_attempts INTEGER;
ALTER TABLE users ADD COLUMN locked_until TIMESTAMP;
ALTER TABLE projects ADD COLUMN maintenance_status VARCHAR(20);
ALTER TABLE projects ADD COLUMN primary_tech_stack VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN effort_estimate_points INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_story_points INTEGER;
ALTER TABLE project_tasks ADD COLUMN acceptance_criteria TEXT;
ALTER TABLE project_tasks ADD COLUMN external_client_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN jira_ticket_id VARCHAR(50)