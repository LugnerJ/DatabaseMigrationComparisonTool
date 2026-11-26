DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS hr_admin;
DROP USER IF EXISTS project_manager;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    hire_date DATE,
    dept_id INTEGER REFERENCES departments(dept_id),
    salary INTEGER,
    active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200),
    start_date DATE,
    deadline DATE,
    priority INTEGER DEFAULT 1,
    status VARCHAR(50)
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(emp_id),
    title VARCHAR(255),
    description TEXT,
    estimated_hours INTEGER,
    completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES employees(emp_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER hr_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO hr_admin;
GRANT SELECT, INSERT, UPDATE ON employees TO hr_admin;
GRANT SELECT ON projects TO hr_admin;

GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;

INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (2, 'HR', 'Building B', 150000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id, salary) VALUES (101, 'John', 'Doe', 'j.doe@example.com', '2020-01-15', 1, 85000);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id, salary) VALUES (102, 'Jane', 'Smith', 'j.smith@example.com', '2021-03-22', 1, 92000);
INSERT INTO projects (project_id, project_name, start_date, deadline, priority, status) VALUES (1, 'Database Migration', '2023-10-01', '2024-01-01', 3, 'In Progress');
INSERT INTO tasks (task_id, project_id, assigned_to, title, description, estimated_hours, completed) VALUES (5001, 1, 101, 'Schema Design', 'Create core tables', 20, FALSE);
INSERT INTO tasks (task_id, project_id, assigned_to, title, description, estimated_hours, completed) VALUES (5002, 1, 102, 'Data Mapping', 'Map old data to new schema', 40, FALSE);
INSERT INTO task_comments (comment_id, task_id, author_id, comment_text) VALUES (9001, 5001, 101, 'Started working on the primary key constraints.');
INSERT INTO task_comments (comment_id, task_id, author_id, comment_text) VALUES (9002, 5002, 102, 'Need more clarification on date formats.');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role) VALUES (1, 1, 101, 'Lead Developer');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role) VALUES (2, 1, 102, 'Data Engineer');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE tasks ADD COLUMN severity_level INTEGER;
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE tasks ADD COLUMN due_date DATE;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE employees ADD COLUMN office_number VARCHAR(10);
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN is_private BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN hourly_rate NUMERIC(10, 2);
ALTER TABLE employees ADD COLUMN linkedin_url TEXT;
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE departments ADD COLUMN description TEXT;
ALTER TABLE projects ADD COLUMN owner_id INTEGER;
ALTER TABLE tasks ADD COLUMN environment VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN stakeholders TEXT;
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE tasks ADD COLUMN labels TEXT;
ALTER TABLE employees ADD COLUMN skills TEXT;
ALTER TABLE projects ADD COLUMN repository_link TEXT;
ALTER TABLE tasks ADD COLUMN testing_required BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN cost_center VARCHAR(20);
ALTER TABLE projects ADD COLUMN documentation_url TEXT;
ALTER TABLE tasks ADD COLUMN parent_task_id INTEGER;
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE projects ADD COLUMN roadmap_id INTEGER;
ALTER TABLE tasks ADD COLUMN blocker_task_id INTEGER;
ALTER TABLE departments ADD COLUMN head_count_limit INTEGER;
ALTER TABLE projects ADD COLUMN milestone_count INTEGER;
ALTER TABLE tasks ADD COLUMN resolution_reason TEXT;
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(20);
ALTER TABLE projects ADD COLUMN sprint_frequency INTEGER;
ALTER TABLE tasks ADD COLUMN external_reference_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE projects ADD COLUMN security_level INTEGER;
ALTER TABLE tasks ADD COLUMN time_spent_hours NUMERIC(10, 2);
ALTER TABLE employees ADD COLUMN performance_rating INTEGER;
ALTER TABLE projects ADD COLUMN jira_project_key VARCHAR(10);
ALTER TABLE tasks ADD COLUMN acceptance_criteria TEXT;
ALTER TABLE departments ADD COLUMN facility_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN deployment_strategy VARCHAR(50);
ALTER TABLE tasks ADD COLUMN deployment_environment VARCHAR(20);
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE tasks ADD COLUMN issue_type VARCHAR(20);
ALTER TABLE departments ADD COLUMN contact_extension VARCHAR(10);
ALTER TABLE projects ADD COLUMN slack_channel VARCHAR(50);
ALTER TABLE tasks ADD COLUMN qa_owner_id INTEGER;
ALTER TABLE employees ADD COLUMN remote_work_status BOOLEAN;
ALTER TABLE projects ADD COLUMN cloud_provider VARCHAR(30);
ALTER TABLE tasks ADD COLUMN review_status VARCHAR(20);
ALTER TABLE departments ADD COLUMN active_status BOOLEAN;
ALTER TABLE projects ADD COLUMN archived_flag BOOLEAN;
ALTER TABLE tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE employees ADD COLUMN dietary_preferences TEXT;
ALTER TABLE projects ADD COLUMN business_unit VARCHAR(50);
ALTER TABLE tasks ADD COLUMN sprint_points INTEGER;
ALTER TABLE departments ADD COLUMN building_access_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN license_type VARCHAR(50);
ALTER TABLE tasks ADD COLUMN qa_passed_at TIMESTAMP;
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE projects ADD COLUMN qbr_date DATE;
ALTER TABLE tasks ADD COLUMN feature_flag_key VARCHAR(100);
ALTER TABLE departments ADD COLUMN mail_drop_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN vendor_name VARCHAR(100);
ALTER TABLE tasks ADD COLUMN technical_debt_flag BOOLEAN;
ALTER TABLE employees ADD COLUMN work_station_id VARCHAR(20);
ALTER TABLE projects ADD COLUMN financial_code VARCHAR(20);
ALTER TABLE tasks ADD COLUMN dependencies_list TEXT;
ALTER TABLE departments ADD COLUMN cleaning_crew_id INTEGER;
ALTER TABLE projects ADD COLUMN audit_trail_enabled BOOLEAN;
ALTER TABLE tasks ADD COLUMN logs_link TEXT;