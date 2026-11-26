DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS company_details;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE company_details (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    registration_number VARCHAR(100) UNIQUE NOT NULL,
    founded_date DATE NOT NULL,
    tax_identifier VARCHAR(100),
    headquarters_address TEXT,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    cost_center_code VARCHAR(50) UNIQUE,
    manager_name VARCHAR(255),
    office_location VARCHAR(200),
    budget_allocation NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    phone_number VARCHAR(50),
    hire_date DATE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    salary_level INTEGER,
    job_title VARCHAR(100),
    is_manager BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    project_code VARCHAR(20) UNIQUE NOT NULL,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    budget NUMERIC(15, 2),
    priority_level INTEGER,
    department_id INTEGER REFERENCES departments(id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_milestones (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    name VARCHAR(255) NOT NULL,
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    completion_date DATE,
    comments TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES employees(id),
    task_name VARCHAR(255) NOT NULL,
    description TEXT,
    estimated_hours NUMERIC(10, 2),
    actual_hours NUMERIC(10, 2),
    deadline TIMESTAMP,
    task_status VARCHAR(50),
    is_billable BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO project_manager;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO data_analyst;

INSERT INTO company_details (name, registration_number, founded_date, tax_identifier, headquarters_address) 
VALUES ('Global Tech Solutions', 'REG-99887766', '2010-05-15', 'TAX-12345', '123 Innovation Drive, Tech City');

INSERT INTO departments (name, cost_center_code, manager_name, office_location, budget_allocation) 
VALUES ('Engineering', 'ENG-001', 'Alice Johnson', 'Building A, Floor 2', 5000000.00);

INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary_level, job_title) 
VALUES ('John', 'Doe', 'john.doe@example.com', '2020-01-10', 1, 5, 'Senior Software Engineer');

INSERT INTO projects (project_code, title, description, start_date, status, budget, priority_level, department_id) 
VALUES ('PROJ-2024-001', 'Cloud Migration', 'Migrating legacy systems to cloud architecture', '2024-01-01', 'IN_PROGRESS', 250000.00, 1, 1);

INSERT INTO project_tasks (project_id, assigned_to, task_name, description, estimated_hours, task_status) 
VALUES (1, 1, 'Analyze Infrastructure', 'Deep dive into current servers', 40.50, 'TODO');

INSERT INTO project_milestones (project_id, name, due_date, comments) 
VALUES (1, 'Phase 1 Completion', '2024-06-30', 'Critical path milestone');

ALTER TABLE company_details ADD COLUMN last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE departments ADD COLUMN internal_contact_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(100);
ALTER TABLE projects ADD COLUMN currency_code VARCHAR(3) DEFAULT 'USD';
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE project_milestones ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE project_members ADD COLUMN hours_allocated NUMERIC(10, 2);
ALTER TABLE company_details ADD COLUMN website_url VARCHAR(255);
ALTER TABLE departments ADD COLUMN primary_technology_stack VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN sponsor_name VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN is_critical BOOLEAN DEFAULT FALSE;
ALTER TABLE project_milestones ADD COLUMN resource_dependency TEXT;
ALTER TABLE project_members ADD COLUMN access_level VARCHAR(50);
ALTER TABLE company_details ADD COLUMN industry_sector VARCHAR(100);
ALTER TABLE departments ADD COLUMN quarterly_goal TEXT;
ALTER TABLE employees ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN last_status_update TIMESTAMP;
ALTER TABLE project_milestones ADD COLUMN approval_required BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN team_name VARCHAR(100);
ALTER TABLE company_details ADD COLUMN country_code VARCHAR(5);
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN skill_set TEXT;
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN external_reference_id VARCHAR(100);
ALTER TABLE project_milestones ADD COLUMN budget_impact NUMERIC(12, 2);
ALTER TABLE project_members ADD COLUMN is_primary_contact BOOLEAN DEFAULT FALSE;
ALTER TABLE company_details ADD COLUMN fiscal_year_end VARCHAR(5);
ALTER TABLE departments ADD COLUMN head_count_limit INTEGER;