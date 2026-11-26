DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_performance;
DROP TABLE IF EXISTS company_projects;
DROP TABLE IF EXISTS company_departments;
DROP TABLE IF EXISTS company_employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS junior_analyst;

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER junior_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE company_departments (
    department_id SERIAL PRIMARY KEY,
    department_name TEXT NOT NULL,
    office_location TEXT,
    budget_allocation NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE company_employees (
    employee_id SERIAL PRIMARY KEY,
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL,
    department_id INTEGER REFERENCES company_departments(department_id),
    hire_date DATE NOT NULL,
    salary_grade INTEGER,
    status TEXT DEFAULT 'full-time'
);

CREATE TABLE company_projects (
    project_id SERIAL PRIMARY KEY,
    project_name TEXT NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    department_id INTEGER REFERENCES company_departments(department_id),
    priority_level INTEGER,
    project_code CHAR(10)
);

CREATE TABLE employee_performance (
    performance_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES company_employees(employee_id),
    evaluation_date DATE NOT NULL,
    score_numerical INTEGER,
    reviewer_name TEXT,
    comments TEXT
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES company_employees(employee_id),
    project_id INTEGER REFERENCES company_projects(project_id),
    assigned_role TEXT,
    hours_allocated INTEGER,
    start_date DATE
);

INSERT INTO company_departments (department_name, office_location, budget_allocation) VALUES ('Engineering', 'New York', 500000.00);
INSERT INTO company_departments (department_name, office_location, budget_allocation) VALUES ('HR', 'Chicago', 200000.00);
INSERT INTO company_employees (first_name, last_name, email, department_id, hire_date) VALUES ('Alice', 'Smith', 'alice@example.com', 1, '2020-01-15');
INSERT INTO company_employees (first_name, last_name, email, department_id, hire_date) VALUES ('Bob', 'Jones', 'bob@example.com', 2, '2021-03-22');
INSERT INTO company_projects (project_name, start_date, department_id, priority_level) VALUES ('Cloud Migration', '2023-05-01', 1, 1);

GRANT SELECT, INSERT, UPDATE ON company_departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON company_employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON company_projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employee_performance TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;
GRANT SELECT ON company_departments TO junior_analyst;
GRANT SELECT ON company_employees TO junior_analyst;
GRANT SELECT ON company_projects TO junior_analyst;

ALTER TABLE company_employees ADD COLUMN middle_name TEXT;
ALTER TABLE company_employees ADD COLUMN emergency_contact_phone TEXT;
ALTER TABLE company_employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE company_employees ADD COLUMN internal_rank INTEGER;
ALTER TABLE company_employees ADD COLUMN remote_worker BOOLEAN;
ALTER TABLE company_projects ADD COLUMN project_manager_id INTEGER;
ALTER TABLE company_projects ADD COLUMN external_client_name TEXT;
ALTER TABLE company_projects ADD COLUMN documentation_link TEXT;
ALTER TABLE company_projects ADD COLUMN compliance_flag BOOLEAN;
ALTER TABLE company_projects ADD COLUMN project_phase TEXT;
ALTER TABLE employee_performance ADD COLUMN peer_review_score INTEGER;
ALTER TABLE employee_performance ADD COLUMN self_assessment_score INTEGER;
ALTER TABLE employee_performance ADD COLUMN training_hours_completed INTEGER;
ALTER TABLE employee_performance ADD COLUMN career_path_notes TEXT;
ALTER TABLE employee_performance ADD COLUMN kpi_alignment_rating INTEGER;
ALTER TABLE project_assignments ADD COLUMN billable_hours INTEGER;
ALTER TABLE project_assignments ADD COLUMN client_approval_status BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN task_complexity_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN resource_type TEXT;
ALTER TABLE project_assignments ADD COLUMN sprint_id INTEGER;
ALTER TABLE company_departments ADD COLUMN region_code TEXT;
ALTER TABLE company_departments ADD COLUMN primary_contact_email TEXT;
ALTER TABLE company_departments ADD COLUMN reporting_line_manager TEXT;
ALTER TABLE company_departments ADD COLUMN fiscal_year_start_month INTEGER;
ALTER TABLE company_departments ADD COLUMN is_remote_capable BOOLEAN;

INSERT INTO employee_performance (employee_id, evaluation_date, score_numerical) VALUES (1, '2023-12-01', 95);
INSERT INTO employee_performance (employee_id, evaluation_date, score_numerical) VALUES (2, '2023-12-01', 88);
INSERT INTO project_assignments (employee_id, project_id, assigned_role) VALUES (1, 1, 'Lead Developer');
INSERT INTO project_assignments (employee_id, project_id, assigned_role) VALUES (2, 1, 'Project Coordinator');

ALTER TABLE company_employees ALTER COLUMN status SET DEFAULT 'contractor';
ALTER TABLE company_projects ALTER COLUMN priority_level SET DEFAULT 3;
ALTER TABLE employee_performance ALTER COLUMN reviewer_name SET DEFAULT 'System Admin';
ALTER TABLE project_assignments ALTER COLUMN hours_allocated SET DEFAULT 40;
ALTER TABLE company_departments ALTER COLUMN is_active SET DEFAULT FALSE;

ALTER TABLE company_employees RENAME COLUMN middle_name TO legal_middle_name;
ALTER TABLE company_projects RENAME COLUMN project_code TO internal_id_code;
ALTER TABLE employee_performance RENAME COLUMN peer_review_score TO formal_review_score;
ALTER TABLE project_assignments RENAME COLUMN billable_hours TO total_billable_time;
ALTER TABLE company_departments RENAME COLUMN office_location TO primary_site_location;

ANALYZE company_departments;
ANALYZE company_employees;
ANALYZE company_projects;
ANALYZE employee_performance;
ANALYZE project_assignments;