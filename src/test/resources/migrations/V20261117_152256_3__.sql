DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS analyst_user;
CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget_allocation NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary_grade INTEGER,
    status_code VARCHAR(10)
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    priority_level INTEGER,
    owner_id INTEGER REFERENCES employees(emp_id),
    total_estimated_hours INTEGER
);
CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    priority INTEGER,
    estimated_duration INTEGER
);
CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    comment_body TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    author_id INTEGER REFERENCES employees(emp_id)
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_title VARCHAR(100),
    allocation_percentage INTEGER
);
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager_user;
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;
INSERT INTO departments (dept_id, dept_name, office_location, budget_allocation) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_id, dept_name, office_location, budget_allocation) VALUES (2, 'Operations', 'Building B', 300000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary_grade, status_code) VALUES (101, 'John', 'Doe', 'jdoe@corp.com', 1, '2020-01-15', 5, 'ACTIVE');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary_grade, status_code) VALUES (102, 'Jane', 'Smith', 'jsmith@corp.com', 2, '2021-03-22', 4, 'ACTIVE');
INSERT INTO projects (project_id, project_name, start_date, end_date, priority_level, owner_id, total_estimated_hours) VALUES (1001, 'System Upgrade', '2023-01-01', '2023-12-31', 1, 101, 1200);
INSERT INTO projects (project_id, project_name, start_date, end_date, priority_level, owner_id, total_estimated_hours) VALUES (1002, 'Data Migration', '2023-06-01', '2024-06-01', 2, 102, 800);
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, due_date, is_completed, priority, estimated_duration) VALUES (5001, 1001, 'Backend API Refactor', 101, '2023-05-15', FALSE, 1, 160);
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, due_date, is_completed, priority, estimated_duration) VALUES (5002, 1002, 'Database Schema Mapping', 102, '2023-09-20', FALSE, 2, 120);
INSERT INTO task_comments (comment_id, task_id, comment_body, author_id) VALUES (9001, 5001, 'Initial phase started', 101);
INSERT INTO task_comments (comment_id, task_id, comment_body, author_id) VALUES (9002, 5002, 'Mapping requires review', 102);
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_title, allocation_percentage) VALUES (1, 1001, 101, 'Lead Engineer', 100);
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_title, allocation_percentage) VALUES (2, 1002, 102, 'Data Analyst', 50);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN department_head_id INTEGER;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_ext VARCHAR(10);
ALTER TABLE projects ADD COLUMN status VARCHAR(20);
ALTER TABLE projects ADD COLUMN project_type VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN sprint_number INTEGER;
ALTER TABLE project_tasks ADD COLUMN blockers_flag BOOLEAN;
ALTER TABLE task_comments ADD COLUMN visibility_level VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN edit_count INTEGER;
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE departments ADD COLUMN region_code CHAR(3);
ALTER TABLE departments ADD COLUMN cost_center_id INTEGER;
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN steering_committee_lead VARCHAR(100);
ALTER TABLE projects ADD COLUMN audit_trail_log BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN tech_stack_tag VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN reaction_code INTEGER;
ALTER TABLE task_comments ADD COLUMN attachment_exists BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN is_active_assignment BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN primary_role BOOLEAN;
ALTER TABLE departments ADD COLUMN accounting_unit_id INTEGER;
ALTER TABLE departments ADD COLUMN reporting_group VARCHAR(50);
ALTER TABLE employees ADD COLUMN social_security_fragment VARCHAR(4);
ALTER TABLE employees ADD COLUMN personal_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE projects ADD COLUMN compliance_flag BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN quality_assurance_passed BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN review_required BOOLEAN;
ALTER TABLE task_comments ADD COLUMN parent_comment_id INTEGER;
ALTER TABLE task_comments ADD COLUMN thread_depth INTEGER;
ALTER TABLE project_assignments ADD COLUMN time_zone_offset INTERVAL;
ALTER TABLE project_assignments ADD COLUMN performance_rating INTEGER;
ALTER TABLE departments ADD COLUMN facility_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN functional_area VARCHAR(50);
ALTER TABLE employees ADD COLUMN job_title_formal VARCHAR(100);
ALTER TABLE employees ADD COLUMN job_level_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN project_vision TEXT;
ALTER TABLE projects ADD COLUMN business_value_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN task_category VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN milestone_marker BOOLEAN;
ALTER TABLE task_comments ADD COLUMN flagged_as_spam BOOLEAN;
ALTER TABLE task_comments ADD COLUMN word_count_index INTEGER;
ALTER TABLE project_assignments ADD COLUMN skill_set_utilized VARCHAR(200);
ALTER TABLE project_assignments ADD COLUMN feedback_notes TEXT;