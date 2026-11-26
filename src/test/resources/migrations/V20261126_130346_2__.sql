DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS report_viewer;
DROP ROLE IF EXISTS data_editor;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    dept_id INTEGER REFERENCES departments(id),
    status VARCHAR(50),
    salary INTEGER,
    job_title VARCHAR(100)
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(id),
    priority INTEGER,
    description TEXT
);
CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    due_date DATE,
    assigned_to INTEGER REFERENCES employees(id),
    status VARCHAR(50)
);
CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    author_id INTEGER REFERENCES employees(id),
    content TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE ROLE report_viewer WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE data_editor WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT ON departments TO report_viewer;
GRANT SELECT ON employees TO report_viewer;
GRANT SELECT ON projects TO report_viewer;
GRANT SELECT ON tasks TO report_viewer;
GRANT SELECT, INSERT, UPDATE ON projects TO data_editor;
GRANT SELECT, INSERT, UPDATE ON tasks TO data_editor;
GRANT SELECT, INSERT, UPDATE ON task_comments TO data_editor;
INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000, 'Building A');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 250000, 'Building B');
INSERT INTO employees (first_name, last_name, email, hire_date, dept_id, salary, job_title) VALUES ('John', 'Doe', 'john.doe@example.com', '2020-01-15', 1, 80000, 'Software Engineer');
INSERT INTO employees (first_name, last_name, email, hire_date, dept_id, salary, job_title) VALUES ('Jane', 'Smith', 'jane.smith@example.com', '2019-05-20', 2, 75000, 'Marketing Specialist');
INSERT INTO projects (name, start_date, end_date, manager_id, priority, description) VALUES ('Database Migration', '2023-10-01', '2024-03-31', 1, 1, 'Upgrading the core database infrastructure');
INSERT INTO tasks (project_id, title, description, due_date, assigned_to, status) VALUES (1, 'Schema Design', 'Define new tables for project', '2023-11-15', 1, 'In Progress');
INSERT INTO tasks (project_id, title, description, due_date, assigned_to, status) VALUES (1, 'Data Import', 'Transfer data from old system', '2023-12-01', 2, 'Pending');
INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 1, 'Initial schema design finalized.');
INSERT INTO task_comments (task_id, author_id, content) VALUES (2, 2, 'Starting the migration script.');
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_room VARCHAR(10);
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN budget_estimate INTEGER;
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN notes TEXT;
INSERT INTO departments (name, budget, location, contact_email, manager_name) VALUES ('HR', 100000, 'Building C', 'hr@example.com', 'Alice Brown');
INSERT INTO employees (first_name, last_name, email, hire_date, dept_id, salary, job_title, phone_number, office_room) VALUES ('Bob', 'Johnson', 'bob.j@example.com', '2021-08-10', 3, 60000, 'HR Assistant', '555-0101', '101');
INSERT INTO projects (name, start_date, end_date, manager_id, priority, description, progress_percentage, budget_estimate) VALUES ('Employee Portal', '2024-01-01', '2024-06-01', 1, 2, 'Build a new employee portal', 10, 50000);
INSERT INTO tasks (project_id, title, description, due_date, assigned_to, status, estimated_hours, actual_hours) VALUES (2, 'Frontend Layout', 'Design the user interface', '2024-02-01', 1, 'Pending', 40, 0);
INSERT INTO task_comments (task_id, author_id, content) VALUES (3, 1, 'UI mockups ready.');
ALTER TABLE employees ALTER COLUMN salary TYPE INTEGER;
ALTER TABLE departments ALTER COLUMN name SET NOT NULL;
ALTER TABLE tasks ALTER COLUMN status SET DEFAULT 'Pending';
ALTER TABLE projects ALTER COLUMN priority SET DEFAULT 3;
ALTER TABLE projects ADD COLUMN department_id INTEGER;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN urgency_level VARCHAR(20);
ALTER TABLE tasks ADD COLUMN created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE employees ADD COLUMN skills TEXT;
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE task_comments ADD COLUMN updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN project_code VARCHAR(50);
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE employees ADD COLUMN internal_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN security_clearance INTEGER;
ALTER TABLE tasks ADD COLUMN tags TEXT;
ALTER TABLE task_comments ADD COLUMN is_edited BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN vendor_name VARCHAR(255);
ALTER TABLE tasks ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN dietary_restrictions VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN weekly_hours INTEGER;
ALTER TABLE task_comments ADD COLUMN visibility_level VARCHAR(50);
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE projects ADD COLUMN funding_source VARCHAR(255);
ALTER TABLE tasks ADD COLUMN blocking_task_id INTEGER;
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(50);
ALTER TABLE employees ADD COLUMN shirt_size VARCHAR(5);
ALTER TABLE project_assignments ADD COLUMN reporting_manager_id INTEGER;
ALTER TABLE task_comments ADD COLUMN attachment_path VARCHAR(500);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(100);
ALTER TABLE tasks ADD COLUMN task_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN gender VARCHAR(20);
ALTER TABLE employees ADD COLUMN anniversary_date DATE;
ALTER TABLE project_assignments ADD COLUMN time_zone VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN response_to_comment_id INTEGER;
ALTER TABLE departments ADD COLUMN room_count INTEGER;
ALTER TABLE projects ADD COLUMN project_phase VARCHAR(50);
ALTER TABLE tasks ADD COLUMN resolution_notes TEXT;
ALTER TABLE employees ADD COLUMN remote_work_eligible BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN laptop_asset_id VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN resource_allocation_percentage INTEGER;
ALTER TABLE task_comments ADD COLUMN sentiment_score NUMERIC(3, 2);
ALTER TABLE departments ADD COLUMN building_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN primary_technology VARCHAR(100);
ALTER TABLE tasks ADD COLUMN verification_required BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN performance_rating INTEGER;
ALTER TABLE employees ADD COLUMN bonus_percentage NUMERIC(5, 2);
ALTER TABLE project_assignments ADD COLUMN internal_notes TEXT;
ALTER TABLE task_comments ADD COLUMN is_pinned BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN division_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN project_group VARCHAR(100);
ALTER TABLE tasks ADD COLUMN quality_assurance_passed BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN last_login_date TIMESTAMP;
ALTER TABLE employees ADD COLUMN password_reset_required BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN contract_id VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN edit_history TEXT;
ALTER TABLE departments ADD COLUMN business_unit VARCHAR(100);
ALTER TABLE projects ADD COLUMN public_facing BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE employees ADD COLUMN personal_email VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN project_site_id INTEGER;
ALTER TABLE task_comments ADD COLUMN character_count INTEGER;
ALTER TABLE departments ADD COLUMN cost_center_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN milestone_count INTEGER;
ALTER TABLE tasks ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN driving_license_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN skill_level_in_project VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN likes_count INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN security_level INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE tasks ADD COLUMN sprint_points INTEGER;
ALTER TABLE employees ADD COLUMN visa_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN tax_residency VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN assigned_by_user_id INTEGER;
ALTER TABLE task_comments ADD COLUMN mentioned_users_list TEXT;