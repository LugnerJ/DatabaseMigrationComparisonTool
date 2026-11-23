DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS company_departments;
DROP TABLE IF EXISTS companies;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS migration_app_user;

CREATE USER migration_app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE companies (
    company_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    industry VARCHAR(100),
    registration_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    tax_identifier VARCHAR(50) UNIQUE,
    headquarters_city VARCHAR(100),
    annual_revenue NUMERIC(15, 2)
);

CREATE TABLE company_departments (
    department_id SERIAL PRIMARY KEY,
    company_id INTEGER REFERENCES companies(company_id),
    department_name VARCHAR(100) NOT NULL,
    manager_email VARCHAR(255),
    budget_allocation NUMERIC(12, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    date_of_birth DATE,
    department_id INTEGER REFERENCES company_departments(department_id),
    is_verified BOOLEAN DEFAULT FALSE,
    last_login_at TIMESTAMP,
    profile_bio TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned',
    priority_level INTEGER DEFAULT 1,
    lead_user_id INTEGER REFERENCES users(user_id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_description VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES users(user_id),
    estimated_hours INTEGER,
    actual_hours INTEGER,
    deadline_date DATE,
    completion_percentage INTEGER DEFAULT 0,
    task_notes TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

ALTER TABLE companies ADD COLUMN website_url VARCHAR(255);
ALTER TABLE companies ADD COLUMN employee_count INTEGER;
ALTER TABLE companies ADD COLUMN support_phone VARCHAR(50);
ALTER TABLE companies ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE companies ADD COLUMN is_public_traded BOOLEAN DEFAULT FALSE;
ALTER TABLE companies ADD COLUMN stock_symbol VARCHAR(10);
ALTER TABLE companies ADD COLUMN last_audit_date DATE;
ALTER TABLE companies ADD COLUMN main_contact_name VARCHAR(100);

ALTER TABLE users ADD COLUMN phone_number VARCHAR(30);
ALTER TABLE users ADD COLUMN address_street VARCHAR(255);
ALTER TABLE users ADD COLUMN address_city VARCHAR(100);
ALTER TABLE users ADD COLUMN address_zip VARCHAR(20);
ALTER TABLE users ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE users ADD COLUMN account_status VARCHAR(20);
ALTER TABLE users ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE users ADD COLUMN access_level_code INTEGER;

ALTER TABLE projects ADD COLUMN budget_total NUMERIC(14, 2);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN milestone_count INTEGER;
ALTER TABLE projects ADD COLUMN project_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN remote_access_required BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN repository_url VARCHAR(255);
ALTER TABLE projects ADD COLUMN deployment_environment VARCHAR(50);

ALTER TABLE project_tasks ADD COLUMN priority_value INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_blocked BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN blocker_reason TEXT;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN quality_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN time_logged_total INTEGER;
ALTER TABLE project_tasks ADD COLUMN resolution_summary TEXT;
ALTER TABLE project_tasks ADD COLUMN reviewer_id INTEGER REFERENCES users(user_id);

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO migration_app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO migration_app_user;

INSERT INTO companies (name, industry, tax_identifier, annual_revenue) VALUES ('Enterprise Corp', 'Technology', 'TX-998877', 5000000.00);
INSERT INTO company_departments (company_id, department_name, budget_allocation) VALUES (1, 'Engineering', 150000.00);
INSERT INTO users (username, email, first_name, last_name, department_id) VALUES ('admin_user', 'admin@example.com', 'Admin', 'User', 1);
INSERT INTO projects (title, status, lead_user_id) VALUES ('Core System Migration', 'in-progress', 1);
INSERT INTO project_tasks (project_id, title, assigned_to) VALUES (1, 'Database Refactoring', 1);

UPDATE projects SET status = 'active' WHERE project_id = 1;
UPDATE companies SET is_public_traded = TRUE WHERE name = 'Enterprise Corp';
UPDATE users SET is_verified = TRUE WHERE username = 'admin_user';

INSERT INTO companies (name, industry, tax_identifier) VALUES ('Consulting Firm', 'Legal', 'TX-112233');
INSERT INTO company_departments (company_id, department_name) VALUES (2, 'Operations');
INSERT INTO users (username, email, first_name, last_name) VALUES ('consultant_dev', 'dev@consulting.com', 'Dev', 'Consultant');
INSERT INTO projects (title, status) VALUES ('Initial Audit', 'completed');
INSERT INTO project_tasks (project_id, title) VALUES (2, 'Review Documentation');

UPDATE project_tasks SET completion_percentage = 100 WHERE title = 'Review Documentation';
UPDATE users SET account_status = 'active' WHERE username = 'consultant_dev';
UPDATE company_departments SET manager_email = 'boss@consulting.com' WHERE department_name = 'Operations';
UPDATE companies SET headquarters_city = 'New York' WHERE industry = 'Legal';
UPDATE projects SET end_date = CURRENT_DATE WHERE status = 'completed';

INSERT INTO companies (name, industry) VALUES ('Startup A', 'Fintech');
INSERT INTO company_departments (company_id, department_name) VALUES (3, 'Development');
INSERT INTO users (username, email, first_name) VALUES ('founder_a', 'founder@startup.a', 'Founder');
INSERT INTO projects (title, status) VALUES ('Product Launch', 'planned');
INSERT INTO project_tasks (project_id, title) VALUES (3, 'MVP Development');

UPDATE project_tasks SET priority_value = 1 WHERE title = 'MVP Development';
UPDATE projects SET priority_level = 5 WHERE title = 'Product Launch';
UPDATE users SET preferred_language = 'en' WHERE username = 'founder_a';
UPDATE companies SET employee_count = 5 WHERE name = 'Startup A';
UPDATE company_departments SET budget_allocation = 50000.00 WHERE department_name = 'Development';