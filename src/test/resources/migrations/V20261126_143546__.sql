DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget_allocation NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INT REFERENCES departments(department_id),
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INT,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_code VARCHAR(50) UNIQUE NOT NULL,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE NOT NULL,
    estimated_end_date DATE,
    project_priority INT DEFAULT 1,
    status_code VARCHAR(20) DEFAULT 'PLANNING'
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INT REFERENCES employees(employee_id),
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    severity_level INT
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INT REFERENCES tasks(task_id),
    author_name VARCHAR(100),
    comment_body TEXT,
    created_on TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    employee_id INT REFERENCES employees(employee_id),
    role_description VARCHAR(100),
    hours_allocated INT DEFAULT 0
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO developer_user;
GRANT SELECT, INSERT, UPDATE ON task_comments TO developer_user;

INSERT INTO departments (department_name, office_location, budget_allocation) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (department_name, office_location, budget_allocation) VALUES ('Marketing', 'Building B', 200000.00);
INSERT INTO departments (department_name, office_location, budget_allocation) VALUES ('Human Resources', 'Building C', 100000.00);
INSERT INTO departments (department_name, office_location, budget_allocation) VALUES ('Finance', 'Building D', 150000.00);
INSERT INTO departments (department_name, office_location, budget_allocation) VALUES ('Operations', 'Building E', 300000.00);

INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Alice', 'Smith', 'alice@company.com', 1, 95000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Bob', 'Johnson', 'bob@company.com', 1, 88000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Charlie', 'Davis', 'charlie@company.com', 2, 72000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Diana', 'Evans', 'diana@company.com', 3, 65000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Evan', 'Foster', 'evan@company.com', 4, 82000);

INSERT INTO projects (project_code, project_name, start_date, project_priority) VALUES ('PROJ-001', 'Cloud Migration', '2023-01-01', 5);
INSERT INTO projects (project_code, project_name, start_date, project_priority) VALUES ('PROJ-002', 'Mobile App', '2023-02-15', 4);
INSERT INTO projects (project_code, project_name, start_date, project_priority) VALUES ('PROJ-003', 'Security Audit', '2023-03-10', 5);
INSERT INTO projects (project_code, project_name, start_date, project_priority) VALUES ('PROJ-004', 'HR Portal', '2023-04-20', 2);
INSERT INTO projects (project_code, project_name, start_date, project_priority) VALUES ('PROJ-005', 'Data Cleanup', '2023-05-05', 3);

INSERT INTO tasks (project_id, task_description, assigned_to, severity_level) VALUES (1, 'Setup cloud infra', 1, 10);
INSERT INTO tasks (project_id, task_description, assigned_to, severity_level) VALUES (1, 'Migrate database', 2, 9);
INSERT INTO tasks (project_id, task_description, assigned_to, severity_level) VALUES (2, 'Design UI', 3, 5);
INSERT INTO tasks (project_id, task_description, assigned_to, severity_level) VALUES (3, 'Code review', 1, 8);
INSERT INTO tasks (project_id, task_description, assigned_to, severity_level) VALUES (4, 'Form validation', 4, 3);

INSERT INTO task_comments (task_id, author_name, comment_body) VALUES (1, 'System', 'Infrastructure initialized');
INSERT INTO task_comments (task_id, author_name, comment_body) VALUES (2, 'System', 'Data migration in progress');
INSERT INTO task_comments (task_id, author_name, comment_body) VALUES (3, 'Lead Dev', 'UI looks good');
INSERT INTO task_comments (task_id, author_name, comment_body) VALUES (4, 'Lead Dev', 'Audit started');
INSERT INTO task_comments (task_id, author_name, comment_body) VALUES (5, 'HR User', 'Validation is failing');

INSERT INTO project_assignments (project_id, employee_id, role_description, hours_allocated) VALUES (1, 1, 'Lead Architect', 40);
INSERT INTO project_assignments (project_id, employee_id, role_description, hours_allocated) VALUES (1, 2, 'DB Admin', 30);
INSERT INTO project_assignments (project_id, employee_id, role_description, hours_allocated) VALUES (2, 3, 'Designer', 20);
INSERT INTO project_assignments (project_id, employee_id, role_description, hours_allocated) VALUES (3, 1, 'Reviewer', 10);
INSERT INTO project_assignments (project_id, employee_id, role_description, hours_allocated) VALUES (4, 4, 'HR Liaison', 15);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN personal_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(200);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN vaccination_status BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN internal_notes TEXT;
ALTER TABLE projects ADD COLUMN budget_estimate INT;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN risk_score INT;
ALTER TABLE projects ADD COLUMN stakeholder_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN department_head_id INT;
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN internal_code CHAR(5);
ALTER TABLE departments ADD COLUMN reporting_line VARCHAR(100);
ALTER TABLE departments ADD COLUMN flex_hours_available BOOLEAN DEFAULT TRUE;
ALTER TABLE tasks ADD COLUMN complexity_score INT;
ALTER TABLE tasks ADD COLUMN time_spent_minutes INT;
ALTER TABLE tasks ADD COLUMN verification_required BOOLEAN DEFAULT TRUE;
ALTER TABLE tasks ADD COLUMN sub_task_count INT;
ALTER TABLE tasks ADD COLUMN blocker_task_id INT;
ALTER TABLE task_comments ADD COLUMN is_pinned BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN reaction_count INT;
ALTER TABLE task_comments ADD COLUMN is_internal_note BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN related_url VARCHAR(500);
ALTER TABLE task_comments ADD COLUMN attachment_path VARCHAR(500);
ALTER TABLE project_assignments ADD COLUMN is_lead BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN bonus_eligibility BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN start_assignment DATE;
ALTER TABLE project_assignments ADD COLUMN end_assignment DATE;
ALTER TABLE project_assignments ADD COLUMN cost_center_id INT;