DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location_code INT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    department_id INT,
    is_active BOOLEAN DEFAULT TRUE,
    hire_date DATE
);

CREATE TABLE employee_profiles (
    employee_id INT PRIMARY KEY,
    biography TEXT,
    skills TEXT[],
    years_experience INT,
    emergency_contact VARCHAR(255)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    deadline DATE,
    status VARCHAR(50),
    priority_level INT
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INT,
    title VARCHAR(255),
    description TEXT,
    assigned_to INT,
    estimated_hours INT,
    actual_hours INT,
    completion_percentage INT
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INT,
    comment_body TEXT,
    author_id INT,
    posted_at TIMESTAMP
);

CREATE TABLE project_assignments (
    project_id INT,
    employee_id INT,
    role_description TEXT,
    assignment_date DATE
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT ON task_comments TO project_manager;
GRANT SELECT ON project_assignments TO project_manager;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;
GRANT SELECT ON project_assignments TO developer_user;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN salary_level INT;
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN priority VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN manager_id INT;
ALTER TABLE departments ADD COLUMN department_code VARCHAR(20);
ALTER TABLE employee_profiles ADD COLUMN linkedin_url VARCHAR(500);
ALTER TABLE employee_profiles ADD COLUMN internal_rank INT;
ALTER TABLE task_comments ADD COLUMN is_read BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN visibility_scope VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN is_lead BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN hours_allocated INT;

CREATE INDEX idx_emp_dept ON employees(department_id);
CREATE INDEX idx_proj_status ON projects(status);
CREATE INDEX idx_task_assignee ON project_tasks(assigned_to);
CREATE INDEX idx_comment_task ON task_comments(task_id);
CREATE INDEX idx_dept_code ON departments(department_code);
CREATE INDEX idx_emp_email ON employees(email);
CREATE INDEX idx_proj_deadline ON projects(deadline);
CREATE INDEX idx_task_project ON project_tasks(project_id);
CREATE INDEX idx_profile_exp ON employee_profiles(years_experience);
CREATE INDEX idx_assignment_emp ON project_assignments(employee_id);

INSERT INTO departments (name, budget, location_code, department_code) VALUES ('Engineering', 500000.00, 101, 'ENG-01');
INSERT INTO departments (name, budget, location_code, department_code) VALUES ('Marketing', 250000.00, 102, 'MKT-01');

INSERT INTO employees (first_name, last_name, email, department_id, salary_level) VALUES ('John', 'Doe', 'john.doe@corp.com', 1, 5);
INSERT INTO employees (first_name, last_name, email, department_id, salary_level) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 2, 4);

INSERT INTO projects (project_name, status, priority_level, category) VALUES ('Migration Alpha', 'Active', 1, 'Infrastructure');
INSERT INTO projects (project_name, status, priority_level, category) VALUES ('Market Research', 'Planning', 2, 'Consulting');

INSERT INTO project_tasks (project_id, title, description, assigned_to, estimated_hours, priority) VALUES (1, 'Schema Setup', 'Initialize DB', 1, 20, 'High');
INSERT INTO project_tasks (project_id, title, description, assigned_to, estimated_hours, priority) VALUES (2, 'Gather Data', 'Perform surveys', 2, 40, 'Medium');

INSERT INTO task_comments (task_id, comment_body, author_id, visibility_scope) VALUES (1, 'Starting now', 1, 'Internal');
INSERT INTO task_comments (task_id, comment_body, author_id, visibility_scope) VALUES (2, 'Needs clarification', 2, 'Public');

INSERT INTO project_assignments (project_id, employee_id, role_description, is_lead) VALUES (1, 1, 'Lead Architect', TRUE);
INSERT INTO project_assignments (project_id, employee_id, role_description, is_lead) VALUES (2, 2, 'Analyst', FALSE);