DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    office_location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    manager_id INTEGER
);
CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    job_title VARCHAR(50),
    dept_id INTEGER REFERENCES departments(dept_id),
    status VARCHAR(20) DEFAULT 'active'
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(150) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority INTEGER DEFAULT 1,
    dept_id INTEGER REFERENCES departments(dept_id),
    status VARCHAR(20)
);
CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_description TEXT,
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_milestones (
    milestone_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    milestone_name VARCHAR(100),
    due_date DATE,
    is_achieved BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    estimated_hours INTEGER,
    completed_hours INTEGER,
    assigned_to INTEGER REFERENCES employees(emp_id)
);
CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    author_id INTEGER REFERENCES employees(emp_id),
    content TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    allocation_percentage NUMERIC(5, 2)
);
CREATE ROLE manager_role;
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO manager_role;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_user;
GRANT manager_role TO analyst_user;
INSERT INTO departments (dept_id, dept_name, office_location, budget) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_id, dept_name, office_location, budget) VALUES (2, 'Marketing', 'Building B', 250000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id) VALUES (101, 'Alice', 'Smith', 'alice@company.com', 1);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id) VALUES (102, 'Bob', 'Jones', 'bob@company.com', 1);
INSERT INTO projects (project_id, project_name, start_date, dept_id, status) VALUES (501, 'Cloud Migration', '2023-01-01', 1, 'In Progress');
INSERT INTO project_milestones (milestone_id, project_id, milestone_name, due_date) VALUES (901, 501, 'Phase 1', '2023-06-01');
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to) VALUES (1001, 501, 'Setup infrastructure', 101);
INSERT INTO task_comments (comment_id, task_id, author_id, content) VALUES (1, 1001, 101, 'Started working on the server setup.');
INSERT INTO project_assignments (assignment_id, task_id, emp_id, allocation_percentage) VALUES (1, 1001, 101, 100.00);
INSERT INTO departments (dept_id, dept_name, office_location, budget) VALUES (3, 'HR', 'Building C', 100000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id) VALUES (103, 'Charlie', 'Davis', 'charlie@company.com', 3);
INSERT INTO projects (project_id, project_name, start_date, dept_id, status) VALUES (502, 'Talent Acquisition', '2023-02-01', 3, 'Active');
INSERT INTO project_milestones (milestone_id, project_id, milestone_name, due_date) VALUES (902, 502, 'Hiring Sprint', '2023-08-01');
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to) VALUES (1002, 502, 'Interview candidates', 103);
INSERT INTO task_comments (comment_id, task_id, author_id, content) VALUES (2, 1002, 103, 'Screening resumes.');
INSERT INTO project_assignments (assignment_id, task_id, emp_id, allocation_percentage) VALUES (2, 1002, 103, 50.00);
INSERT INTO departments (dept_id, dept_name, office_location, budget) VALUES (4, 'Sales', 'Building A', 300000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id) VALUES (104, 'Diana', 'Prince', 'diana@company.com', 4);
INSERT INTO projects (project_id, project_name, start_date, dept_id, status) VALUES (503, 'Global Sales Expansion', '2023-03-01', 4, 'Planning');
INSERT INTO project_milestones (milestone_id, project_id, milestone_name, due_date) VALUES (903, 503, 'Market Research', '2023-09-01');
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to) VALUES (1003, 503, 'Analyze competitor data', 104);
INSERT INTO task_comments (comment_id, task_id, author_id, content) VALUES (3, 1003, 104, 'Initial research complete.');
INSERT INTO project_assignments (assignment_id, task_id, emp_id, allocation_percentage) VALUES (3, 1003, 104, 75.00);
INSERT INTO departments (dept_id, dept_name, office_location, budget) VALUES (5, 'Legal', 'Building B', 150000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id) VALUES (105, 'Evan', 'Wright', 'evan@company.com', 5);
INSERT INTO projects (project_id, project_name, start_date, dept_id, status) VALUES (504, 'Compliance Review', '2023-04-01', 5, 'Pending');
INSERT INTO project_milestones (milestone_id, project_id, milestone_name, due_date) VALUES (904, 504, 'Policy Draft', '2023-10-01');
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to) VALUES (1004, 504, 'Draft new policies', 105);
INSERT INTO task_comments (comment_id, task_id, author_id, content) VALUES (4, 1004, 105, 'First draft in progress.');
INSERT INTO project_assignments (assignment_id, task_id, emp_id, allocation_percentage) VALUES (4, 1004, 105, 100.00);
INSERT INTO departments (dept_id, dept_name, office_location, budget) VALUES (6, 'Operations', 'Building C', 400000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id) VALUES (106, 'Fiona', 'Gallagher', 'fiona@company.com', 6);
INSERT INTO projects (project_id, project_name, start_date, dept_id, status) VALUES (505, 'Logistics Optimization', '2023-05-01', 6, 'Active');
INSERT INTO project_milestones (milestone_id, project_id, milestone_name, due_date) VALUES (905, 505, 'Warehouse Audit', '2023-11-01');
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to) VALUES (1005, 505, 'Audit warehouse space', 106);
INSERT INTO task_comments (comment_id, task_id, author_id, content) VALUES (5, 1005, 106, 'Audit report pending.');
INSERT INTO project_assignments (assignment_id, task_id, emp_id, allocation_percentage) VALUES (5, 1005, 106, 90.00);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN manager_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE project_tasks ADD COLUMN priority_level INTEGER DEFAULT 1;
ALTER TABLE employees ADD COLUMN start_time TIME DEFAULT '09:00:00';
ALTER TABLE departments ADD COLUMN cost_center_id INTEGER;
ALTER TABLE projects ADD COLUMN external_reference_id VARCHAR(50);
ALTER TABLE project_milestones ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE employees ADD COLUMN remote_work_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN security_level INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN deadline DATE;
ALTER TABLE departments ADD COLUMN head_count_limit INTEGER DEFAULT 50;
ALTER TABLE project_members ADD COLUMN security_clearance VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN importance_score INTEGER DEFAULT 1;
ALTER TABLE project_assignments ADD COLUMN hourly_rate NUMERIC(10, 2);
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE employees ADD COLUMN last_review_date DATE;
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE project_milestones ADD COLUMN description TEXT;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER DEFAULT 1;
ALTER TABLE task_comments ADD COLUMN parent_comment_id INTEGER REFERENCES task_comments(comment_id);
ALTER TABLE project_assignments ADD COLUMN notes TEXT;
ALTER TABLE employees ADD COLUMN supervisor_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE projects ADD COLUMN budget_total NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN milestone_id INTEGER REFERENCES project_milestones(milestone_id);
ALTER TABLE departments ADD COLUMN mission_statement TEXT;
ALTER TABLE employees ADD COLUMN vacation_days INTEGER DEFAULT 20;
ALTER TABLE projects ADD COLUMN visibility VARCHAR(20) DEFAULT 'private';
ALTER TABLE project_milestones ADD COLUMN phase_type VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN attachment_path VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN status VARCHAR(20);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN compliance_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN tags VARCHAR(255);
ALTER TABLE departments ADD COLUMN web_url VARCHAR(255);
ALTER TABLE employees ADD COLUMN parking_spot_number VARCHAR(10);
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE project_milestones ADD COLUMN owner_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE task_comments ADD COLUMN sentiment_score NUMERIC(3, 2);
ALTER TABLE project_assignments ADD COLUMN work_type VARCHAR(20);
ALTER TABLE employees ADD COLUMN internal_notes TEXT;
ALTER TABLE projects ADD COLUMN methodology VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN is_recurrent BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN phone_extension VARCHAR(10);
ALTER TABLE employees ADD COLUMN gender VARCHAR(10);
ALTER TABLE projects ADD COLUMN launch_date DATE;
ALTER TABLE project_milestones ADD COLUMN review_status VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN reply_count INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN assigned_manager_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER REFERENCES project_tasks(task_id);
ALTER TABLE departments ADD COLUMN mail_stop VARCHAR(20);
ALTER TABLE employees ADD COLUMN preferred_name VARCHAR(50);
ALTER TABLE projects ADD COLUMN is_template BOOLEAN DEFAULT FALSE;
ALTER TABLE project_milestones ADD COLUMN is_key_event BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE project_assignments ADD COLUMN billing_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(15);
ALTER TABLE projects ADD COLUMN owner_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE project_tasks ADD COLUMN blocked_reason TEXT;
ALTER TABLE departments ADD COLUMN country VARCHAR(50);
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(100);
ALTER TABLE projects ADD COLUMN fiscal_year INTEGER;
ALTER TABLE project_milestones ADD COLUMN color_code VARCHAR(7);
ALTER TABLE task_comments ADD COLUMN is_public BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN resource_type VARCHAR(20);
ALTER TABLE employees ADD COLUMN nationality VARCHAR(50);
ALTER TABLE projects ADD COLUMN time_zone VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN iteration_id INTEGER;
ALTER TABLE departments ADD COLUMN active_project_count INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN retirement_date DATE;
ALTER TABLE projects ADD COLUMN currency VARCHAR(5);
ALTER TABLE project_milestones ADD COLUMN notification_date DATE;
ALTER TABLE task_comments ADD COLUMN edited_at TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN override_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN office_building VARCHAR(20);
ALTER TABLE projects ADD COLUMN language VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE departments ADD COLUMN primary_contact_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE employees ADD COLUMN login_attempts INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN board_type VARCHAR(20);
ALTER TABLE project_milestones ADD COLUMN buffer_days INTEGER DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN pinned BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN weekly_hours_limit INTEGER;
ALTER TABLE employees ADD COLUMN last_login_time TIMESTAMP;
ALTER TABLE projects ADD COLUMN access_rights VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN testing_required BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN building_id INTEGER;
ALTER TABLE employees ADD COLUMN security_badge_id VARCHAR(20);
ALTER TABLE projects ADD COLUMN update_frequency VARCHAR(20);
ALTER TABLE project_milestones ADD COLUMN dependency_milestone_id INTEGER REFERENCES project_milestones(milestone_id);
ALTER TABLE task_comments ADD COLUMN revision_number INTEGER DEFAULT 1;
ALTER TABLE project_assignments ADD COLUMN cost_center_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN performance_rating NUMERIC(2, 1);
ALTER TABLE projects ADD COLUMN parent_project_id INTEGER REFERENCES projects(project_id);
ALTER TABLE project_tasks ADD COLUMN environment VARCHAR(20) DEFAULT 'prod';
ALTER TABLE departments ADD COLUMN manager_start_date DATE;
ALTER TABLE employees ADD COLUMN tax_status VARCHAR(20);
ALTER TABLE projects ADD COLUMN phase VARCHAR(20) DEFAULT 'planning';
ALTER TABLE project_milestones ADD COLUMN target_metric_value NUMERIC(12, 2);
ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN hourly_burden_rate NUMERIC(10, 2)