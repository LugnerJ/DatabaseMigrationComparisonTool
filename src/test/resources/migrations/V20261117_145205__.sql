DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget_code INTEGER,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    full_name VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary_tier INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    manager_id INTEGER REFERENCES employees(emp_id),
    start_date DATE,
    end_date DATE,
    priority_level INTEGER,
    status_code VARCHAR(50)
);
CREATE TABLE project_milestones (
    milestone_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    milestone_name VARCHAR(255),
    due_date DATE,
    completed_flag BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employees(emp_id),
    estimated_hours INTEGER,
    actual_hours INTEGER
);
CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    comment_text TEXT,
    user_id INTEGER REFERENCES employees(emp_id),
    timestamp_created TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_description VARCHAR(255),
    allocation_percentage INTEGER
);
GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;
GRANT SELECT, INSERT ON task_comments TO project_manager;
INSERT INTO departments (dept_id, dept_name, location, budget_code) VALUES (1, 'Engineering', 'Building A', 1001);
INSERT INTO departments (dept_id, dept_name, location, budget_code) VALUES (2, 'Operations', 'Building B', 1002);
INSERT INTO employees (emp_id, full_name, email, dept_id, hire_date, salary_tier) VALUES (101, 'Alice Smith', 'alice@company.com', 1, '2020-01-15', 5);
INSERT INTO employees (emp_id, full_name, email, dept_id, hire_date, salary_tier) VALUES (102, 'Bob Jones', 'bob@company.com', 2, '2021-03-22', 4);
INSERT INTO projects (project_id, project_name, manager_id, start_date, end_date, priority_level, status_code) VALUES (501, 'Cloud Migration', 101, '2023-01-01', '2023-12-31', 1, 'IN_PROGRESS');
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, estimated_hours, actual_hours) VALUES (1001, 501, 'Setup Database Cluster', 102, 40, 35);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN internal_notes TEXT;
ALTER TABLE departments ADD COLUMN department_head VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN priority_weight INTEGER;
ALTER TABLE task_comments ADD COLUMN visibility_level INTEGER;
ALTER TABLE project_assignments ADD COLUMN is_primary BOOLEAN;
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE projects ADD COLUMN budget_limit DECIMAL(15,2);
ALTER TABLE project_milestones ADD COLUMN sequence_order INTEGER;
ALTER TABLE departments ADD COLUMN active_flag BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN dependency_id INTEGER;
ALTER TABLE task_comments ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE project_assignments ADD COLUMN assignment_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN risk_score INTEGER;
ALTER TABLE project_milestones ADD COLUMN achievement_percent INTEGER;
ALTER TABLE departments ADD COLUMN cost_center_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN validation_status VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN edit_count INTEGER;
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE employees ADD COLUMN certification_level INTEGER;
ALTER TABLE projects ADD COLUMN owner_group VARCHAR(100);
ALTER TABLE project_milestones ADD COLUMN phase_id INTEGER;
ALTER TABLE departments ADD COLUMN region_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN reviewer_id INTEGER;
ALTER TABLE task_comments ADD COLUMN reaction_code VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE employees ADD COLUMN security_clearance VARCHAR(50);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN;
ALTER TABLE project_milestones ADD COLUMN dependencies TEXT;
ALTER TABLE departments ADD COLUMN division_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN created_at TIMESTAMP;
ALTER TABLE task_comments ADD COLUMN attachment_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN hours_allocated INTEGER;
ALTER TABLE employees ADD COLUMN office_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN category_tag VARCHAR(50);
ALTER TABLE project_milestones ADD COLUMN target_date DATE;
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN block_reason TEXT;
ALTER TABLE task_comments ADD COLUMN thread_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN performance_score INTEGER;
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE projects ADD COLUMN lifecycle_phase VARCHAR(50);
ALTER TABLE project_milestones ADD COLUMN effort_units VARCHAR(20);
ALTER TABLE departments ADD COLUMN is_virtual BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN is_billable BOOLEAN;
ALTER TABLE task_comments ADD COLUMN sentiment_score FLOAT;
ALTER TABLE project_assignments ADD COLUMN cost_rate DECIMAL(10,2);
ALTER TABLE employees ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN archive_flag BOOLEAN;
ALTER TABLE project_milestones ADD COLUMN owner_id INTEGER;
ALTER TABLE departments ADD COLUMN facility_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN target_environment VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN flag_status BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN contract_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN job_title VARCHAR(100);
ALTER TABLE projects ADD COLUMN template_id INTEGER;
ALTER TABLE project_milestones ADD COLUMN delivery_format VARCHAR(50);
ALTER TABLE departments ADD COLUMN management_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN task_type VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN system_origin VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN access_rights VARCHAR(20);
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE projects ADD COLUMN version_number VARCHAR(10);
ALTER TABLE project_milestones ADD COLUMN validation_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN fiscal_year INTEGER;
ALTER TABLE project_tasks ADD COLUMN completion_percentage INTEGER;
ALTER TABLE task_comments ADD COLUMN user_role VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN bonus_tier INTEGER;