DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS company_departments;
DROP TABLE IF EXISTS companies;
DROP TABLE IF EXISTS users_profiles;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_read_only;

CREATE TABLE companies (
    company_id SERIAL PRIMARY KEY,
    company_name VARCHAR(255) NOT NULL,
    tax_identifier VARCHAR(100) UNIQUE,
    registration_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    hq_country VARCHAR(100),
    annual_revenue NUMERIC(15, 2)
);

CREATE TABLE company_departments (
    department_id SERIAL PRIMARY KEY,
    company_id INTEGER REFERENCES companies(company_id),
    department_name VARCHAR(255) NOT NULL,
    budget_allocation NUMERIC(12, 2),
    manager_email VARCHAR(255),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE users_profiles (
    user_id SERIAL PRIMARY KEY,
    full_name VARCHAR(255) NOT NULL,
    email_address VARCHAR(255) UNIQUE NOT NULL,
    phone_number VARCHAR(50),
    date_of_birth DATE,
    account_created TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP WITH TIME ZONE,
    is_verified BOOLEAN DEFAULT FALSE,
    security_level INTEGER DEFAULT 1
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    company_id INTEGER REFERENCES companies(company_id),
    project_name VARCHAR(500) NOT NULL,
    start_date DATE NOT NULL,
    estimated_end_date DATE,
    priority_rank INTEGER DEFAULT 0,
    project_status VARCHAR(50) DEFAULT 'draft',
    project_description TEXT
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_profiles(user_id),
    role_description VARCHAR(255),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users_profiles(user_id),
    task_title VARCHAR(255) NOT NULL,
    task_notes TEXT,
    deadline TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE,
    completion_date TIMESTAMP WITH TIME ZONE,
    effort_hours INTEGER DEFAULT 0
);

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_read_only WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_read_only;

INSERT INTO companies (company_name, tax_identifier, hq_country, annual_revenue) VALUES ('Global Tech Solutions', 'TAX-1001', 'Germany', 5000000.00);
INSERT INTO companies (company_name, tax_identifier, hq_country, annual_revenue) VALUES ('Innovate Data Corp', 'TAX-1002', 'USA', 7500000.50);
INSERT INTO companies (company_name, tax_identifier, hq_country, annual_revenue) VALUES ('Green Energy Systems', 'TAX-1003', 'France', 2300000.75);

INSERT INTO users_profiles (full_name, email_address, security_level) VALUES ('Alice Smith', 'alice@company.com', 10);
INSERT INTO users_profiles (full_name, email_address, security_level) VALUES ('Bob Jones', 'bob@company.com', 5);
INSERT INTO users_profiles (full_name, email_address, security_level) VALUES ('Charlie Davis', 'charlie@company.com', 5);

INSERT INTO projects (company_id, project_name, start_date, project_status) VALUES (1, 'Cloud Migration Phase 1', '2023-01-01', 'in-progress');
INSERT INTO projects (company_id, project_name, start_date, project_status) VALUES (2, 'Data Warehouse Upgrade', '2023-02-15', 'planning');
INSERT INTO projects (company_id, project_name, start_date, project_status) VALUES (3, 'Solar Farm Initiative', '2023-03-10', 'active');

INSERT INTO company_departments (company_id, department_name, budget_allocation) VALUES (1, 'IT Infrastructure', 150000.00);
INSERT INTO company_departments (company_id, department_name, budget_allocation) VALUES (1, 'Software Development', 250000.00);
INSERT INTO company_departments (company_id, department_name, budget_allocation) VALUES (2, 'Data Analytics', 300000.00);

INSERT INTO project_members (project_id, user_id, role_description) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_members (project_id, user_id, role_description) VALUES (1, 2, 'Senior Developer');
INSERT INTO project_members (project_id, user_id, role_description) VALUES (2, 3, 'Data Engineer');

INSERT INTO project_tasks (project_id, assigned_to, task_title, effort_hours) VALUES (1, 1, 'Analyze Infrastructure Requirements', 20);
INSERT INTO project_tasks (project_id, assigned_to, task_title, effort_hours) VALUES (1, 2, 'Deploy Base Network Configuration', 40);
INSERT INTO project_tasks (project_id, assigned_to, task_title, effort_hours) VALUES (2, 3, 'Schema Design', 60);

ALTER TABLE companies ADD COLUMN last_audit_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE users_profiles ADD COLUMN internal_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN priority_level VARCHAR(20);

INSERT INTO companies (company_name, tax_identifier, hq_country, annual_revenue) VALUES ('Future Logistics', 'TAX-9999', 'Japan', 10000000.00);
INSERT INTO company_departments (company_id, department_name, budget_allocation) VALUES (4, 'Logistics Strategy', 500000.00);
INSERT INTO users_profiles (full_name, email_address, security_level) VALUES ('David Miller', 'david@company.com', 8);
INSERT INTO projects (company_id, project_name, start_date, project_status) VALUES (4, 'Autonomous Fleet Pilot', '2023-06-01', 'testing');
INSERT INTO project_members (project_id, user_id, role_description) VALUES (4, 4, 'Pilot Lead');
INSERT INTO project_tasks (project_id, assigned_to, task_title, effort_hours) VALUES (4, 4, 'Sensor Calibration', 120);

ALTER TABLE projects ADD COLUMN manager_id INTEGER REFERENCES users_profiles(user_id);
ALTER TABLE company_departments ADD COLUMN floor_number INTEGER;
ALTER TABLE users_profiles ADD COLUMN region_code VARCHAR(10);

INSERT INTO companies (company_name, tax_identifier, hq_country, annual_revenue) VALUES ('Modern Retail Inc', 'TAX-8888', 'Canada', 1500000.00);
INSERT INTO company_departments (company_id, department_name, budget_allocation) VALUES (5, 'E-commerce Operations', 80000.00);
INSERT INTO users_profiles (full_name, email_address, security_level) VALUES ('Eve Richardson', 'eve@company.com', 4);
INSERT INTO projects (company_id, project_name, start_date, project_status) VALUES (5, 'Website Redesign', '2023-07-01', 'pending');
INSERT INTO project_members (project_id, user_id, role_description) VALUES (5, 5, 'UX Designer');
INSERT INTO project_tasks (project_id, assigned_to, task_title, effort_hours) VALUES (5, 5, 'User Flow Mapping', 30);

ALTER TABLE company_departments ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE users_profiles ADD COLUMN preferred_language VARCHAR(5);

INSERT INTO companies (company_name, tax_identifier, hq_country, annual_revenue) VALUES ('Bio Health Lab', 'TAX-7777', 'Switzerland', 9000000.00);
INSERT INTO company_departments (company_id, department_name, budget_allocation) VALUES (6, 'Genomics Research', 1000000.00);
INSERT INTO users_profiles (full_name, email_address, security_level) VALUES ('Frank Thompson', 'frank@company.com', 9);
INSERT INTO projects (company_id, project_name, start_date, project_status) VALUES (6, 'Virus Analysis Study', '2023-08-01', 'active');
INSERT INTO project_members (project_id, user_id, role_description) VALUES (6, 6, 'Lead Scientist');
INSERT INTO project_tasks (project_id, assigned_to, task_title, effort_hours) VALUES (6, 6, 'Sequence Alignment', 200);

ALTER TABLE companies ADD COLUMN contact_number VARCHAR(30);
ALTER TABLE company_departments ADD COLUMN department_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;

INSERT INTO companies (company_name, tax_identifier, hq_country, annual_revenue) VALUES ('Smart Home Tech', 'TAX-6666', 'South Korea', 4500000.00);
INSERT INTO company_departments (company_id, department_name, budget_allocation) VALUES (7, 'IoT Hardware', 500000.00);
INSERT INTO users_profiles (full_name, email_address, security_level) VALUES ('Grace Lee', 'grace@company.com', 7);
INSERT INTO projects (company_id, project_name, start_date, project_status) VALUES (7, 'Smart Lock Integration', '2023-09-01', 'testing');
INSERT INTO project_members (project_id, user_id, role_description) VALUES (7, 7, 'Hardware Engineer');
INSERT INTO project_tasks (project_id, assigned_to, task_title, effort_hours) VALUES (7, 7, 'Firmware Testing', 85)