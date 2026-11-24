DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS report_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE,
    salary INTEGER,
    active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INTEGER,
    manager_id INTEGER REFERENCES employees(employee_id)
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255),
    description TEXT,
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    commenter_id INTEGER REFERENCES employees(employee_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER report_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON ALL TABLES IN SCHEMA public TO report_manager;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO data_analyst;

INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000.00, 'Building A');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 250000.00, 'Building B');
INSERT INTO departments (name, budget, location) VALUES ('HR', 100000.00, 'Building C');
INSERT INTO departments (name, budget, location) VALUES ('Sales', 300000.00, 'Building D');
INSERT INTO departments (name, budget, location) VALUES ('Support', 150000.00, 'Building E');

INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Alice', 'Smith', 'alice@company.com', 1, '2020-01-15', 90000);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Bob', 'Jones', 'bob@company.com', 1, '2021-03-22', 85000);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Charlie', 'Brown', 'charlie@company.com', 2, '2019-07-10', 75000);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Diana', 'Prince', 'diana@company.com', 3, '2022-05-05', 70000);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Evan', 'Wright', 'evan@company.com', 4, '2023-01-12', 65000);

INSERT INTO projects (project_name, start_date, end_date, status, priority, manager_id) VALUES ('Alpha', '2023-01-01', '2023-12-31', 'Active', 1, 1);
INSERT INTO projects (project_name, start_date, end_date, status, priority, manager_id) VALUES ('Beta', '2023-06-01', '2024-06-01', 'Planning', 2, 2);
INSERT INTO projects (project_name, start_date, end_date, status, priority, manager_id) VALUES ('Gamma', '2023-08-01', '2024-08-01', 'Suspended', 3, 3);
INSERT INTO projects (project_name, start_date, end_date, status, priority, manager_id) VALUES ('Delta', '2024-01-01', '2025-01-01', 'Proposed', 1, 4);
INSERT INTO projects (project_name, start_date, end_date, status, priority, manager_id) VALUES ('Epsilon', '2024-02-01', '2025-02-01', 'Proposed', 2, 5);

INSERT INTO tasks (project_id, title, description, assigned_to, due_date) VALUES (1, 'Setup DB', 'Initialize Postgres', 1, '2023-02-01');
INSERT INTO tasks (project_id, title, description, assigned_to, due_date) VALUES (1, 'API Design', 'Define endpoints', 2, '2023-03-01');
INSERT INTO tasks (project_id, title, description, assigned_to, due_date) VALUES (2, 'Market Research', 'Analyze competitors', 3, '2023-07-01');
INSERT INTO tasks (project_id, title, description, assigned_to, due_date) VALUES (3, 'Policy Review', 'Audit current HR policies', 4, '2023-09-01');
INSERT INTO tasks (project_id, title, description, assigned_to, due_date) VALUES (4, 'Lead Gen', 'Cold calling strategy', 5, '2024-02-15');

INSERT INTO task_comments (task_id, commenter_id, comment_text) VALUES (1, 1, 'Initial phase completed.');
INSERT INTO task_comments (task_id, commenter_id, comment_text) VALUES (1, 2, 'Working on the schema migrations.');
INSERT INTO task_comments (task_id, commenter_id, comment_text) VALUES (2, 2, 'API specs are ready for review.');
INSERT INTO task_comments (task_id, commenter_id, comment_text) VALUES (3, 3, 'Found significant findings.');
INSERT INTO task_comments (task_id, commenter_id, comment_text) VALUES (4, 4, 'HR audit started.');

INSERT INTO project_assignments (project_id, employee_id, role) VALUES (1, 1, 'Lead');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (1, 2, 'Developer');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (2, 3, 'Lead');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (3, 4, 'Coordinator');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (4, 5, 'Sales Exec');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN office_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN parking_spot VARCHAR(20);
ALTER TABLE employees ADD COLUMN skill_level INTEGER;
ALTER TABLE employees ADD COLUMN clearance_level INTEGER;
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(50);
ALTER TABLE employees ADD COLUMN remote_work_status BOOLEAN;
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;

ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN actual_spend NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN risk_factor INTEGER;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN;
ALTER TABLE projects ADD COLUMN target_market VARCHAR(255);
ALTER TABLE projects ADD COLUMN technology_stack VARCHAR(500);
ALTER TABLE projects ADD COLUMN hardware_requirements VARCHAR(500);
ALTER TABLE projects ADD COLUMN documentation_url VARCHAR(1024);
ALTER TABLE projects ADD COLUMN repository_url VARCHAR(1024);

ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE tasks ADD COLUMN blocker_reason TEXT;
ALTER TABLE tasks ADD COLUMN is_blocked BOOLEAN;
ALTER TABLE tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE tasks ADD COLUMN testing_status VARCHAR(50);
ALTER TABLE tasks ADD COLUMN code_review_url VARCHAR(1024);
ALTER TABLE tasks ADD COLUMN qa_approved BOOLEAN;
ALTER TABLE tasks ADD COLUMN deployment_environment VARCHAR(50);

ALTER TABLE departments ADD COLUMN internal_phone_extension VARCHAR(10);
ALTER TABLE departments ADD COLUMN cost_center_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN head_of_department INTEGER;
ALTER TABLE departments ADD COLUMN primary_it_contact INTEGER;
ALTER TABLE departments ADD COLUMN working_hours_start TIME;
ALTER TABLE departments ADD COLUMN working_hours_end TIME;
ALTER TABLE departments ADD COLUMN maintenance_day VARCHAR(20);
ALTER TABLE departments ADD COLUMN printer_ip_address VARCHAR(45);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE departments ADD COLUMN requires_badge_access BOOLEAN;