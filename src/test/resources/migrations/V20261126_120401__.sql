DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS application_user;
CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    budget_code VARCHAR(50),
    location_zone VARCHAR(50),
    active_status BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    salary_grade INTEGER,
    hire_date DATE,
    termination_date DATE,
    job_title VARCHAR(100)
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(emp_id),
    priority_level INTEGER,
    phase_status VARCHAR(20)
);
CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255),
    description TEXT,
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date DATE,
    estimated_hours NUMERIC(10, 2)
);
CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    author_id INTEGER REFERENCES employees(emp_id),
    comment_text TEXT,
    timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(emp_id),
    role_description VARCHAR(100),
    is_lead BOOLEAN DEFAULT FALSE
);
INSERT INTO departments VALUES (1, 'Engineering', 'ENG-001', 'North', TRUE, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (2, 'Marketing', 'MKT-001', 'East', TRUE, CURRENT_TIMESTAMP);
INSERT INTO employees VALUES (101, 'John', 'Doe', 'john.doe@example.com', 1, 5, '2020-01-01', NULL, 'Senior Dev');
INSERT INTO employees VALUES (102, 'Jane', 'Smith', 'jane.smith@example.com', 1, 4, '2021-02-15', NULL, 'Junior Dev');
INSERT INTO projects VALUES (5001, 'Database Migration', '2023-01-01', '2023-12-31', 101, 1, 'Active');
INSERT INTO project_tasks VALUES (9001, 5001, 'Cleanup', 'Remove legacy schemas', 101, '2023-05-01', 40.5);
INSERT INTO project_tasks VALUES (9002, 5001, 'Refactor', 'Update indices', 102, '2023-06-01', 25.0);
INSERT INTO task_comments VALUES (10001, 9001, 101, 'Started cleanup process', CURRENT_TIMESTAMP);
INSERT INTO task_comments VALUES (10002, 9002, 102, 'Refactoring core modules', CURRENT_TIMESTAMP);
INSERT INTO project_assignments VALUES (1, 5001, 101, 'Project Manager', TRUE);
INSERT INTO project_assignments VALUES (2, 5001, 102, 'Contributor', FALSE);
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO application_user;
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN address_line_1 VARCHAR(255);
ALTER TABLE employees ADD COLUMN city VARCHAR(100);
ALTER TABLE employees ADD COLUMN postal_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN budget_total NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER;
ALTER TABLE projects ADD COLUMN internal_notes TEXT;
ALTER TABLE project_tasks ADD COLUMN difficulty_rating INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_flagged BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE departments ADD COLUMN cost_center_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN audit_trail_code VARCHAR(100);
ALTER TABLE task_comments ADD COLUMN visibility_level VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN edited_at TIMESTAMP;
ALTER TABLE task_comments ADD COLUMN sentiment_score NUMERIC(3, 2);
ALTER TABLE project_assignments ADD COLUMN allocation_percentage NUMERIC(5, 2);
ALTER TABLE project_assignments ADD COLUMN billable_hours_limit NUMERIC(10, 2);
ALTER TABLE project_assignments ADD COLUMN resource_level INTEGER;
ALTER TABLE employees ALTER COLUMN first_name SET NOT NULL;
ALTER TABLE employees ALTER COLUMN last_name SET NOT NULL;
ALTER TABLE projects ALTER COLUMN project_name SET NOT NULL;
ALTER TABLE projects ALTER COLUMN start_date SET NOT NULL;
ALTER TABLE project_tasks ALTER COLUMN title SET NOT NULL;
ALTER TABLE task_comments ALTER COLUMN comment_text SET NOT NULL;
ALTER TABLE departments ALTER COLUMN dept_name SET NOT NULL;
ALTER TABLE project_assignments ALTER COLUMN role_description SET NOT NULL;
ALTER TABLE employees RENAME TO staff_directory;
ALTER TABLE staff_directory RENAME COLUMN emp_id TO id;
ALTER TABLE projects RENAME COLUMN project_id TO id;
ALTER TABLE project_tasks RENAME COLUMN task_id TO id;
ALTER TABLE task_comments RENAME COLUMN comment_id TO id;
ALTER TABLE project_assignments RENAME COLUMN assignment_id TO id;
ALTER TABLE departments RENAME COLUMN dept_id TO id;
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(200);
ALTER TABLE staff_directory ADD COLUMN secondary_email VARCHAR(100);
ALTER TABLE projects ADD COLUMN region_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN category_id INTEGER;
ALTER TABLE task_comments ADD COLUMN author_ip_address VARCHAR(45);
ALTER TABLE project_assignments ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE departments ADD COLUMN description TEXT;
ALTER TABLE staff_directory ADD COLUMN clearance_level INTEGER;
ALTER TABLE projects ADD COLUMN version_number VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN sprint_number INTEGER;
ALTER TABLE task_comments ADD COLUMN file_attachment_path VARCHAR(500);
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE departments ADD COLUMN office_building VARCHAR(100);
ALTER TABLE staff_directory ADD COLUMN office_floor INTEGER;
ALTER TABLE projects ADD COLUMN objective_statement TEXT;
ALTER TABLE project_tasks ADD COLUMN status_code VARCHAR(10);
ALTER TABLE task_comments ADD COLUMN reaction_code VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE staff_directory ADD COLUMN desk_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN sponsor_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE task_comments ADD COLUMN is_private BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN override_rate NUMERIC(10, 2);
ALTER TABLE departments ADD COLUMN is_operational BOOLEAN;
ALTER TABLE staff_directory ADD COLUMN skill_set TEXT;
ALTER TABLE projects ADD COLUMN risk_rating VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN verification_code VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN reply_to_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN status VARCHAR(20)