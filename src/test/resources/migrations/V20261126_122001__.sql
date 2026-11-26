DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS company_departments;
DROP TABLE IF EXISTS company_profiles;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE company_profiles (
    id INT PRIMARY KEY,
    name TEXT NOT NULL,
    founded_date DATE,
    industry_sector TEXT,
    tax_id TEXT,
    employee_count INT,
    hq_address TEXT,
    is_public BOOLEAN DEFAULT FALSE,
    fiscal_year_end DATE,
    registration_number TEXT,
    contact_email TEXT,
    website_url TEXT,
    notes TEXT
);

CREATE TABLE company_departments (
    dept_id INT PRIMARY KEY,
    company_id INT REFERENCES company_profiles(id),
    dept_name TEXT NOT NULL,
    head_of_department TEXT,
    budget_allocation NUMERIC,
    floor_number INT,
    extension_number INT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    office_location TEXT,
    security_clearance_level INT,
    internal_code TEXT
);

CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    dept_id INT REFERENCES company_departments(dept_id),
    project_name TEXT NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level INT,
    project_status TEXT,
    manager_name TEXT,
    total_budget NUMERIC,
    allocated_funds NUMERIC,
    progress_percentage FLOAT,
    is_confidential BOOLEAN DEFAULT FALSE,
    project_category TEXT
);

CREATE TABLE project_members (
    member_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    full_name TEXT NOT NULL,
    role_title TEXT,
    hire_date DATE,
    base_salary NUMERIC,
    bonus_potential NUMERIC,
    is_remote BOOLEAN DEFAULT FALSE,
    skill_set TEXT,
    years_of_experience INT,
    performance_score FLOAT,
    emergency_contact TEXT
);

CREATE TABLE project_tasks (
    task_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to TEXT,
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    difficulty_rating INT,
    estimated_hours FLOAT,
    actual_hours_spent FLOAT,
    feedback_notes TEXT,
    last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    dependency_id INT
);

CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON company_profiles TO manager_user;
GRANT SELECT, INSERT, UPDATE ON company_departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_user;

GRANT SELECT ON company_profiles TO analyst_user;
GRANT SELECT ON company_departments TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_members TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;

INSERT INTO company_profiles (id, name, founded_date, industry_sector, employee_count) VALUES (1, 'Global Tech Solutions', '2000-01-01', 'Software', 500);
INSERT INTO company_departments (dept_id, company_id, dept_name, budget_allocation) VALUES (10, 1, 'Engineering', 1000000.00);
INSERT INTO projects (project_id, dept_id, project_name, total_budget) VALUES (100, 10, 'Cloud Migration', 50000.00);
INSERT INTO project_members (member_id, project_id, full_name) VALUES (501, 100, 'John Doe');
INSERT INTO project_tasks (task_id, project_id, task_description) VALUES (1001, 100, 'Database setup');

INSERT INTO company_profiles (id, name, founded_date, industry_sector, employee_count) VALUES (2, 'Data Analytics Inc', '2010-05-15', 'Analytics', 150);
INSERT INTO company_departments (dept_id, company_id, dept_name, budget_allocation) VALUES (20, 2, 'Research', 250000.00);
INSERT INTO projects (project_id, dept_id, project_name, total_budget) VALUES (200, 20, 'Algorithm Optimization', 75000.00);
INSERT INTO project_members (member_id, project_id, full_name) VALUES (601, 200, 'Jane Smith');
INSERT INTO project_tasks (task_id, project_id, task_description) VALUES (2001, 200, 'Model Training');

INSERT INTO company_profiles (id, name, founded_date, industry_sector, employee_count) VALUES (3, 'Logistics Corp', '1995-10-20', 'Shipping', 1200);
INSERT INTO company_departments (dept_id, company_id, dept_name, budget_allocation) VALUES (30, 3, 'Distribution', 800000.00);
INSERT INTO projects (project_id, dept_id, project_name, total_budget) VALUES (300, 30, 'Route Optimization', 120000.00);
INSERT INTO project_members (member_id, project_id, full_name) VALUES (701, 300, 'Bob Brown');
INSERT INTO project_tasks (task_id, project_id, task_description) VALUES (3001, 300, 'Mapping API');

INSERT INTO company_profiles (id, name, founded_date, industry_sector, employee_count) VALUES (4, 'Retail Solutions', '2005-02-10', 'Retail', 300);
INSERT INTO company_departments (dept_id, company_id, dept_name, budget_allocation) VALUES (40, 4, 'Sales', 400000.00);
INSERT INTO projects (project_id, dept_id, project_name, total_budget) VALUES (400, 40, 'E-Commerce Expansion', 90000.00);
INSERT INTO project_members (member_id, project_id, full_name) VALUES (801, 400, 'Alice White');
INSERT INTO project_tasks (task_id, project_id, task_description) VALUES (4001, 400, 'Website Update');

INSERT INTO company_profiles (id, name, founded_date, industry_sector, employee_count) VALUES (5, 'BioResearch Labs', '2015-08-30', 'Biotech', 80);
INSERT INTO company_departments (dept_id, company_id, dept_name, budget_allocation) VALUES (50, 5, 'Laboratory', 600000.00);
INSERT INTO projects (project_id, dept_id, project_name, total_budget) VALUES (500, 50, 'Genomic Analysis', 200000.00);
INSERT INTO project_members (member_id, project_id, full_name) VALUES (901, 500, 'Charlie Black');
INSERT INTO project_tasks (task_id, project_id, task_description) VALUES (5001, 500, 'Lab Equipment Test');

ALTER TABLE company_profiles ADD COLUMN internal_rating INT DEFAULT 0;
ALTER TABLE company_departments ADD COLUMN supervisor_email TEXT;
ALTER TABLE projects ADD COLUMN completion_date DATE;
ALTER TABLE project_members ADD COLUMN security_code TEXT;
ALTER TABLE project_tasks ADD COLUMN is_urgent BOOLEAN DEFAULT FALSE;

UPDATE company_profiles SET internal_rating = 5 WHERE id = 1;
UPDATE company_profiles SET internal_rating = 4 WHERE id = 2;
UPDATE company_profiles SET internal_rating = 3 WHERE id = 3;
UPDATE company_profiles SET internal_rating = 5 WHERE id = 4;
UPDATE company_profiles SET internal_rating = 4 WHERE id = 5;

UPDATE company_departments SET supervisor_email = 'mgr1@company.com' WHERE dept_id = 10;
UPDATE company_departments SET supervisor_email = 'mgr2@company.com' WHERE dept_id = 20;
UPDATE company_departments SET supervisor_email = 'mgr3@company.com' WHERE dept_id = 30;
UPDATE company_departments SET supervisor_email = 'mgr4@company.com' WHERE dept_id = 40;
UPDATE company_departments SET supervisor_email = 'mgr5@company.com' WHERE dept_id = 50;

UPDATE projects SET completion_date = '2025-12-31' WHERE project_id = 100;
UPDATE projects SET completion_date = '2026-01-15' WHERE project_id = 200;
UPDATE projects SET completion_date = '2026-02-20' WHERE project_id = 300;
UPDATE projects SET completion_date = '2026-03-10' WHERE project_id = 400;
UPDATE projects SET completion_date = '2026-04-05' WHERE project_id = 500;

UPDATE project_tasks SET is_urgent = TRUE WHERE task_id = 1001;
UPDATE project_tasks SET is_urgent = FALSE WHERE task_id = 2001;
UPDATE project_tasks SET is_urgent = TRUE WHERE task_id = 3001;
UPDATE project_tasks SET is_urgent = FALSE WHERE task_id = 4001;
UPDATE project_tasks SET is_urgent = TRUE WHERE task_id = 5001;