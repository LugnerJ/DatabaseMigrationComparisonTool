DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS service_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location_code INT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    department_id INT REFERENCES departments(department_id),
    hire_date DATE,
    salary INT,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    manager_id INT REFERENCES employees(employee_id),
    status VARCHAR(50)
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_description TEXT,
    priority INT,
    estimated_hours INT,
    assigned_to INT REFERENCES employees(employee_id),
    deadline TIMESTAMP
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INT REFERENCES tasks(task_id),
    author_id INT REFERENCES employees(employee_id),
    comment_text TEXT,
    comment_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    employee_id INT REFERENCES employees(employee_id),
    role_description VARCHAR(255),
    assigned_date DATE
);

CREATE USER service_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO service_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO service_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO service_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO service_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO service_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO service_manager;

GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON tasks TO data_analyst;
GRANT SELECT ON task_comments TO data_analyst;
GRANT SELECT ON project_assignments TO data_analyst;

INSERT INTO departments (department_name, budget, location_code) VALUES ('Engineering', 500000.00, 101);
INSERT INTO departments (department_name, budget, location_code) VALUES ('Human Resources', 150000.00, 102);
INSERT INTO departments (department_name, budget, location_code) VALUES ('Marketing', 250000.00, 103);
INSERT INTO departments (department_name, budget, location_code) VALUES ('Finance', 300000.00, 104);
INSERT INTO departments (department_name, budget, location_code) VALUES ('Operations', 400000.00, 105);

INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('John', 'Doe', 'jdoe@corp.com', 1, '2020-01-15', 85000);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Jane', 'Smith', 'jsmith@corp.com', 1, '2021-03-22', 92000);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Alice', 'Brown', 'abrown@corp.com', 2, '2019-07-10', 60000);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Bob', 'White', 'bwhite@corp.com', 3, '2022-05-18', 70000);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Charlie', 'Black', 'cblack@corp.com', 4, '2018-11-02', 95000);

INSERT INTO projects (project_name, start_date, manager_id, status) VALUES ('Cloud Migration', '2023-01-01', 1, 'In Progress');
INSERT INTO projects (project_name, start_date, manager_id, status) VALUES ('HR Portal', '2023-02-15', 3, 'Planning');
INSERT INTO projects (project_name, start_date, manager_id, status) VALUES ('Marketing Campaign', '2023-03-01', 4, 'Active');

INSERT INTO tasks (project_id, task_description, priority, estimated_hours, assigned_to) VALUES (1, 'Setup DB', 1, 20, 1);
INSERT INTO tasks (project_id, task_description, priority, estimated_hours, assigned_to) VALUES (1, 'Refactor API', 2, 40, 2);
INSERT INTO tasks (project_id, task_description, priority, estimated_hours, assigned_to) VALUES (2, 'Design UI', 1, 30, 3);

INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'Database initialization complete.');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (2, 2, 'Starting refactor of core modules.');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (3, 3, 'User interface wireframes finalized.');

INSERT INTO project_assignments (project_id, employee_id, role_description, assigned_date) VALUES (1, 1, 'Lead Architect', '2023-01-01');
INSERT INTO project_assignments (project_id, employee_id, role_description, assigned_date) VALUES (1, 2, 'Developer', '2023-01-01');
INSERT INTO project_assignments (project_id, employee_id, role_description, assigned_date) VALUES (2, 3, 'HR Coordinator', '2023-02-15');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN years_experience INT;
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(50);
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE employees ADD COLUMN cubicle_number VARCHAR(10);
ALTER TABLE employees ADD COLUMN parking_spot VARCHAR(10);
ALTER TABLE employees ADD COLUMN computer_asset_tag VARCHAR(50);
ALTER TABLE employees ADD COLUMN access_level INT;

ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN project_lead_notes TEXT;
ALTER TABLE projects ADD COLUMN completion_percentage INT;
ALTER TABLE projects ADD COLUMN risk_assessment_score INT;
ALTER TABLE projects ADD COLUMN storage_bucket_path VARCHAR(500);
ALTER TABLE projects ADD COLUMN auto_archive_date DATE;
ALTER TABLE projects ADD COLUMN qas_signoff_required BOOLEAN DEFAULT TRUE;

ALTER TABLE tasks ADD COLUMN bug_ticket_ref VARCHAR(100);
ALTER TABLE tasks ADD COLUMN dependency_task_id INT;
ALTER TABLE tasks ADD COLUMN effort_actual INT;
ALTER TABLE tasks ADD COLUMN quality_gate_status VARCHAR(20);
ALTER TABLE tasks ADD COLUMN reviewer_id INT;
ALTER TABLE tasks ADD COLUMN test_coverage_pct INT;
ALTER TABLE tasks ADD COLUMN environment_tag VARCHAR(50);
ALTER TABLE tasks ADD COLUMN log_retention_days INT;
ALTER TABLE tasks ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE tasks ADD COLUMN billing_code VARCHAR(50);

ALTER TABLE departments ADD COLUMN department_head_id INT;
ALTER TABLE departments ADD COLUMN is_cost_center BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN parent_department_id INT;
ALTER TABLE departments ADD COLUMN region_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN mailing_address TEXT;
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN external_partner_key VARCHAR(100);
ALTER TABLE departments ADD COLUMN internal_wiki_link VARCHAR(500);
ALTER TABLE departments ADD COLUMN vacation_approval_limit INT;
ALTER TABLE departments ADD COLUMN fiscal_year_start DATE;