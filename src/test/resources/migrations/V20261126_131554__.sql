DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS employee_assignments;
DROP TABLE IF EXISTS project_meta;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS application_user;
DROP USER IF EXISTS read_only_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE,
    salary INTEGER,
    hire_date DATE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(500) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50)
);

CREATE TABLE project_meta (
    project_id INTEGER PRIMARY KEY REFERENCES projects(id),
    priority_level INTEGER,
    internal_code VARCHAR(50),
    is_confidential BOOLEAN DEFAULT FALSE
);

CREATE TABLE employee_assignments (
    id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(id),
    project_id INTEGER REFERENCES projects(id),
    role_description VARCHAR(255),
    hours_allocated INTEGER
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name VARCHAR(255),
    is_completed BOOLEAN DEFAULT FALSE,
    due_date TIMESTAMP,
    assigned_to INTEGER REFERENCES employees(id)
);

CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER read_only_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO application_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO application_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO read_only_user;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN manager_id INTEGER;

INSERT INTO departments (name, office_location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, office_location, budget) VALUES ('Marketing', 'Building B', 250000.00);
INSERT INTO departments (name, office_location, budget) VALUES ('HR', 'Building C', 150000.00);
INSERT INTO departments (name, office_location, budget) VALUES ('Sales', 'Building D', 300000.00);
INSERT INTO departments (name, office_location, budget) VALUES ('IT', 'Building A', 400000.00);

INSERT INTO employees (department_id, first_name, last_name, email, salary, hire_date) VALUES (1, 'John', 'Doe', 'jdoe@corp.com', 85000, '2020-01-15');
INSERT INTO employees (department_id, first_name, last_name, email, salary, hire_date) VALUES (1, 'Jane', 'Smith', 'jsmith@corp.com', 92000, '2019-03-22');
INSERT INTO employees (department_id, first_name, last_name, email, salary, hire_date) VALUES (2, 'Alice', 'Brown', 'abrown@corp.com', 75000, '2021-06-01');
INSERT INTO employees (department_id, first_name, last_name, email, salary, hire_date) VALUES (3, 'Bob', 'White', 'bwhite@corp.com', 65000, '2022-02-10');
INSERT INTO employees (department_id, first_name, last_name, email, salary, hire_date) VALUES (4, 'Charlie', 'Green', 'cgreen@corp.com', 70000, '2020-11-05');

INSERT INTO projects (title, description, start_date, status) VALUES ('Database Migration', 'Migrate to PG 16', '2023-01-01', 'Active');
INSERT INTO projects (title, description, start_date, status) VALUES ('Cloud Transition', 'Move to AWS', '2023-05-20', 'Planning');
INSERT INTO projects (title, description, start_date, status) VALUES ('Marketing Overhaul', 'Rebrand site', '2023-08-15', 'Active');

INSERT INTO project_meta (project_id, priority_level, internal_code, is_confidential) VALUES (1, 1, 'DB-100', TRUE);
INSERT INTO project_meta (project_id, priority_level, internal_code, is_confidential) VALUES (2, 2, 'CL-200', TRUE);
INSERT INTO project_meta (project_id, priority_level, internal_code, is_confidential) VALUES (3, 3, 'MR-300', FALSE);

INSERT INTO employee_assignments (employee_id, project_id, role_description, hours_allocated) VALUES (1, 1, 'Lead Architect', 40);
INSERT INTO employee_assignments (employee_id, project_id, role_description, hours_allocated) VALUES (2, 1, 'Database Engineer', 40);
INSERT INTO employee_assignments (employee_id, project_id, role_description, hours_allocated) VALUES (3, 3, 'Campaign Manager', 20);

INSERT INTO project_tasks (project_id, task_name, is_completed, due_date, assigned_to) VALUES (1, 'Schema Design', TRUE, '2023-02-01', 1);
INSERT INTO project_tasks (project_id, task_name, is_completed, due_date, assigned_to) VALUES (1, 'Data Migration', FALSE, '2023-12-31', 2);
INSERT INTO project_tasks (project_id, task_name, is_completed, due_date, assigned_to) VALUES (3, 'Logo Redesign', TRUE, '2023-09-01', 3);
INSERT INTO project_tasks (project_id, task_name, is_completed, due_date, assigned_to) VALUES (3, 'Copywriting', FALSE, '2023-10-15', 3);
INSERT INTO project_tasks (project_id, task_name, is_completed, due_date, assigned_to) VALUES (2, 'AWS Setup', FALSE, '2024-01-20', 1);

ALTER TABLE project_tasks ALTER COLUMN task_name SET NOT NULL;
ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 50000;
ALTER TABLE projects ALTER COLUMN title SET NOT NULL;
ALTER TABLE departments ALTER COLUMN name SET NOT NULL;
ALTER TABLE employee_assignments ALTER COLUMN hours_allocated SET DEFAULT 0;
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE departments ADD COLUMN department_code CHAR(5);
ALTER TABLE project_meta ADD COLUMN last_audit_date TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN priority INTEGER;
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(12,2);
ALTER TABLE project_tasks ADD COLUMN created_by_user_id INTEGER;
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE departments DROP COLUMN IF EXISTS office_location;
ALTER TABLE projects ADD COLUMN deadline TIMESTAMP;
ALTER TABLE employees ADD COLUMN department_name_temp VARCHAR(100);
ALTER TABLE employees DROP COLUMN department_name_temp;
ALTER TABLE project_meta ADD COLUMN created_by_id INTEGER;
ALTER TABLE employees ADD COLUMN zip_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN description TEXT;
ALTER TABLE departments ADD COLUMN head_of_department VARCHAR(100);
ALTER TABLE projects ADD COLUMN priority_score INTEGER;
ALTER TABLE employee_assignments ADD COLUMN entry_date DATE DEFAULT CURRENT_DATE;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE departments ADD COLUMN creation_reason VARCHAR(255);
ALTER TABLE employees ADD COLUMN status VARCHAR(20);
ALTER TABLE projects ADD COLUMN owner_id INTEGER;
ALTER TABLE projects ADD COLUMN is_deleted BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN updated_at TIMESTAMP;
ALTER TABLE employees ADD COLUMN updated_at TIMESTAMP;
ALTER TABLE projects ADD COLUMN updated_at TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN updated_at TIMESTAMP;
ALTER TABLE project_meta ADD COLUMN updated_at TIMESTAMP;
ALTER TABLE employee_assignments ADD COLUMN updated_at TIMESTAMP;
ALTER TABLE projects RENAME COLUMN status TO project_status;
ALTER TABLE employees RENAME COLUMN first_name TO given_name;
ALTER TABLE employees RENAME COLUMN last_name TO family_name;
ALTER TABLE departments RENAME COLUMN name TO department_name;
ALTER TABLE project_tasks RENAME COLUMN task_name TO activity_name;
ALTER TABLE projects RENAME COLUMN deadline TO finish_by;
ALTER TABLE employees RENAME COLUMN email TO contact_email;
ALTER TABLE departments RENAME COLUMN department_code TO code;
ALTER TABLE employees RENAME COLUMN salary TO base_compensation;
ALTER TABLE projects RENAME COLUMN budget_estimate TO funding_amount;
ALTER TABLE departments ADD COLUMN tax_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN external_reference_id VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN dependency_id INTEGER;
ALTER TABLE project_meta ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE employee_assignments ADD COLUMN work_shift VARCHAR(20);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE projects ADD COLUMN primary_client VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN resolution_notes TEXT;
ALTER TABLE project_meta ADD COLUMN archive_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE employee_assignments ADD COLUMN task_load_percentage INTEGER;
ALTER TABLE departments ADD COLUMN building_id INTEGER;
ALTER TABLE employees ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN is_template BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN review_status VARCHAR(20);
ALTER TABLE departments ADD COLUMN capacity_limit INTEGER;
ALTER TABLE employees ADD COLUMN last_performance_rating INTEGER;
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN complexity_level INTEGER;
ALTER TABLE employee_assignments ADD COLUMN bonus_allocated NUMERIC(10,2);
ALTER TABLE departments ADD COLUMN sector_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN vacation_days_left INTEGER;
ALTER TABLE projects ADD COLUMN team_size_estimate INTEGER;
ALTER TABLE project_tasks ADD COLUMN milestone_marker BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN web_portal_link VARCHAR(255);
ALTER TABLE employees ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN sustainability_index INTEGER;
ALTER TABLE project_tasks ADD COLUMN time_spent_total INTEGER;
ALTER TABLE departments ADD COLUMN operating_hours_start TIME;
ALTER TABLE employees ADD COLUMN clearance_level INTEGER;
ALTER TABLE projects ADD COLUMN compliance_req_met BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN requires_manager_approval BOOLEAN DEFAULT FALSE;
ALTER TABLE employee_assignments ADD COLUMN mentor_id INTEGER;
ALTER TABLE departments ADD COLUMN contact_extension VARCHAR(10);
ALTER TABLE employees ADD COLUMN profile_summary TEXT;
ALTER TABLE projects ADD COLUMN public_display_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN issue_tracking_id VARCHAR(50);