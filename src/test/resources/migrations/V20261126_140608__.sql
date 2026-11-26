DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS project_logs;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_role;
DROP ROLE IF EXISTS worker_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    head_of_department VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE user_profiles (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    full_name VARCHAR(255),
    department_id INTEGER REFERENCES departments(id),
    salary_grade INTEGER,
    hire_date DATE,
    last_login TIMESTAMP,
    is_admin BOOLEAN DEFAULT FALSE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(500) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    department_id INTEGER REFERENCES departments(id),
    status VARCHAR(50)
);

CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES user_profiles(id),
    role_assigned VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(500) NOT NULL,
    description TEXT,
    priority INTEGER,
    estimated_hours INTEGER,
    assigned_to INTEGER REFERENCES user_profiles(id),
    due_date TIMESTAMP,
    status VARCHAR(50)
);

CREATE TABLE project_logs (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    log_message TEXT,
    created_by VARCHAR(50),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    severity_level INTEGER
);

CREATE ROLE manager_role;
CREATE ROLE analyst_role;
CREATE USER worker_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_role;
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO manager_role;
GRANT SELECT ON departments, user_profiles, projects, project_members, project_tasks TO worker_user;

INSERT INTO departments (name, code, head_of_department) VALUES ('Engineering', 'ENG', 'Alice Smith');
INSERT INTO departments (name, code, head_of_department) VALUES ('Human Resources', 'HR', 'Bob Johnson');
INSERT INTO departments (name, code, head_of_department) VALUES ('Marketing', 'MKT', 'Charlie Brown');
INSERT INTO departments (name, code, head_of_department) VALUES ('Finance', 'FIN', 'Diana Prince');
INSERT INTO departments (name, code, head_of_department) VALUES ('Operations', 'OPS', 'Edward Norton');

INSERT INTO user_profiles (username, email, full_name, department_id, salary_grade) VALUES ('asmith', 'alice@company.com', 'Alice Smith', 1, 5);
INSERT INTO user_profiles (username, email, full_name, department_id, salary_grade) VALUES ('bjohnson', 'bob@company.com', 'Bob Johnson', 2, 4);
INSERT INTO user_profiles (username, email, full_name, department_id, salary_grade) VALUES ('cbrown', 'charlie@company.com', 'Charlie Brown', 3, 3);
INSERT INTO user_profiles (username, email, full_name, department_id, salary_grade) VALUES ('dprince', 'diana@company.com', 'Diana Prince', 4, 5);
INSERT INTO user_profiles (username, email, full_name, department_id, salary_grade) VALUES ('enorton', 'edward@company.com', 'Edward Norton', 5, 4);

INSERT INTO projects (title, description, start_date, end_date, budget, department_id, status) VALUES ('Cloud Migration', 'Migrate on-prem servers to cloud', '2023-01-01', '2023-12-31', 500000.00, 1, 'In Progress');
INSERT INTO projects (title, description, start_date, end_date, budget, department_id, status) VALUES ('Talent Acquisition', 'Recruit new developers', '2023-02-01', '2023-11-30', 100000.00, 2, 'Planning');
INSERT INTO projects (title, description, start_date, end_date, budget, department_id, status) VALUES ('Global Launch', 'Marketing campaign for new product', '2023-03-15', '2023-09-15', 250000.00, 3, 'Active');
INSERT INTO projects (title, description, start_date, end_date, budget, department_id, status) VALUES ('Q3 Audit', 'Financial audit of all departments', '2023-07-01', '2023-09-30', 75000.00, 4, 'On Hold');
INSERT INTO projects (title, description, start_date, end_date, budget, department_id, status) VALUES ('Infrastructure Refresh', 'Update office network gear', '2023-05-01', '2023-12-01', 150000.00, 5, 'Active');

INSERT INTO project_tasks (project_id, title, description, priority, estimated_hours, assigned_to, status) VALUES (1, 'VPC Setup', 'Set up virtual private cloud', 1, 40, 1, 'In Progress');
INSERT INTO project_tasks (project_id, title, description, priority, estimated_hours, assigned_to, status) VALUES (1, 'Data Migration', 'Sync SQL databases', 2, 120, 1, 'Not Started');
INSERT INTO project_tasks (project_id, title, description, priority, estimated_hours, assigned_to, status) VALUES (2, 'Job Board Posting', 'Post jobs on LinkedIn', 3, 10, 2, 'Completed');
INSERT INTO project_tasks (project_id, title, description, priority, estimated_hours, assigned_to, status) VALUES (3, 'Ad Campaign', 'Design Facebook ads', 1, 80, 3, 'In Progress');
INSERT INTO project_tasks (project_id, title, description, priority, estimated_hours, assigned_to, status) VALUES (4, 'Record Gathering', 'Collect invoices', 2, 20, 4, 'Not Started');
INSERT INTO project_tasks (project_id, title, description, priority, estimated_hours, assigned_to, status) VALUES (5, 'Wiring', 'Install Cat6 cables', 3, 50, 5, 'In Progress');
INSERT INTO project_tasks (project_id, title, description, priority, estimated_hours, assigned_to, status) VALUES (1, 'Testing', 'Perform UAT', 1, 60, 1, 'Not Started');
INSERT INTO project_tasks (project_id, title, description, priority, estimated_hours, assigned_to, status) VALUES (2, 'Interviewing', 'Conduct technical interviews', 2, 40, 2, 'In Progress');
INSERT INTO project_tasks (project_id, title, description, priority, estimated_hours, assigned_to, status) VALUES (3, 'Copywriting', 'Draft press release', 3, 15, 3, 'Completed');
INSERT INTO project_tasks (project_id, title, description, priority, estimated_hours, assigned_to, status) VALUES (4, 'Bank Reconciliation', 'Review statements', 1, 30, 4, 'In Progress');

ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 1;
ALTER TABLE user_profiles ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN is_critical BOOLEAN DEFAULT FALSE;
ALTER TABLE project_logs ADD COLUMN transaction_id UUID DEFAULT gen_random_uuid();
ALTER TABLE departments ADD COLUMN budget_cap NUMERIC(18, 2);
ALTER TABLE project_members ADD COLUMN hours_logged INTEGER DEFAULT 0;
ALTER TABLE user_profiles ADD COLUMN manager_id INTEGER REFERENCES user_profiles(id);
ALTER TABLE project_tasks ADD COLUMN sub_task_count INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN project_lead_id INTEGER REFERENCES user_profiles(id);
ALTER TABLE departments ADD COLUMN region VARCHAR(100);