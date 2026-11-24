DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS project_metadata;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS department_staff;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS organization_logs;
DROP TABLE IF EXISTS employee_records;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS lead_developer_user;
CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    budget_limit NUMERIC(15, 2),
    location_code INT
);
CREATE TABLE employee_records (
    emp_id SERIAL PRIMARY KEY,
    full_name VARCHAR(255) NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    department_id INT REFERENCES departments(dept_id),
    base_salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE organization_logs (
    log_id SERIAL PRIMARY KEY,
    event_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    event_description TEXT,
    severity_level INT
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_title VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    department_id INT REFERENCES departments(dept_id)
);
CREATE TABLE project_metadata (
    meta_id SERIAL PRIMARY KEY,
    project_id INT UNIQUE REFERENCES projects(project_id),
    tags TEXT,
    priority_index INT,
    internal_notes TEXT
);
CREATE TABLE project_milestones (
    milestone_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    milestone_name VARCHAR(255),
    deadline DATE
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    milestone_id INT REFERENCES project_milestones(milestone_id),
    task_description TEXT,
    assigned_to INT REFERENCES employee_records(emp_id),
    estimated_hours INT
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INT REFERENCES project_tasks(task_id),
    comment_body TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    emp_id INT REFERENCES employee_records(emp_id),
    role_description VARCHAR(100)
);
CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER lead_developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_metadata TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_milestones TO project_manager_user;
GRANT SELECT ON employee_records TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO lead_developer_user;
GRANT SELECT, INSERT ON task_comments TO lead_developer_user;
GRANT SELECT ON projects TO lead_developer_user;
GRANT SELECT ON project_milestones TO lead_developer_user;
INSERT INTO departments (dept_name, budget_limit, location_code) VALUES ('Engineering', 500000.00, 101);
INSERT INTO departments (dept_name, budget_limit, location_code) VALUES ('Research', 250000.00, 102);
INSERT INTO departments (dept_name, budget_limit, location_code) VALUES ('Operations', 300000.00, 103);
INSERT INTO departments (dept_name, budget_limit, location_code) VALUES ('Human Resources', 150000.00, 104);
INSERT INTO departments (dept_name, budget_limit, location_code) VALUES ('Marketing', 200000.00, 105);
INSERT INTO employee_records (full_name, department_id, base_salary) VALUES ('Alice Smith', 1, 85000.00);
INSERT INTO employee_records (full_name, department_id, base_salary) VALUES ('Bob Jones', 1, 92000.00);
INSERT INTO employee_records (full_name, department_id, base_salary) VALUES ('Charlie Brown', 2, 78000.00);
INSERT INTO projects (project_title, start_date, end_date, department_id) VALUES ('Alpha Core', '2023-01-01', '2024-01-01', 1);
INSERT INTO projects (project_title, start_date, end_date, department_id) VALUES ('Beta Research', '2023-06-01', '2024-06-01', 2);
INSERT INTO project_metadata (project_id, tags, priority_index, internal_notes) VALUES (1, 'critical,high', 1, 'Main system migration');
INSERT INTO project_metadata (project_id, tags, priority_index, internal_notes) VALUES (2, 'experimental', 5, 'Requires lab equipment');
INSERT INTO project_milestones (project_id, milestone_name, deadline) VALUES (1, 'Phase 1 MVP', '2023-04-01');
INSERT INTO project_milestones (project_id, milestone_name, deadline) VALUES (1, 'Phase 2 Testing', '2023-08-01');
INSERT INTO project_tasks (milestone_id, task_description, assigned_to, estimated_hours) VALUES (1, 'Database schema design', 1, 40);
INSERT INTO project_tasks (milestone_id, task_description, assigned_to, estimated_hours) VALUES (1, 'API implementation', 2, 80);
INSERT INTO project_tasks (milestone_id, task_description, assigned_to, estimated_hours) VALUES (2, 'Frontend integration', 2, 60);
INSERT INTO task_comments (task_id, comment_body) VALUES (1, 'Initial schema looks good');
INSERT INTO task_comments (task_id, comment_body) VALUES (1, 'Needs more indexes for performance');
INSERT INTO project_assignments (project_id, emp_id, role_description) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_assignments (project_id, emp_id, role_description) VALUES (1, 2, 'Senior Developer');
INSERT INTO project_assignments (project_id, emp_id, role_description) VALUES (2, 3, 'Lead Researcher');
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE employee_records ADD COLUMN office_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN status_code INT;
ALTER TABLE project_tasks ADD COLUMN is_completed BOOLEAN DEFAULT FALSE;
ALTER TABLE organization_logs ADD COLUMN user_triggered VARCHAR(100);
ALTER TABLE task_comments ADD COLUMN author_id INT REFERENCES employee_records(emp_id);
INSERT INTO organization_logs (event_description, severity_level, user_triggered) VALUES ('Database initialized', 1, 'admin');
INSERT INTO organization_logs (event_description, severity_level, user_triggered) VALUES ('Tables created', 1, 'admin');
INSERT INTO organization_logs (event_description, severity_level, user_triggered) VALUES ('Initial data populated', 1, 'admin');
INSERT INTO organization_logs (event_description, severity_level, user_triggered) VALUES ('Schema modifications applied', 2, 'admin');
INSERT INTO organization_logs (event_description, severity_level, user_triggered) VALUES ('Permissions set for project manager', 1, 'admin');
INSERT INTO organization_logs (event_description, severity_level, user_triggered) VALUES ('Permissions set for lead developer', 1, 'admin');