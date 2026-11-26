DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INT REFERENCES departments(id),
    hire_date DATE,
    salary INT,
    status VARCHAR(50)
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    manager_id INT REFERENCES employees(id),
    status VARCHAR(50)
);
CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    priority INT,
    due_date DATE,
    assigned_to INT REFERENCES employees(id)
);
CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INT REFERENCES tasks(id),
    comment_body TEXT,
    commented_by INT REFERENCES employees(id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    employee_id INT REFERENCES employees(id),
    role_name VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager;
GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;
INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'New York', 5000000.00);
INSERT INTO departments (name, location, budget) VALUES ('Human Resources', 'London', 1200000.00);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'Berlin', 2500000.00);
INSERT INTO employees (first_name, last_name, email, department_id, salary, status) VALUES ('Alice', 'Smith', 'alice@company.com', 1, 95000, 'active');
INSERT INTO employees (first_name, last_name, email, department_id, salary, status) VALUES ('Bob', 'Jones', 'bob@company.com', 1, 85000, 'active');
INSERT INTO employees (first_name, last_name, email, department_id, salary, status) VALUES ('Charlie', 'Brown', 'charlie@company.com', 2, 70000, 'active');
INSERT INTO projects (project_name, start_date, end_date, manager_id, status) VALUES ('Cloud Migration', '2023-01-01', '2023-12-31', 1, 'in-progress');
INSERT INTO projects (project_name, start_date, end_date, manager_id, status) VALUES ('Website Redesign', '2023-06-01', '2023-11-30', 2, 'planned');
INSERT INTO tasks (project_id, title, description, priority, due_date, assigned_to) VALUES (1, 'Setup AWS', 'Configure VPC and EC2 instances', 1, '2023-02-01', 2);
INSERT INTO tasks (project_id, title, description, priority, due_date, assigned_to) VALUES (1, 'Database Migration', 'Migrate data from legacy to RDS', 2, '2023-03-01', 1);
INSERT INTO tasks (project_id, title, description, priority, due_date, assigned_to) VALUES (2, 'UX Research', 'Interview target audience', 1, '2023-06-15', 2);
INSERT INTO task_comments (task_id, comment_body, commented_by) VALUES (1, 'Initial configuration complete', 2);
INSERT INTO task_comments (task_id, comment_body, commented_by) VALUES (2, 'Preparing scripts', 1);
INSERT INTO project_assignments (project_id, employee_id, role_name) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_assignments (project_id, employee_id, role_name) VALUES (1, 2, 'DevOps Engineer');
INSERT INTO project_assignments (project_id, employee_id, role_name) VALUES (2, 2, 'UI Designer');
ALTER TABLE departments ADD COLUMN description TEXT;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_score INT;
ALTER TABLE tasks ADD COLUMN estimated_hours INT;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ALTER COLUMN name TYPE VARCHAR(300);
ALTER TABLE employees ALTER COLUMN status TYPE VARCHAR(60);
ALTER TABLE projects ALTER COLUMN status TYPE VARCHAR(60);
ALTER TABLE tasks ALTER COLUMN title TYPE VARCHAR(300);
ALTER TABLE task_comments ALTER COLUMN comment_body TYPE TEXT;
ALTER TABLE project_assignments ALTER COLUMN role_name TYPE VARCHAR(150);
ALTER TABLE departments ADD COLUMN internal_code CHAR(10);
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE tasks ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN reaction_code INT;
ALTER TABLE project_assignments ADD COLUMN weekly_commitment_hours INT;
ALTER TABLE departments RENAME COLUMN location TO building_address;
ALTER TABLE employees RENAME COLUMN salary TO annual_gross_pay;
ALTER TABLE projects RENAME COLUMN project_name TO official_title;
ALTER TABLE tasks RENAME COLUMN description TO task_notes;
ALTER TABLE task_comments RENAME COLUMN comment_body TO content;
ALTER TABLE project_assignments RENAME COLUMN role_name TO job_title;
ALTER TABLE departments ALTER COLUMN budget SET DATA TYPE NUMERIC(18, 2);
ALTER TABLE employees ALTER COLUMN annual_gross_pay SET DATA TYPE NUMERIC(12, 2);
ALTER TABLE projects ALTER COLUMN priority_score SET DEFAULT 0;
ALTER TABLE tasks ALTER COLUMN estimated_hours SET DEFAULT 0;
ALTER TABLE task_comments ALTER COLUMN is_flagged SET DEFAULT FALSE;
ALTER TABLE project_assignments ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN last_audit_date DATE;
ALTER TABLE employees ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE tasks ADD COLUMN completion_percentage INT;
ALTER TABLE task_comments ADD COLUMN attachment_path VARCHAR(500);
ALTER TABLE project_assignments ADD COLUMN temporary_access BOOLEAN;
ALTER TABLE projects ALTER COLUMN budget_estimate TYPE NUMERIC(20, 2);
ALTER TABLE employees ADD COLUMN primary_skill VARCHAR(100);
ALTER TABLE projects ADD COLUMN owner_dept INT;
ALTER TABLE tasks ADD COLUMN reviewer_id INT;
ALTER TABLE task_comments ADD COLUMN sentiment_score INT;
ALTER TABLE project_assignments ADD COLUMN access_level_id INT;
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN supervisor_id INT;
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE tasks ADD COLUMN dependency_task_id INT;
ALTER TABLE task_comments ADD COLUMN thread_id INT;
ALTER TABLE project_assignments ADD COLUMN override_perm BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN ver_01 INT DEFAULT 0;
ALTER TABLE departments ADD COLUMN ver_02 INT DEFAULT 0;
ALTER TABLE departments ADD COLUMN ver_03 INT DEFAULT 0;
ALTER TABLE departments ADD COLUMN ver_04 INT DEFAULT 0;
ALTER TABLE departments ADD COLUMN ver_05 INT DEFAULT 0;
ALTER TABLE departments ADD COLUMN ver_06 INT DEFAULT 0;
ALTER TABLE departments ADD COLUMN ver_07 INT DEFAULT 0;
ALTER TABLE departments ADD COLUMN ver_08 INT DEFAULT 0;
ALTER TABLE departments ADD COLUMN ver_09 INT DEFAULT 0;
ALTER TABLE departments ADD COLUMN ver_10 INT DEFAULT 0