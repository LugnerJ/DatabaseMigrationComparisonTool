DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS employee_user;
CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    department_id INTEGER REFERENCES departments(department_id),
    salary INTEGER,
    hire_date DATE
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    title VARCHAR(255),
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50)
);
CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role VARCHAR(100)
);
CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255),
    description TEXT,
    priority INTEGER,
    assigned_to INTEGER REFERENCES employees(employee_id)
);
CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    comment_text TEXT,
    commenter_id INTEGER REFERENCES employees(employee_id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_id INTEGER REFERENCES tasks(task_id),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE USER employee_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT ON departments TO employee_user;
GRANT SELECT ON employees TO employee_user;
GRANT SELECT ON projects TO employee_user;
GRANT SELECT, INSERT ON tasks TO employee_user;
GRANT SELECT, INSERT ON task_comments TO employee_user;
GRANT manager_role TO employee_user;
GRANT developer_role TO employee_user;
INSERT INTO departments (department_id, name, location, budget) VALUES (1, 'Engineering', 'Building A', 1000000);
INSERT INTO departments (department_id, name, location, budget) VALUES (2, 'HR', 'Building B', 500000);
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, salary, hire_date) VALUES (1, 'John', 'Doe', 'john.doe@corp.com', 1, 95000, '2020-01-15');
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, salary, hire_date) VALUES (2, 'Jane', 'Smith', 'jane.smith@corp.com', 1, 105000, '2019-05-20');
INSERT INTO projects (project_id, title, description, start_date, end_date, status) VALUES (1, 'Cloud Migration', 'Migrate servers to cloud', '2023-01-01', '2023-12-31', 'Active');
INSERT INTO projects (project_id, title, description, start_date, end_date, status) VALUES (2, 'AI Chatbot', 'Build new support bot', '2023-06-01', '2024-06-01', 'Planning');
INSERT INTO project_members (member_id, project_id, employee_id, role) VALUES (1, 1, 1, 'Lead');
INSERT INTO project_members (member_id, project_id, employee_id, role) VALUES (2, 1, 2, 'Developer');
INSERT INTO tasks (task_id, project_id, title, description, priority, assigned_to) VALUES (1, 1, 'Setup VPC', 'Create networking infrastructure', 1, 1);
INSERT INTO tasks (task_id, project_id, title, description, priority, assigned_to) VALUES (2, 1, 'Deploy Databases', 'Setup RDS instances', 2, 2);
INSERT INTO task_comments (comment_id, task_id, comment_text, commenter_id) VALUES (1, 1, 'VPC setup in progress', 1);
INSERT INTO task_comments (comment_id, task_id, comment_text, commenter_id) VALUES (2, 2, 'Awaiting approval', 2);
INSERT INTO project_assignments (assignment_id, project_id, task_id) VALUES (1, 1, 1);
INSERT INTO project_assignments (assignment_id, project_id, task_id) VALUES (2, 1, 2);
ALTER TABLE employees ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN version_code INTEGER DEFAULT 1;
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN visibility_level INTEGER DEFAULT 1;
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE project_members ADD COLUMN joined_at DATE DEFAULT CURRENT_DATE;
ALTER TABLE project_assignments ADD COLUMN priority_level INTEGER DEFAULT 3;
ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 50000;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'Not Started';
ALTER TABLE tasks ALTER COLUMN priority SET DEFAULT 3;
ALTER TABLE task_comments ALTER COLUMN created_at SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE departments ALTER COLUMN name SET NOT NULL;
ALTER TABLE employees ALTER COLUMN last_name SET NOT NULL;
ALTER TABLE projects ALTER COLUMN title SET NOT NULL;
ALTER TABLE tasks ALTER COLUMN title SET NOT NULL;
ALTER TABLE task_comments ALTER COLUMN comment_text SET NOT NULL;
ALTER TABLE project_members ALTER COLUMN role SET NOT NULL;
ALTER TABLE project_assignments ALTER COLUMN assignment_id SET NOT NULL;
ALTER TABLE employees RENAME COLUMN hire_date TO joined_date;
ALTER TABLE projects RENAME COLUMN description TO details;
ALTER TABLE tasks RENAME COLUMN description TO task_notes;
ALTER TABLE departments RENAME COLUMN location TO building_address;
ALTER TABLE employees RENAME TO staff_members;
ALTER TABLE projects RENAME TO company_projects;
ALTER TABLE tasks RENAME TO project_tasks;
ALTER TABLE task_comments RENAME TO feedback_logs;
ALTER TABLE project_members RENAME TO member_roster;
ALTER TABLE project_assignments RENAME TO assignment_records;
ALTER TABLE staff_members RENAME COLUMN email TO contact_email_address;
ALTER TABLE company_projects RENAME COLUMN title TO project_name;
ALTER TABLE project_tasks RENAME COLUMN title TO task_name;
ALTER TABLE feedback_logs RENAME COLUMN comment_text TO log_entry;
ALTER TABLE member_roster RENAME COLUMN role TO job_title;
ALTER TABLE assignment_records RENAME COLUMN assignment_id TO record_id;
ALTER TABLE staff_members ALTER COLUMN contact_email_address TYPE VARCHAR(300);
ALTER TABLE company_projects ALTER COLUMN project_name TYPE VARCHAR(500);
ALTER TABLE project_tasks ALTER COLUMN task_name TYPE VARCHAR(500);
ALTER TABLE feedback_logs ALTER COLUMN log_entry TYPE TEXT;
ALTER TABLE member_roster ALTER COLUMN job_title TYPE VARCHAR(200);
ALTER TABLE assignment_records ALTER COLUMN record_id TYPE INTEGER;
ALTER TABLE staff_members ADD COLUMN emergency_contact VARCHAR(200);
ALTER TABLE company_projects ADD COLUMN external_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN is_completed BOOLEAN DEFAULT FALSE;
ALTER TABLE feedback_logs ADD COLUMN is_reviewed BOOLEAN DEFAULT FALSE;
ALTER TABLE member_roster ADD COLUMN is_lead BOOLEAN DEFAULT FALSE;
ALTER TABLE assignment_records ADD COLUMN notes TEXT;
ALTER TABLE departments ADD COLUMN is_deleted BOOLEAN DEFAULT FALSE;
ALTER TABLE staff_members ADD COLUMN profile_summary TEXT;
ALTER TABLE company_projects ADD COLUMN budget_estimate NUMERIC(12, 2);
ALTER TABLE project_tasks ADD COLUMN difficulty_score INTEGER DEFAULT 0;
ALTER TABLE feedback_logs ADD COLUMN sentiment_score INTEGER DEFAULT 0;
ALTER TABLE member_roster ADD COLUMN access_level INTEGER DEFAULT 0;
ALTER TABLE assignment_records ADD COLUMN last_updated TIMESTAMP;
ALTER TABLE departments ADD COLUMN fiscal_year INTEGER;
ALTER TABLE staff_members ADD COLUMN internal_rank INTEGER;
ALTER TABLE company_projects ADD COLUMN risk_rating VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN tag_list VARCHAR(255);
ALTER TABLE feedback_logs ADD COLUMN reference_id INTEGER;
ALTER TABLE member_roster ADD COLUMN certification_count INTEGER;
ALTER TABLE assignment_records ADD COLUMN status_code INTEGER;
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE staff_members ADD COLUMN supervisor_id INTEGER;
ALTER TABLE company_projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE feedback_logs ADD COLUMN attachment_path VARCHAR(500);
ALTER TABLE member_roster ADD COLUMN security_clearance INTEGER;
ALTER TABLE assignment_records ADD COLUMN creator_id INTEGER;
ALTER TABLE staff_members ALTER COLUMN contact_email_address SET DEFAULT 'pending@corp.com';
ALTER TABLE company_projects ALTER COLUMN project_name SET DEFAULT 'New Project';
ALTER TABLE project_tasks ALTER COLUMN task_name SET DEFAULT 'Pending Task';
ALTER TABLE feedback_logs ALTER COLUMN log_entry SET DEFAULT 'No entry';
ALTER TABLE member_roster ALTER COLUMN job_title SET DEFAULT 'General';
ALTER TABLE assignment_records ALTER COLUMN record_id SET DEFAULT 0;
ALTER TABLE departments ALTER COLUMN fiscal_year SET DEFAULT 2024;
ALTER TABLE staff_members ALTER COLUMN internal_rank SET DEFAULT 1;
ALTER TABLE company_projects ALTER COLUMN risk_rating SET DEFAULT 'Low';
ALTER TABLE project_tasks ALTER COLUMN tag_list SET DEFAULT 'general';
ALTER TABLE feedback_logs ALTER COLUMN reference_id SET DEFAULT 0;
ALTER TABLE member_roster ALTER COLUMN certification_count SET DEFAULT 0;
ALTER TABLE assignment_records ALTER COLUMN status_code SET DEFAULT 0;
ALTER TABLE departments ALTER COLUMN parent_dept_id SET DEFAULT 0;
ALTER TABLE staff_members ALTER COLUMN supervisor_id SET DEFAULT 0;
ALTER TABLE company_projects ALTER COLUMN client_name SET DEFAULT 'Internal';
ALTER TABLE project_tasks ALTER COLUMN dependency_task_id SET DEFAULT 0;
ALTER TABLE feedback_logs ALTER COLUMN attachment_path SET DEFAULT '/data/none';
ALTER TABLE member_roster ALTER COLUMN security_clearance SET DEFAULT 1;
ALTER TABLE assignment_records ALTER COLUMN creator_id SET DEFAULT 0;