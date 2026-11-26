DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS roles;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS team_member;

CREATE TABLE roles (
    role_id INTEGER PRIMARY KEY,
    role_name VARCHAR(50) NOT NULL,
    access_level INTEGER
);

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100)
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    dept_id INTEGER REFERENCES departments(dept_id),
    email VARCHAR(100) UNIQUE,
    hire_date DATE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(20)
);

CREATE TABLE project_milestones (
    milestone_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(150),
    deadline DATE,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(emp_id),
    task_description TEXT,
    priority INTEGER,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    author_id INTEGER REFERENCES employees(emp_id),
    comment_text TEXT,
    comment_date TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_id INTEGER REFERENCES roles(role_id)
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER team_member WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT ON employees TO project_manager;
GRANT SELECT ON departments TO project_manager;

GRANT SELECT ON projects TO team_member;
GRANT SELECT, INSERT ON task_comments TO team_member;
GRANT SELECT, UPDATE ON project_tasks TO team_member;

INSERT INTO roles (role_id, role_name, access_level) VALUES (1, 'Lead', 10);
INSERT INTO roles (role_id, role_name, access_level) VALUES (2, 'Developer', 5);
INSERT INTO roles (role_id, role_name, access_level) VALUES (3, 'QA', 3);

INSERT INTO departments (dept_id, dept_name, location) VALUES (10, 'Engineering', 'New York');
INSERT INTO departments (dept_id, dept_name, location) VALUES (20, 'Research', 'San Francisco');
INSERT INTO departments (dept_id, dept_name, location) VALUES (30, 'Design', 'London');

INSERT INTO employees (emp_id, first_name, last_name, dept_id, email, hire_date) VALUES (1, 'Alice', 'Smith', 10, 'alice@company.com', '2020-01-15');
INSERT INTO employees (emp_id, first_name, last_name, dept_id, email, hire_date) VALUES (2, 'Bob', 'Jones', 10, 'bob@company.com', '2021-03-22');
INSERT INTO employees (emp_id, first_name, last_name, dept_id, email, hire_date) VALUES (3, 'Charlie', 'Brown', 30, 'charlie@company.com', '2019-11-05');

INSERT INTO projects (project_id, project_name, budget, start_date, end_date, status) VALUES (100, 'Cloud Migration', 50000.00, '2023-01-01', '2023-12-31', 'Active');
INSERT INTO projects (project_id, project_name, budget, start_date, end_date, status) VALUES (101, 'Mobile App', 75000.00, '2023-06-01', '2024-06-01', 'Planning');

INSERT INTO project_milestones (milestone_id, project_id, title, deadline, is_completed) VALUES (1, 100, 'Architecture Design', '2023-03-01', TRUE);
INSERT INTO project_milestones (milestone_id, project_id, title, deadline, is_completed) VALUES (2, 100, 'Data Migration', '2023-09-01', FALSE);

INSERT INTO project_tasks (task_id, project_id, assigned_to, task_description, priority) VALUES (500, 100, 1, 'Setup Kubernetes Cluster', 1);
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_description, priority) VALUES (501, 100, 2, 'Optimize Database Queries', 2);
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_description, priority) VALUES (502, 101, 3, 'Create Mockups', 1);

INSERT INTO task_comments (comment_id, task_id, author_id, comment_text, comment_date) VALUES (1, 500, 1, 'Waiting for infra credentials', '2023-02-10 10:00:00');
INSERT INTO task_comments (comment_id, task_id, author_id, comment_text, comment_date) VALUES (2, 501, 2, 'Still analyzing slow logs', '2023-02-12 14:30:00');

INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_id) VALUES (1, 100, 1, 1);
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_id) VALUES (2, 100, 2, 2);
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_id) VALUES (3, 101, 3, 2);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE task_comments ADD COLUMN visibility_status VARCHAR(10);
ALTER TABLE departments ADD COLUMN budget_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE projects ADD COLUMN priority_rank INTEGER;
ALTER TABLE employees ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE project_milestones ADD COLUMN description TEXT;
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE roles ADD COLUMN department_id INTEGER;
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE task_comments ADD COLUMN edited BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN manager_id INTEGER;
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE project_milestones ADD COLUMN created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE roles ADD COLUMN permissions_mask INTEGER;
ALTER TABLE employees ADD COLUMN office_id INTEGER;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE projects ADD COLUMN kpi_goal VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE task_comments ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE project_milestones ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN assignment_note TEXT;
ALTER TABLE roles ADD COLUMN description TEXT;
ALTER TABLE employees ADD COLUMN ssn_last4 VARCHAR(4);
ALTER TABLE departments ADD COLUMN operating_hours VARCHAR(50);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE task_comments ADD COLUMN is_pinned BOOLEAN DEFAULT FALSE;
ALTER TABLE project_milestones ADD COLUMN category VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN hourly_rate NUMERIC(10, 2);
ALTER TABLE roles ADD COLUMN created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE projects ADD COLUMN annual_revenue_target NUMERIC(18, 2);
ALTER TABLE project_tasks ADD COLUMN tags VARCHAR(255);
ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER DEFAULT 0;
ALTER TABLE project_milestones ADD COLUMN progress_pct INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE roles ADD COLUMN is_system_role BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE departments ADD COLUMN site_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN project_logo_url VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN completion_date TIMESTAMP;
ALTER TABLE task_comments ADD COLUMN attachments_count INTEGER DEFAULT 0;
ALTER TABLE project_milestones ADD COLUMN owner_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN bonus_percentage NUMERIC(5, 2);
ALTER TABLE roles ADD COLUMN modified_at TIMESTAMP;
ALTER TABLE employees ADD COLUMN last_login_date TIMESTAMP;
ALTER TABLE departments ADD COLUMN cost_center_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN market_sector VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN blocker_id INTEGER;
ALTER TABLE task_comments ADD COLUMN thread_id INTEGER;
ALTER TABLE project_milestones ADD COLUMN phase_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN full_time_equivalent NUMERIC(3, 2);
ALTER TABLE roles ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(200);
ALTER TABLE departments ADD COLUMN building_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN stakeholder_email VARCHAR(200);
ALTER TABLE project_tasks ADD COLUMN audit_log TEXT;
ALTER TABLE task_comments ADD COLUMN is_resolved BOOLEAN DEFAULT FALSE;
ALTER TABLE project_milestones ADD COLUMN budget_allocation NUMERIC(15, 2);
ALTER TABLE project_assignments ADD COLUMN reports_to_id INTEGER;
ALTER TABLE roles ADD COLUMN default_permissions VARCHAR(255);
ALTER TABLE employees ADD COLUMN certification_date DATE;
ALTER TABLE departments ADD COLUMN revenue_stream VARCHAR(100);
ALTER TABLE projects ADD COLUMN vendor_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE task_comments ADD COLUMN sentiment_score NUMERIC(3, 2);
ALTER TABLE project_milestones ADD COLUMN milestone_type_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN work_location_city VARCHAR(100);
ALTER TABLE roles ADD COLUMN parent_role_id INTEGER;
ALTER TABLE employees ADD COLUMN training_status VARCHAR(50);
ALTER TABLE departments ADD COLUMN division_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN secondary_contact VARCHAR(200);
ALTER TABLE project_tasks ADD COLUMN validation_code VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN edit_history TEXT;
ALTER TABLE project_milestones ADD COLUMN approval_required BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN is_contractor BOOLEAN DEFAULT FALSE;
ALTER TABLE roles ADD COLUMN group_id INTEGER;
ALTER TABLE employees ADD COLUMN job_grade INTEGER;
ALTER TABLE departments ADD COLUMN security_level INTEGER;
ALTER TABLE projects ADD COLUMN launch_date DATE;
ALTER TABLE project_tasks ADD COLUMN workflow_state VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN user_agent TEXT;
ALTER TABLE project_milestones ADD COLUMN dependencies VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN skill_level INTEGER;
ALTER TABLE roles ADD COLUMN access_scope VARCHAR(50);
ALTER TABLE employees ADD COLUMN union_member BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN manager_email VARCHAR(200);
ALTER TABLE projects ADD COLUMN fiscal_year INTEGER;
ALTER TABLE project_tasks ADD COLUMN reference_url VARCHAR(500);
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_milestones ADD COLUMN status_report_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN contract_id VARCHAR(50);
ALTER TABLE roles ADD COLUMN display_order INTEGER;
ALTER TABLE employees ADD COLUMN time_zone VARCHAR(50);
ALTER TABLE departments ADD COLUMN room_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN task_template_id INTEGER;
ALTER TABLE task_comments ADD COLUMN file_path VARCHAR(500);
ALTER TABLE project_milestones ADD COLUMN completion_note TEXT;
ALTER TABLE project_assignments ADD COLUMN access_token VARCHAR(255)