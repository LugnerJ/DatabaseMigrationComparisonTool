DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS project_viewer;

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name TEXT NOT NULL,
    dept_code TEXT UNIQUE NOT NULL,
    location_city TEXT,
    budget_limit NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name TEXT NOT NULL,
    project_description TEXT,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER,
    dept_id INTEGER REFERENCES departments(dept_id)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_name TEXT,
    assignment_date TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(emp_id),
    task_title TEXT NOT NULL,
    estimated_hours INTEGER,
    status TEXT DEFAULT 'pending',
    deadline TIMESTAMP
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER project_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT ON departments TO project_viewer;
GRANT SELECT ON employees TO project_viewer;
GRANT SELECT ON projects TO project_viewer;
GRANT SELECT ON project_tasks TO project_viewer;

INSERT INTO departments (dept_name, dept_code, location_city, budget_limit) VALUES ('Engineering', 'ENG', 'Berlin', 500000.00);
INSERT INTO departments (dept_name, dept_code, location_city, budget_limit) VALUES ('Marketing', 'MKT', 'London', 250000.00);
INSERT INTO employees (first_name, last_name, email, dept_id, salary) VALUES ('Alice', 'Smith', 'alice@company.com', 1, 85000);
INSERT INTO employees (first_name, last_name, email, dept_id, salary) VALUES ('Bob', 'Jones', 'bob@company.com', 1, 75000);
INSERT INTO projects (project_name, project_description, priority_level, dept_id) VALUES ('Database Migration', 'Cloud transition', 1, 1);
INSERT INTO project_tasks (project_id, assigned_to, task_title, estimated_hours) VALUES (1, 1, 'Schema Design', 20);
INSERT INTO project_tasks (project_id, assigned_to, task_title, estimated_hours) VALUES (1, 2, 'Data Extraction', 40);

ALTER TABLE employees ADD COLUMN middle_name TEXT;
ALTER TABLE employees ADD COLUMN phone_number TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact_name TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact_phone TEXT;
ALTER TABLE employees ADD COLUMN office_building_number INTEGER;
ALTER TABLE employees ADD COLUMN floor_level INTEGER;
ALTER TABLE employees ADD COLUMN job_title TEXT;
ALTER TABLE employees ADD COLUMN certification_level TEXT;
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER;
ALTER TABLE projects ADD COLUMN documentation_url TEXT;
ALTER TABLE projects ADD COLUMN stakeholder_email TEXT;
ALTER TABLE projects ADD COLUMN audit_required BOOLEAN;
ALTER TABLE projects ADD COLUMN compliance_standard TEXT;
ALTER TABLE projects ADD COLUMN infrastructure_vendor TEXT;
ALTER TABLE projects ADD COLUMN cloud_region TEXT;
ALTER TABLE projects ADD COLUMN project_lead_id INTEGER;
ALTER TABLE projects ADD COLUMN budget_currency TEXT;
ALTER TABLE project_tasks ADD COLUMN priority_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN review_required BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN acceptance_criteria TEXT;
ALTER TABLE project_tasks ADD COLUMN blocker_notes TEXT;
ALTER TABLE project_tasks ADD COLUMN resolution_notes TEXT;
ALTER TABLE project_tasks ADD COLUMN complexity_rating INTEGER;
ALTER TABLE project_tasks ADD COLUMN effort_actual INTEGER;
ALTER TABLE project_tasks ADD COLUMN re_evaluation_date TIMESTAMP;
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE departments ADD COLUMN internal_mail_stop TEXT;
ALTER TABLE departments ADD COLUMN floor_map_reference TEXT;
ALTER TABLE departments ADD COLUMN building_access_code TEXT;
ALTER TABLE departments ADD COLUMN printer_ip_address TEXT;
ALTER TABLE departments ADD COLUMN main_contact_number TEXT;
ALTER TABLE departments ADD COLUMN alternative_contact_number TEXT;
ALTER TABLE departments ADD COLUMN conference_room_id TEXT;
ALTER TABLE departments ADD COLUMN department_website_url TEXT;
ALTER TABLE departments ADD COLUMN archive_location TEXT;
ALTER TABLE departments ADD COLUMN retention_policy_id INTEGER;
ALTER TABLE project_members ADD COLUMN hours_allocated_weekly INTEGER;
ALTER TABLE project_members ADD COLUMN remote_access_granted BOOLEAN;
ALTER TABLE project_members ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE project_members ADD COLUMN training_completion_date DATE;
ALTER TABLE project_members ADD COLUMN equipment_issued_ids TEXT;
ALTER TABLE project_members ADD COLUMN performance_rating INTEGER;
ALTER TABLE project_members ADD COLUMN promotion_eligibility BOOLEAN;
ALTER TABLE project_members ADD COLUMN last_review_date DATE;
ALTER TABLE project_members ADD COLUMN mentor_assigned_id INTEGER;
ALTER TABLE project_members ADD COLUMN feedback_notes TEXT