DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS company_meta;
DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS app_user;

CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE company_meta (
    meta_id SERIAL PRIMARY KEY,
    key_name TEXT NOT NULL,
    key_value TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE,
    role_title TEXT
);

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name TEXT NOT NULL,
    location TEXT,
    budget INTEGER
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name TEXT NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    start_date DATE,
    end_date DATE,
    priority_level INTEGER
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    assigned_role TEXT
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name TEXT NOT NULL,
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER
);

INSERT INTO departments (dept_name, location, budget) VALUES ('Engineering', 'New York', 5000000);
INSERT INTO departments (dept_name, location, budget) VALUES ('Marketing', 'San Francisco', 2000000);

INSERT INTO employees (first_name, last_name, email, hire_date, salary, role_title) VALUES ('Alice', 'Smith', 'alice@company.com', '2020-01-15', 95000, 'Lead Dev');
INSERT INTO employees (first_name, last_name, email, hire_date, salary, role_title) VALUES ('Bob', 'Jones', 'bob@company.com', '2021-03-22', 85000, 'Designer');
INSERT INTO employees (first_name, last_name, email, hire_date, salary, role_title) VALUES ('Charlie', 'Brown', 'charlie@company.com', '2022-07-10', 75000, 'Junior Dev');

INSERT INTO projects (project_name, dept_id, start_date, priority_level) VALUES ('Cloud Migration', 1, '2023-01-01', 1);
INSERT INTO projects (project_name, dept_id, start_date, priority_level) VALUES ('Website Redesign', 2, '2023-02-01', 2);

INSERT INTO project_tasks (project_id, task_name, due_date, estimated_hours) VALUES (1, 'Database Setup', '2023-02-15', 40);
INSERT INTO project_tasks (project_id, task_name, due_date, estimated_hours) VALUES (1, 'API Endpoints', '2023-03-01', 80);
INSERT INTO project_tasks (project_id, task_name, due_date, estimated_hours) VALUES (2, 'Design Mockups', '2023-02-20', 20);

GRANT SELECT, INSERT, UPDATE ON employees TO app_user;
GRANT SELECT, INSERT, UPDATE ON departments TO app_user;
GRANT SELECT, INSERT, UPDATE ON projects TO app_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO app_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO app_user;
GRANT SELECT ON company_meta TO app_user;

ALTER TABLE employees ADD COLUMN middle_name TEXT;
ALTER TABLE employees ADD COLUMN phone_number TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact TEXT;
ALTER TABLE employees ADD COLUMN department_id INTEGER;
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE projects ADD COLUMN project_manager_id INTEGER;
ALTER TABLE projects ADD COLUMN status TEXT;
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE project_tasks ADD COLUMN priority TEXT;
ALTER TABLE project_tasks ADD COLUMN assigned_to INTEGER;
ALTER TABLE company_meta ADD COLUMN environment TEXT;
ALTER TABLE company_meta ADD COLUMN version TEXT;
ALTER TABLE employees ADD COLUMN nationality TEXT;
ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE employees ADD COLUMN address_line_1 TEXT;
ALTER TABLE employees ADD COLUMN address_line_2 TEXT;
ALTER TABLE employees ADD COLUMN city TEXT;
ALTER TABLE employees ADD COLUMN postal_code TEXT;
ALTER TABLE departments ADD COLUMN office_hours TEXT;
ALTER TABLE departments ADD COLUMN internal_code TEXT;
ALTER TABLE projects ADD COLUMN budget_estimate INTEGER;
ALTER TABLE projects ADD COLUMN client_name TEXT;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN tags TEXT;
ALTER TABLE employees ADD COLUMN bank_account_number TEXT;
ALTER TABLE employees ADD COLUMN social_security_number TEXT;
ALTER TABLE employees ADD COLUMN emergency_phone TEXT;
ALTER TABLE employees ADD COLUMN blood_type TEXT;
ALTER TABLE employees ADD COLUMN allergies TEXT;
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE projects ADD COLUMN contract_id TEXT;
ALTER TABLE projects ADD COLUMN objective TEXT;
ALTER TABLE project_tasks ADD COLUMN resolution_notes TEXT;
ALTER TABLE project_tasks ADD COLUMN verification_status TEXT;
ALTER TABLE employees ADD COLUMN marital_status TEXT;
ALTER TABLE employees ADD COLUMN spouse_name TEXT;
ALTER TABLE employees ADD COLUMN children_count INTEGER;
ALTER TABLE employees ADD COLUMN preferred_language TEXT;
ALTER TABLE employees ADD COLUMN time_zone TEXT;
ALTER TABLE departments ADD COLUMN division TEXT;
ALTER TABLE departments ADD COLUMN cost_center TEXT;
ALTER TABLE projects ADD COLUMN risk_level TEXT;
ALTER TABLE projects ADD COLUMN approval_date DATE;
ALTER TABLE project_tasks ADD COLUMN review_needed BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN archiver_id INTEGER;
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE employees ADD COLUMN rehire_eligibility BOOLEAN;
ALTER TABLE employees ADD COLUMN performance_rating INTEGER;
ALTER TABLE employees ADD COLUMN bonus_percentage INTEGER;
ALTER TABLE departments ADD COLUMN contact_email TEXT;
ALTER TABLE departments ADD COLUMN contact_phone TEXT;
ALTER TABLE projects ADD COLUMN primary_technology TEXT;
ALTER TABLE projects ADD COLUMN secondary_technology TEXT;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN effort_actual INTEGER;
ALTER TABLE employees ADD COLUMN linkedin_profile TEXT;
ALTER TABLE employees ADD COLUMN github_username TEXT;
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE employees ADD COLUMN education_level TEXT;
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN;
ALTER TABLE departments ADD COLUMN max_headcount INTEGER;
ALTER TABLE projects ADD COLUMN audit_trail_id TEXT;
ALTER TABLE projects ADD COLUMN compliance_standard TEXT;
ALTER TABLE project_tasks ADD COLUMN created_by_user_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN updated_by_user_id INTEGER;