DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS junior_developer;
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER junior_developer WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    description TEXT,
    location_city VARCHAR(100),
    office_floor INTEGER
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE,
    salary INTEGER,
    job_title VARCHAR(100),
    is_manager BOOLEAN DEFAULT FALSE,
    years_of_experience INTEGER
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER,
    status VARCHAR(50),
    budget_allocated INTEGER,
    internal_ref_code VARCHAR(50)
);
CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES employees(id),
    due_date TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    difficulty_score INTEGER
);
CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(id),
    author_id INTEGER REFERENCES employees(id),
    content TEXT,
    posted_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_internal BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_description VARCHAR(255),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;
GRANT SELECT ON departments TO junior_developer;
GRANT SELECT ON employees TO junior_developer;
GRANT SELECT ON projects TO junior_developer;
GRANT SELECT, INSERT ON project_tasks TO junior_developer;
GRANT SELECT, INSERT ON task_comments TO junior_developer;
INSERT INTO departments (name, code, budget, location_city, office_floor) VALUES ('Engineering', 'ENG', 500000.00, 'Berlin', 1);
INSERT INTO departments (name, code, budget, location_city, office_floor) VALUES ('Sales', 'SLS', 200000.00, 'Munich', 2);
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, job_title, is_manager) VALUES (1, 'John', 'Doe', 'john.doe@corp.com', '2020-01-01', 75000, 'Senior Dev', TRUE);
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, job_title, is_manager) VALUES (1, 'Jane', 'Smith', 'jane.smith@corp.com', '2021-06-15', 65000, 'Junior Dev', FALSE);
INSERT INTO projects (name, start_date, end_date, priority_level, status, budget_allocated, internal_ref_code) VALUES ('Alpha', '2023-01-01', '2023-12-31', 1, 'Active', 100000, 'PRJ-001');
INSERT INTO project_tasks (project_id, title, assigned_to, due_date, is_completed, estimated_hours, difficulty_score) VALUES (1, 'Database Design', 1, '2023-05-01 12:00:00+00', FALSE, 40, 8);
INSERT INTO project_tasks (project_id, title, assigned_to, due_date, is_completed, estimated_hours, difficulty_score) VALUES (1, 'API Implementation', 2, '2023-06-01 12:00:00+00', FALSE, 80, 7);
INSERT INTO task_comments (task_id, author_id, content, is_internal) VALUES (1, 1, 'Initial design looks good.', TRUE);
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 1, 'Tech Lead');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 2, 'Backend Developer');
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(50);
ALTER TABLE employees ADD COLUMN remote_work_eligibility BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN contract_id VARCHAR(100);
ALTER TABLE departments ADD COLUMN regional_manager_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN edited_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_assignments ADD COLUMN hours_allocated INTEGER DEFAULT 0;
ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 0;
ALTER TABLE projects ALTER COLUMN priority_level SET DEFAULT 3;
ALTER TABLE project_tasks ALTER COLUMN difficulty_score SET DEFAULT 1;
ALTER TABLE departments ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE task_comments ALTER COLUMN is_internal SET DEFAULT FALSE;
ALTER TABLE project_assignments ALTER COLUMN hours_allocated SET DEFAULT 0;
ALTER TABLE employees RENAME COLUMN middle_name TO second_name;
ALTER TABLE projects RENAME COLUMN internal_ref_code TO project_code;
ALTER TABLE departments RENAME COLUMN location_city TO city;
ALTER TABLE task_comments RENAME COLUMN author_id TO creator_id;
ALTER TABLE project_tasks RENAME COLUMN title TO task_name;
ALTER TABLE employees ADD COLUMN status_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN archived_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE departments ADD COLUMN last_audit_date DATE;
ALTER TABLE project_assignments ADD COLUMN assigned_by_manager_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN last_status_update TIMESTAMP WITH TIME ZONE;
ALTER TABLE task_comments ADD COLUMN visibility_level VARCHAR(50);
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(5);
ALTER TABLE departments ADD COLUMN head_count_limit INTEGER;
ALTER TABLE projects ADD COLUMN department_owner_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN status VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN review_required BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN attachment_path VARCHAR(500);
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP WITH TIME ZONE;
ALTER TABLE departments ADD COLUMN revenue_center_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN compliance_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN access_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE task_comments ADD COLUMN thread_id INTEGER;
ALTER TABLE employees ADD COLUMN work_email_alias VARCHAR(255);
ALTER TABLE departments ADD COLUMN is_taxable BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN project_manager_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN is_primary_assignment BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN is_blocked BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN sentiment_score NUMERIC(5,2);
ALTER TABLE employees ADD COLUMN office_seat_number VARCHAR(10);
ALTER TABLE departments ADD COLUMN site_manager_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN delivery_phase VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE project_tasks ADD COLUMN qa_owner_id INTEGER;
ALTER TABLE task_comments ADD COLUMN edit_count INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN vacation_days_accrued NUMERIC(5,1);
ALTER TABLE departments ADD COLUMN accounting_gl_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN estimated_roi NUMERIC(10,2);
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE project_tasks ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE task_comments ADD COLUMN is_pinned BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN skill_set_tag VARCHAR(100);
ALTER TABLE departments ADD COLUMN operational_cost_center VARCHAR(20);
ALTER TABLE projects ADD COLUMN documentation_url VARCHAR(500);
ALTER TABLE project_assignments ADD COLUMN billing_rate_hourly NUMERIC(10,2);
ALTER TABLE project_tasks ADD COLUMN deployment_env VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN is_urgent BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN current_project_id INTEGER;
ALTER TABLE departments ADD COLUMN maintenance_schedule VARCHAR(50);
ALTER TABLE projects ADD COLUMN launch_date DATE;
ALTER TABLE project_assignments ADD COLUMN is_contractor BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN arch_decision_record_id INTEGER;
ALTER TABLE task_comments ADD COLUMN mention_list TEXT;