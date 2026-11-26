DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS junior_developer;
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER junior_developer WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    salary INTEGER,
    hire_date DATE DEFAULT CURRENT_DATE
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(id),
    status VARCHAR(50)
);
CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role VARCHAR(50),
    PRIMARY KEY (project_id, employee_id)
);
CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name VARCHAR(255),
    priority INTEGER,
    assigned_to INTEGER REFERENCES employees(id),
    deadline TIMESTAMP WITH TIME ZONE
);
CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(id),
    employee_id INTEGER REFERENCES employees(id),
    hours_logged NUMERIC(5, 2),
    assignment_date DATE DEFAULT CURRENT_DATE
);
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO project_manager;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO junior_developer;
INSERT INTO departments (name, code, budget) VALUES ('Engineering', 'ENG', 500000.00);
INSERT INTO departments (name, code, budget) VALUES ('Marketing', 'MKT', 250000.00);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Alice', 'Smith', 'alice@example.com', 1, 95000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Bob', 'Jones', 'bob@example.com', 1, 85000);
INSERT INTO projects (title, start_date, end_date, status) VALUES ('Cloud Migration', '2024-01-01', '2024-12-31', 'active');
INSERT INTO project_tasks (project_id, task_name, priority, deadline) VALUES (1, 'Database Schema Design', 1, '2024-02-01 17:00:00+00');
INSERT INTO project_tasks (project_id, task_name, priority, deadline) VALUES (1, 'API Development', 2, '2024-03-01 17:00:00+00');
INSERT INTO project_tasks (project_id, task_name, priority, deadline) VALUES (1, 'Frontend Integration', 3, '2024-04-01 17:00:00+00');
INSERT INTO project_tasks (project_id, task_name, priority, deadline) VALUES (1, 'Testing Phase', 1, '2024-05-01 17:00:00+00');
INSERT INTO project_tasks (project_id, task_name, priority, deadline) VALUES (1, 'Security Audit', 1, '2024-06-01 17:00:00+00');
INSERT INTO project_tasks (project_id, task_name, priority, deadline) VALUES (1, 'User Documentation', 4, '2024-07-01 17:00:00+00');
INSERT INTO project_tasks (project_id, task_name, priority, deadline) VALUES (1, 'Performance Tuning', 2, '2024-08-01 17:00:00+00');
INSERT INTO project_tasks (project_id, task_name, priority, deadline) VALUES (1, 'Deployment', 1, '2024-09-01 17:00:00+00');
INSERT INTO project_tasks (project_id, task_name, priority, deadline) VALUES (1, 'Backlog Cleanup', 5, '2024-10-01 17:00:00+00');
INSERT INTO project_tasks (project_id, task_name, priority, deadline) VALUES (1, 'Training', 3, '2024-11-01 17:00:00+00');
INSERT INTO project_tasks (project_id, task_name, priority, deadline) VALUES (1, 'Final Review', 1, '2024-12-01 17:00:00+00');
INSERT INTO project_assignments (task_id, employee_id, hours_logged) VALUES (1, 1, 40.5);
INSERT INTO project_assignments (task_id, employee_id, hours_logged) VALUES (2, 2, 35.0);
INSERT INTO project_assignments (task_id, employee_id, hours_logged) VALUES (3, 1, 20.0);
INSERT INTO project_assignments (task_id, employee_id, hours_logged) VALUES (4, 2, 15.5);
INSERT INTO project_assignments (task_id, employee_id, hours_logged) VALUES (5, 1, 10.0);
INSERT INTO project_assignments (task_id, employee_id, hours_logged) VALUES (6, 2, 5.0);
INSERT INTO project_assignments (task_id, employee_id, hours_logged) VALUES (7, 1, 25.0);
INSERT INTO project_assignments (task_id, employee_id, hours_logged) VALUES (8, 2, 30.0);
INSERT INTO project_assignments (task_id, employee_id, hours_logged) VALUES (9, 1, 12.0);
INSERT INTO project_assignments (task_id, employee_id, hours_logged) VALUES (10, 2, 8.0);
INSERT INTO project_assignments (task_id, employee_id, hours_logged) VALUES (11, 1, 50.0);
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE departments ADD COLUMN location VARCHAR(200);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE employees ALTER COLUMN salary TYPE NUMERIC(18, 2);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE departments ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN approved BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'planned';
ALTER TABLE project_tasks ADD COLUMN created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE project_members ADD COLUMN joined_date DATE DEFAULT CURRENT_DATE;
ALTER TABLE project_tasks ALTER COLUMN priority SET DEFAULT 3;
ALTER TABLE project_assignments ADD COLUMN complexity_score INTEGER;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(18, 2);
ALTER TABLE employees ADD COLUMN job_title VARCHAR(100);
ALTER TABLE departments ADD COLUMN head_of_department INTEGER;
ALTER TABLE projects ADD COLUMN tags VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN tags VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN comments TEXT;
ALTER TABLE project_tasks ADD COLUMN parent_task_id INTEGER;
ALTER TABLE projects ADD COLUMN visibility VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE departments ADD COLUMN office_building VARCHAR(100);
ALTER TABLE projects ADD COLUMN risk_assessment VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN progress_percentage INTEGER;
ALTER TABLE project_assignments ADD COLUMN revision_number INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN meeting_link VARCHAR(500);
ALTER TABLE employees ADD COLUMN internal_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN region VARCHAR(100);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN blocker_task_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN auditor_id INTEGER;
ALTER TABLE projects ADD COLUMN objective TEXT;
ALTER TABLE employees ADD COLUMN work_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN cost_center VARCHAR(50);
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN peer_review_required BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN project_lead_id INTEGER;
ALTER TABLE employees ADD COLUMN skill_set TEXT;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE projects ADD COLUMN methodology VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN environment VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN session_id VARCHAR(100);
ALTER TABLE projects ADD COLUMN confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN profile_picture_url VARCHAR(500);
ALTER TABLE departments ADD COLUMN mission_statement TEXT;
ALTER TABLE projects ADD COLUMN last_updated TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN dependencies_resolved BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN status VARCHAR(50);