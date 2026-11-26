DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS company_departments;
DROP TABLE IF EXISTS companies;
DROP USER IF EXISTS service_account_user;
CREATE USER service_account_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE companies (
    company_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    industry VARCHAR(100),
    established_date DATE,
    registration_number VARCHAR(50) UNIQUE,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    office_location VARCHAR(255),
    annual_revenue NUMERIC(15, 2)
);
CREATE TABLE company_departments (
    department_id SERIAL PRIMARY KEY,
    company_id INTEGER REFERENCES companies(company_id),
    department_name VARCHAR(150) NOT NULL,
    manager_name VARCHAR(150),
    budget_allocation NUMERIC(15, 2),
    floor_number INTEGER,
    has_remote_policy BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES company_departments(department_id),
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level VARCHAR(50),
    total_budget NUMERIC(15, 2),
    project_status VARCHAR(50),
    manager_email VARCHAR(255),
    client_name VARCHAR(255)
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    full_name VARCHAR(255) NOT NULL,
    role_title VARCHAR(100),
    join_date DATE,
    hourly_rate NUMERIC(10, 2),
    email_address VARCHAR(255),
    phone_number VARCHAR(50)
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to VARCHAR(255),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours NUMERIC(5, 1),
    actual_hours NUMERIC(5, 1),
    severity_rank INTEGER,
    notes TEXT
);
GRANT SELECT, INSERT, UPDATE, DELETE ON companies TO service_account_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON company_departments TO service_account_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO service_account_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO service_account_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO service_account_user;
INSERT INTO companies (name, industry, established_date, registration_number, office_location, annual_revenue) VALUES ('Tech Innovators', 'Software', '2010-05-15', 'REG-001', 'San Francisco', 5000000.00);
INSERT INTO company_departments (company_id, department_name, manager_name, budget_allocation, floor_number) VALUES (1, 'Engineering', 'Jane Doe', 1500000.00, 3);
INSERT INTO projects (department_id, project_name, start_date, end_date, priority_level, total_budget, project_status) VALUES (1, 'Cloud Migration', '2023-01-01', '2024-01-01', 'High', 500000.00, 'In Progress');
INSERT INTO project_members (project_id, full_name, role_title, join_date, hourly_rate) VALUES (1, 'Alice Smith', 'Senior Developer', '2023-01-05', 120.00);
INSERT INTO project_tasks (project_id, task_description, assigned_to, due_date, estimated_hours, actual_hours) VALUES (1, 'Setup CI/CD pipeline', 'Alice Smith', '2023-02-01', 40.0, 35.5);
INSERT INTO companies (name, industry, established_date, registration_number, office_location, annual_revenue) VALUES ('Green Energy Co', 'Renewables', '2015-11-20', 'REG-002', 'Berlin', 2500000.00);
INSERT INTO company_departments (company_id, department_name, manager_name, budget_allocation, floor_number) VALUES (2, 'Operations', 'Hans Müller', 800000.00, 1);
INSERT INTO projects (department_id, project_name, start_date, end_date, priority_level, total_budget, project_status) VALUES (2, 'Wind Farm Optimization', '2023-03-01', '2024-03-01', 'Critical', 1200000.00, 'Planning');
INSERT INTO project_members (project_id, full_name, role_title, join_date, hourly_rate) VALUES (2, 'Bob Fischer', 'Project Lead', '2023-03-10', 150.00);
INSERT INTO project_tasks (project_id, task_description, assigned_to, due_date, estimated_hours, actual_hours) VALUES (2, 'Site analysis', 'Bob Fischer', '2023-04-01', 80.0, 75.0);
ALTER TABLE companies ADD COLUMN region VARCHAR(100);
ALTER TABLE company_departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN client_contact_phone VARCHAR(50);
ALTER TABLE project_members ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);