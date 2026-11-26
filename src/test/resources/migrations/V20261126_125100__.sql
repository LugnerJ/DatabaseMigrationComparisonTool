DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(200),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(id),
    hire_date DATE,
    salary NUMERIC(12, 2)
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    project_name VARCHAR(150) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(20) DEFAULT 'planned'
);
CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role VARCHAR(50)
);
CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(200) NOT NULL,
    description TEXT,
    priority INTEGER,
    deadline TIMESTAMP
);
CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(id),
    author_id INTEGER REFERENCES employees(id),
    content TEXT,
    posted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(id),
    employee_id INTEGER REFERENCES employees(id),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE ROLE manager_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;
INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000.00, 'Building A');
INSERT INTO departments (name, budget, location) VALUES ('Sales', 250000.00, 'Building B');
INSERT INTO departments (name, budget, location) VALUES ('Human Resources', 150000.00, 'Building C');
INSERT INTO employees (first_name, last_name, email, dept_id, hire_date, salary) VALUES ('John', 'Doe', 'john.doe@corp.com', 1, '2020-01-15', 75000.00);
INSERT INTO employees (first_name, last_name, email, dept_id, hire_date, salary) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 1, '2021-03-22', 82000.00);
INSERT INTO employees (first_name, last_name, email, dept_id, hire_date, salary) VALUES ('Bob', 'Brown', 'bob.brown@corp.com', 2, '2019-11-10', 60000.00);
INSERT INTO projects (project_name, start_date, end_date, status) VALUES ('Cloud Migration', '2023-06-01', '2024-06-01', 'active');
INSERT INTO projects (project_name, start_date, end_date, status) VALUES ('App Update', '2023-09-01', '2023-12-01', 'completed');
INSERT INTO project_tasks (project_id, title, description, priority, deadline) VALUES (1, 'Database Setup', 'Setup initial RDS instances', 1, '2023-07-01 17:00:00');
INSERT INTO project_tasks (project_id, title, description, priority, deadline) VALUES (1, 'API Development', 'Build out the REST endpoints', 2, '2023-08-15 17:00:00');
INSERT INTO project_tasks (project_id, title, description, priority, deadline) VALUES (2, 'Bug Fixes', 'Fix login issues', 3, '2023-10-01 17:00:00');
INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 2, 'Developer');
INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 1, 'Initial setup is underway.');
INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 2, 'Verified the connection settings.');
INSERT INTO project_assignments (task_id, employee_id) VALUES (1, 1);
INSERT INTO project_assignments (task_id, employee_id) VALUES (2, 2);
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE task_comments ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN manager_id INTEGER REFERENCES employees(id);
ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 0.00;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'pending';
ALTER TABLE departments ALTER COLUMN name SET NOT NULL;
ALTER TABLE project_tasks ALTER COLUMN title SET NOT NULL;
ALTER TABLE task_comments ALTER COLUMN content SET NOT NULL;
ALTER TABLE project_members ALTER COLUMN role SET DEFAULT 'member';
ALTER TABLE employees RENAME COLUMN hire_date TO joined_at;
ALTER TABLE departments RENAME COLUMN location TO building_address;
ALTER TABLE projects RENAME COLUMN project_name TO title;
ALTER TABLE project_tasks RENAME COLUMN priority TO importance;
ALTER TABLE employees ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN labels TEXT[];
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN certification_count INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN completed_at TIMESTAMP;
ALTER TABLE project_members ADD COLUMN joined_date DATE DEFAULT CURRENT_DATE;
ALTER TABLE task_comments ADD COLUMN parent_comment_id INTEGER;
ALTER TABLE departments ADD COLUMN head_of_dept INTEGER;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN technical_stack TEXT;
ALTER TABLE project_tasks ADD COLUMN sub_task_count INTEGER DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN reactions_json TEXT;
ALTER TABLE project_assignments ADD COLUMN efficiency_score INTEGER;
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN risk_assessment TEXT;
ALTER TABLE project_tasks ADD COLUMN resource_requirements TEXT;
ALTER TABLE task_comments ADD COLUMN edit_history TEXT;
ALTER TABLE project_assignments ADD COLUMN work_hours_spent NUMERIC(5, 2);
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN profile_picture_url VARCHAR(255);
ALTER TABLE projects ADD COLUMN project_lead_email VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN verification_status VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN visibility_level VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN task_status_history TEXT;
ALTER TABLE employees ADD COLUMN home_address VARCHAR(255);
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN feedback_notes TEXT;
ALTER TABLE task_comments ADD COLUMN attachment_path VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN approved_by_manager_id INTEGER;
ALTER TABLE departments ADD COLUMN contact_extension VARCHAR(10);
ALTER TABLE employees ADD COLUMN personal_email VARCHAR(100);
ALTER TABLE projects ADD COLUMN repo_url VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE task_comments ADD COLUMN sentiment_score NUMERIC(3, 2);
ALTER TABLE project_assignments ADD COLUMN final_evaluation TEXT;
ALTER TABLE departments ADD COLUMN office_id INTEGER;
ALTER TABLE employees ADD COLUMN direct_report_count INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN documentation_url VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN complexity_rating INTEGER;
ALTER TABLE task_comments ADD COLUMN read_by_ids INTEGER[];
ALTER TABLE project_assignments ADD COLUMN review_completed_date DATE;
ALTER TABLE departments ADD COLUMN cost_center_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN current_shift_id INTEGER;
ALTER TABLE projects ADD COLUMN launch_date DATE;
ALTER TABLE project_tasks ADD COLUMN last_updated_at TIMESTAMP;
ALTER TABLE task_comments ADD COLUMN pin_status BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN project_role_assigned VARCHAR(50);
ALTER TABLE departments ADD COLUMN access_level VARCHAR(20);
ALTER TABLE employees ADD COLUMN vacation_days_remaining INTEGER;
ALTER TABLE projects ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN phase_id INTEGER;
ALTER TABLE task_comments ADD COLUMN referenced_employee_ids INTEGER[];
ALTER TABLE project_assignments ADD COLUMN task_quality_rating INTEGER;