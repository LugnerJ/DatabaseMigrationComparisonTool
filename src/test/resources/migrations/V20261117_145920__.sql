DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS junior_dev;
CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    dept_code VARCHAR(10) UNIQUE,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary INTEGER,
    dept_id INTEGER REFERENCES departments(dept_id),
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    manager_id INTEGER REFERENCES employees(emp_id),
    priority INTEGER DEFAULT 1
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_description TEXT,
    assignment_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255),
    description TEXT,
    due_date DATE,
    completed BOOLEAN DEFAULT FALSE,
    assigned_to INTEGER REFERENCES employees(emp_id)
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES employees(emp_id),
    comment_text TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    dept_id INTEGER REFERENCES departments(dept_id),
    allocation_percentage INTEGER,
    start_date DATE,
    end_date DATE
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER junior_dev WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT, INSERT ON task_comments TO project_manager;
GRANT SELECT ON departments TO junior_dev;
GRANT SELECT ON employees TO junior_dev;
GRANT SELECT ON projects TO junior_dev;
GRANT SELECT ON tasks TO junior_dev;
GRANT SELECT, INSERT ON task_comments TO junior_dev;
INSERT INTO departments (dept_name, dept_code, budget) VALUES ('Engineering', 'ENG', 500000);
INSERT INTO departments (dept_name, dept_code, budget) VALUES ('HR', 'HRM', 100000);
INSERT INTO employees (first_name, last_name, email, salary, dept_id) VALUES ('Alice', 'Smith', 'alice@company.com', 95000, 1);
INSERT INTO employees (first_name, last_name, email, salary, dept_id) VALUES ('Bob', 'Jones', 'bob@company.com', 60000, 1);
INSERT INTO projects (project_name, status, manager_id) VALUES ('Migration Alpha', 'Active', 1);
INSERT INTO tasks (project_id, title, assigned_to) VALUES (1, 'Setup DB', 2);
INSERT INTO tasks (project_id, title, assigned_to) VALUES (1, 'Schema Creation', 2);
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'Ensure indices are optimized');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (2, 2, 'Working on the table definitions now');
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_location VARCHAR(100);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE projects ADD COLUMN project_description TEXT;
ALTER TABLE project_members ADD COLUMN hours_per_week INTEGER;
ALTER TABLE task_comments ADD COLUMN importance_level INTEGER;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE departments ADD COLUMN head_of_dept INTEGER;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15,2);
ALTER TABLE tasks ADD COLUMN status_label VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN project_lead_notes TEXT;
ALTER TABLE employees ADD COLUMN profile_summary TEXT;
ALTER TABLE departments ADD COLUMN secondary_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN archive_status BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_members ADD COLUMN clearance_level INTEGER;
ALTER TABLE task_comments ADD COLUMN visibility_flag BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN remote_work_eligibility BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN parent_project_id INTEGER;
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN review_date DATE;
ALTER TABLE employees ADD COLUMN last_review_date DATE;
ALTER TABLE departments ADD COLUMN audit_trail_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN owner_group_id INTEGER;
ALTER TABLE tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE project_members ADD COLUMN vacation_start_date DATE;
ALTER TABLE task_comments ADD COLUMN attachment_ref VARCHAR(255);
ALTER TABLE employees ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN server_cluster_id INTEGER;
ALTER TABLE projects ADD COLUMN classification_level VARCHAR(20);
ALTER TABLE tasks ADD COLUMN effort_estimate_days INTEGER;
ALTER TABLE project_assignments ADD COLUMN contract_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN performance_rating INTEGER;
ALTER TABLE departments ADD COLUMN regional_office_id INTEGER;
ALTER TABLE projects ADD COLUMN project_group_id INTEGER;
ALTER TABLE tasks ADD COLUMN milestone_marker BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN end_of_contract_date DATE;
ALTER TABLE task_comments ADD COLUMN flag_for_review BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN skill_set TEXT;
ALTER TABLE departments ADD COLUMN cost_center_id VARCHAR(20);
ALTER TABLE projects ADD COLUMN risk_rating VARCHAR(10);
ALTER TABLE tasks ADD COLUMN validation_required BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN sub_project_id INTEGER;
ALTER TABLE employees ADD COLUMN seniority_level VARCHAR(50);
ALTER TABLE departments ADD COLUMN reporting_line_id INTEGER;
ALTER TABLE projects ADD COLUMN access_scope VARCHAR(50)