DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS employee_projects;
DROP TABLE IF EXISTS employee_skills;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS skills;
DROP USER IF EXISTS dev_user;
DROP USER IF EXISTS analyst_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    department_id INTEGER,
    salary INTEGER,
    email VARCHAR(255) UNIQUE,
    is_active BOOLEAN DEFAULT TRUE,
    joined_date DATE
);

CREATE TABLE skills (
    id SERIAL PRIMARY KEY,
    skill_name VARCHAR(100) UNIQUE,
    category VARCHAR(50)
);

CREATE TABLE employee_skills (
    employee_id INTEGER,
    skill_id INTEGER,
    proficiency_level INTEGER,
    PRIMARY KEY (employee_id, skill_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    task_name VARCHAR(255),
    assigned_to INTEGER,
    due_date TIMESTAMP,
    priority INTEGER,
    status VARCHAR(50)
);

CREATE TABLE employee_projects (
    id SERIAL PRIMARY KEY,
    employee_id INTEGER,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE
);

CREATE USER dev_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO dev_user;
GRANT SELECT, INSERT, UPDATE ON employees TO dev_user;
GRANT SELECT, INSERT, UPDATE ON skills TO dev_user;
GRANT SELECT, INSERT, UPDATE ON employee_skills TO dev_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO dev_user;
GRANT SELECT, INSERT, UPDATE ON employee_projects TO dev_user;

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON skills TO analyst_user;
GRANT SELECT ON employee_skills TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;
GRANT SELECT ON employee_projects TO analyst_user;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_location VARCHAR(100);
ALTER TABLE employees ADD COLUMN performance_rating INTEGER;
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE employees ADD COLUMN job_title VARCHAR(100);
ALTER TABLE employees ADD COLUMN manager_id INTEGER;

ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE departments ADD COLUMN description TEXT;
ALTER TABLE departments ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE departments ADD COLUMN max_headcount INTEGER;

ALTER TABLE skills ADD COLUMN description TEXT;
ALTER TABLE skills ADD COLUMN version VARCHAR(20);
ALTER TABLE skills ADD COLUMN is_deprecated BOOLEAN DEFAULT FALSE;

ALTER TABLE project_tasks ADD COLUMN estimated_hours NUMERIC(10, 2);
ALTER TABLE project_tasks ADD COLUMN actual_hours NUMERIC(10, 2);
ALTER TABLE project_tasks ADD COLUMN description TEXT;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_blocked BOOLEAN DEFAULT FALSE;

ALTER TABLE employee_projects ADD COLUMN project_lead_id INTEGER;
ALTER TABLE employee_projects ADD COLUMN budget_allocated NUMERIC(15, 2);
ALTER TABLE employee_projects ADD COLUMN project_status VARCHAR(50);
ALTER TABLE employee_projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE employee_projects ADD COLUMN priority_level INTEGER;

ALTER TABLE employee_skills ADD COLUMN certification_date DATE;
ALTER TABLE employee_skills ADD COLUMN issued_by VARCHAR(255);
ALTER TABLE employee_skills ADD COLUMN renewal_required BOOLEAN DEFAULT TRUE;

INSERT INTO departments (name, budget, description) VALUES ('Engineering', 500000.00, 'Software and Infrastructure');
INSERT INTO departments (name, budget, description) VALUES ('Human Resources', 100000.00, 'Staff and Recruitment');
INSERT INTO departments (name, budget, description) VALUES ('Marketing', 250000.00, 'Branding and Outreach');

INSERT INTO skills (skill_name, category, description) VALUES ('PostgreSQL', 'Database', 'Advanced relational database management');
INSERT INTO skills (skill_name, category, description) VALUES ('Python', 'Programming', 'Backend script development');
INSERT INTO skills (skill_name, category, description) VALUES ('Project Management', 'Soft Skills', 'Methodology and planning');

INSERT INTO employees (first_name, last_name, email, job_title) VALUES ('Alice', 'Smith', 'alice@company.com', 'Senior Developer');
INSERT INTO employees (first_name, last_name, email, job_title) VALUES ('Bob', 'Jones', 'bob@company.com', 'HR Specialist');

INSERT INTO project_tasks (task_name, priority, status) VALUES ('Database Migration', 1, 'In Progress');
INSERT INTO project_tasks (task_name, priority, status) VALUES ('User Onboarding', 2, 'Pending');

INSERT INTO employee_projects (employee_id, project_name, project_status) VALUES (1, 'Cloud Migration', 'Active');
INSERT INTO employee_projects (employee_id, project_name, project_status) VALUES (2, 'Policy Update', 'Planned');

INSERT INTO employee_skills (employee_id, skill_id, proficiency_level) VALUES (1, 1, 5);
INSERT INTO employee_skills (employee_id, skill_id, proficiency_level) VALUES (1, 2, 4);

ALTER TABLE employees ALTER COLUMN first_name SET NOT NULL;
ALTER TABLE employees ALTER COLUMN last_name SET NOT NULL;
ALTER TABLE employees ALTER COLUMN email SET NOT NULL;
ALTER TABLE departments ALTER COLUMN name SET NOT NULL;
ALTER TABLE skills ALTER COLUMN skill_name SET NOT NULL;
ALTER TABLE project_tasks ALTER COLUMN task_name SET NOT NULL;
ALTER TABLE employee_projects ALTER COLUMN project_name SET NOT NULL;

UPDATE employees SET is_active = TRUE WHERE is_active IS NULL;
UPDATE departments SET is_remote = FALSE WHERE is_remote IS NULL;
UPDATE skills SET is_deprecated = FALSE WHERE is_deprecated IS NULL;
UPDATE project_tasks SET is_blocked = FALSE WHERE is_blocked IS NULL;
UPDATE employee_skills SET renewal_required = TRUE WHERE renewal_required IS NULL;