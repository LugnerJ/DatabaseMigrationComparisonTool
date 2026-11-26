DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS department_employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS company_profiles;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE company_profiles (
    profile_id SERIAL PRIMARY KEY,
    company_name TEXT NOT NULL,
    founded_year INTEGER,
    tax_id TEXT UNIQUE,
    registration_date DATE DEFAULT CURRENT_DATE,
    description TEXT,
    headquarters_address TEXT,
    is_active BOOLEAN DEFAULT TRUE,
    website_url TEXT,
    contact_email TEXT
);

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    company_id INTEGER REFERENCES company_profiles(profile_id),
    dept_name TEXT NOT NULL,
    budget NUMERIC(15, 2),
    floor_number INTEGER,
    dept_code TEXT UNIQUE,
    manager_name TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP
);

CREATE TABLE department_employees (
    emp_id SERIAL PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    email TEXT UNIQUE,
    hire_date DATE,
    salary INTEGER,
    job_title TEXT,
    is_full_time BOOLEAN DEFAULT TRUE,
    remote_access BOOLEAN DEFAULT FALSE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    project_name TEXT NOT NULL,
    start_date DATE,
    end_date DATE,
    status TEXT DEFAULT 'pending',
    priority_level INTEGER,
    allocated_hours INTEGER,
    estimated_cost INTEGER,
    project_code TEXT UNIQUE
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES department_employees(emp_id),
    role_description TEXT,
    added_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_lead BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name TEXT NOT NULL,
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    complexity_score INTEGER,
    assigned_to TEXT,
    description TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP
);

CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON company_profiles TO manager_user;
GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON department_employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_user;

GRANT SELECT ON company_profiles TO analyst_user;
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON department_employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_members TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;

INSERT INTO company_profiles (company_name, founded_year, tax_id, description) VALUES ('Global Tech Solutions', 2010, 'TX-998877', 'Enterprise software provider');
INSERT INTO departments (company_id, dept_name, budget, dept_code) VALUES (1, 'Engineering', 500000.00, 'ENG-001');
INSERT INTO departments (company_id, dept_name, budget, dept_code) VALUES (1, 'Human Resources', 200000.00, 'HR-002');
INSERT INTO department_employees (dept_id, first_name, last_name, email, job_title) VALUES (1, 'John', 'Doe', 'j.doe@example.com', 'Senior Developer');
INSERT INTO department_employees (dept_id, first_name, last_name, email, job_title) VALUES (1, 'Jane', 'Smith', 'jane.s@example.com', 'DevOps Engineer');
INSERT INTO projects (dept_id, project_name, status, project_code) VALUES (1, 'Cloud Migration', 'in-progress', 'PRJ-2024-001');
INSERT INTO project_members (project_id, emp_id, role_description, is_lead) VALUES (1, 1, 'Technical Lead', TRUE);
INSERT INTO project_tasks (project_id, task_name, complexity_score, description) VALUES (1, 'Infrastructure audit', 5, 'Review existing servers');
INSERT INTO project_tasks (project_id, task_name, complexity_score, description) VALUES (1, 'Docker containerization', 8, 'Containerize legacy apps');

ALTER TABLE company_profiles ADD COLUMN internal_rating INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN building_code TEXT DEFAULT 'Main';
ALTER TABLE department_employees ADD COLUMN office_extension INTEGER;
ALTER TABLE projects ADD COLUMN version_tag TEXT DEFAULT '1.0.0';
ALTER TABLE project_tasks ADD COLUMN priority_label TEXT DEFAULT 'Medium';

INSERT INTO company_profiles (company_name, founded_year, tax_id) VALUES ('Secondary Logistics', 2015, 'TX-112233');
INSERT INTO departments (company_id, dept_name, budget, dept_code) VALUES (2, 'Logistics', 150000.00, 'LOG-001');
INSERT INTO department_employees (dept_id, first_name, last_name, email) VALUES (3, 'Alice', 'Wonder', 'alice@logistics.com');
INSERT INTO projects (dept_id, project_name, status, project_code) VALUES (3, 'Supply Chain UI', 'planning', 'SCM-2024-001');
INSERT INTO project_tasks (project_id, task_name, complexity_score) VALUES (2, 'Wireframe design', 3);

INSERT INTO project_tasks (project_id, task_name, complexity_score) VALUES (1, 'Kubernetes cluster setup', 9);
INSERT INTO project_tasks (project_id, task_name, complexity_score) VALUES (1, 'CI/CD pipeline integration', 7);
INSERT INTO project_tasks (project_id, task_name, complexity_score) VALUES (1, 'Load balancer testing', 6);
INSERT INTO project_tasks (project_id, task_name, complexity_score) VALUES (1, 'Database migration testing', 8);

INSERT INTO project_members (project_id, emp_id, role_description) VALUES (1, 2, 'Developer');
INSERT INTO department_employees (dept_id, first_name, last_name, email, salary) VALUES (2, 'Bob', 'Builder', 'bob@hr.com', 60000);
INSERT INTO department_employees (dept_id, first_name, last_name, email, salary) VALUES (2, 'Charlie', 'Brown', 'charlie@hr.com', 55000);

UPDATE department_employees SET office_extension = 101 WHERE first_name = 'John';
UPDATE department_employees SET office_extension = 102 WHERE first_name = 'Jane';
UPDATE projects SET priority_level = 1 WHERE status = 'in-progress';
UPDATE project_tasks SET priority_label = 'High' WHERE complexity_score > 7;