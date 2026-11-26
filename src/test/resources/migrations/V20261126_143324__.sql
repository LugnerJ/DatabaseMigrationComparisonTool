DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS project_details;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;
CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    budget NUMERIC(15, 2),
    headcount INTEGER,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employee_profiles (
    employee_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL,
    hire_date DATE,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE,
    notes TEXT
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title TEXT NOT NULL,
    start_date DATE,
    end_date DATE,
    status TEXT,
    priority INTEGER
);
CREATE TABLE project_details (
    detail_id SERIAL PRIMARY KEY,
    project_id INTEGER UNIQUE REFERENCES projects(project_id),
    description TEXT,
    technical_stack TEXT,
    documentation_url TEXT,
    compliance_level INTEGER
);
CREATE TABLE project_milestones (
    milestone_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    milestone_name TEXT NOT NULL,
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    completion_notes TEXT
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employee_profiles(employee_id),
    role_title TEXT,
    hours_allocated INTEGER,
    assigned_at DATE
);
CREATE ROLE manager_role;
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employee_profiles TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_details TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_milestones TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_details TO analyst_user;
GRANT SELECT ON project_milestones TO analyst_user;
INSERT INTO departments (name, budget, headcount) VALUES ('Engineering', 500000.00, 20);
INSERT INTO departments (name, budget, headcount) VALUES ('Data Science', 300000.00, 10);
INSERT INTO employee_profiles (department_id, first_name, last_name, email, hire_date, salary) VALUES (1, 'Alice', 'Smith', 'alice@example.com', '2022-01-10', 95000.00);
INSERT INTO employee_profiles (department_id, first_name, last_name, email, hire_date, salary) VALUES (1, 'Bob', 'Jones', 'bob@example.com', '2023-05-15', 88000.00);
INSERT INTO projects (title, start_date, end_date, status, priority) VALUES ('Cloud Migration', '2024-01-01', '2024-12-31', 'In Progress', 1);
INSERT INTO project_details (project_id, description, technical_stack, compliance_level) VALUES (1, 'Migrate on-prem servers to cloud', 'AWS, Terraform, PostgreSQL', 5);
INSERT INTO project_milestones (project_id, milestone_name, due_date) VALUES (1, 'Infrastructure Setup', '2024-03-31');
INSERT INTO project_milestones (project_id, milestone_name, due_date) VALUES (1, 'Data Migration', '2024-09-30');
INSERT INTO project_assignments (project_id, employee_id, role_title, hours_allocated, assigned_at) VALUES (1, 1, 'Lead Architect', 40, '2024-01-01');
INSERT INTO project_assignments (project_id, employee_id, role_title, hours_allocated, assigned_at) VALUES (1, 2, 'DevOps Engineer', 40, '2024-01-01');
ALTER TABLE employee_profiles ADD COLUMN internal_rank INTEGER;
ALTER TABLE projects ADD COLUMN client_name TEXT;
ALTER TABLE departments ADD COLUMN office_location TEXT;
ALTER TABLE project_milestones ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE employee_profiles ALTER COLUMN salary SET DEFAULT 0.00;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'Planning';
ALTER TABLE departments ALTER COLUMN name SET NOT NULL;
ALTER TABLE project_milestones ALTER COLUMN due_date SET NOT NULL;
ALTER TABLE project_assignments ALTER COLUMN assigned_at SET DEFAULT CURRENT_DATE;
ALTER TABLE employee_profiles ADD COLUMN phone_number TEXT;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE project_details ADD COLUMN security_classification TEXT;
ALTER TABLE project_assignments ADD COLUMN project_phase TEXT;
ALTER TABLE employee_profiles RENAME COLUMN notes TO remarks;
ALTER TABLE projects RENAME COLUMN title TO project_name;
ALTER TABLE departments RENAME COLUMN name TO dept_name;
ALTER TABLE project_milestones RENAME COLUMN milestone_name TO stage_name;
ALTER TABLE project_assignments RENAME COLUMN role_title TO designation;
ALTER TABLE employee_profiles ALTER COLUMN remarks TYPE VARCHAR(500);
ALTER TABLE projects ALTER COLUMN project_name TYPE VARCHAR(255);
ALTER TABLE departments ALTER COLUMN dept_name TYPE VARCHAR(100);
ALTER TABLE project_milestones ALTER COLUMN stage_name TYPE VARCHAR(150);
ALTER TABLE project_assignments ALTER COLUMN designation TYPE VARCHAR(100);