DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;

CREATE ROLE manager_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255)
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE DEFAULT CURRENT_DATE,
    department_id INTEGER REFERENCES departments(department_id),
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(employee_id),
    priority INTEGER DEFAULT 1
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255),
    description TEXT,
    status VARCHAR(50),
    estimated_hours INTEGER,
    actual_hours INTEGER
);

CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description VARCHAR(255)
);

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON tasks TO analyst_user;
GRANT SELECT, INSERT ON task_comments TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;
GRANT manager_role TO analyst_user;

INSERT INTO departments (department_id, name, budget, location) VALUES (1, 'Engineering', 500000.00, 'New York');
INSERT INTO departments (department_id, name, budget, location) VALUES (2, 'Marketing', 250000.00, 'London');
INSERT INTO departments (department_id, name, budget, location) VALUES (3, 'HR', 100000.00, 'Berlin');
INSERT INTO departments (department_id, name, budget, location) VALUES (4, 'Sales', 300000.00, 'Tokyo');
INSERT INTO departments (department_id, name, budget, location) VALUES (5, 'Finance', 400000.00, 'Paris');

INSERT INTO employees (employee_id, first_name, last_name, email, department_id, salary) VALUES (101, 'John', 'Doe', 'john.doe@company.com', 1, 95000);
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, salary) VALUES (102, 'Jane', 'Smith', 'jane.smith@company.com', 1, 105000);
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, salary) VALUES (103, 'Bob', 'Brown', 'bob.brown@company.com', 2, 80000);
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, salary) VALUES (104, 'Alice', 'White', 'alice.white@company.com', 3, 75000);
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, salary) VALUES (105, 'Charlie', 'Davis', 'charlie.davis@company.com', 4, 85000);

INSERT INTO projects (project_id, project_name, start_date, manager_id) VALUES (1, 'Cloud Migration', '2023-01-01', 101);
INSERT INTO projects (project_id, project_name, start_date, manager_id) VALUES (2, 'Q1 Campaign', '2023-02-15', 103);
INSERT INTO projects (project_id, project_name, start_date, manager_id) VALUES (3, 'HR Portal', '2023-03-10', 104);

INSERT INTO tasks (task_id, project_id, title, status, estimated_hours) VALUES (1, 1, 'Setup Database', 'Completed', 40);
INSERT INTO tasks (task_id, project_id, title, status, estimated_hours) VALUES (2, 1, 'Refactor API', 'In Progress', 80);
INSERT INTO tasks (task_id, project_id, title, status, estimated_hours) VALUES (3, 2, 'Design Assets', 'Open', 20);
INSERT INTO tasks (task_id, project_id, title, status, estimated_hours) VALUES (4, 3, 'Draft Policy', 'Open', 10);
INSERT INTO tasks (task_id, project_id, title, status, estimated_hours) VALUES (5, 1, 'Fix Bugs', 'Open', 30);

INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_description) VALUES (1, 1, 101, 'Lead Architect');
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_description) VALUES (2, 1, 102, 'Senior Developer');
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_description) VALUES (3, 2, 103, 'Marketing Lead');
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_description) VALUES (4, 3, 104, 'HR Specialist');

INSERT INTO task_comments (comment_id, task_id, comment_text) VALUES (1, 1, 'Database successfully migrated');
INSERT INTO task_comments (comment_id, task_id, comment_text) VALUES (2, 2, 'API refactor started today');
INSERT INTO task_comments (comment_id, task_id, comment_text) VALUES (3, 3, 'Visuals are pending approval');
INSERT INTO task_comments (comment_id, task_id, comment_text) VALUES (4, 4, 'Policy draft is ready for review');
INSERT INTO task_comments (comment_id, task_id, comment_text) VALUES (5, 5, 'Will work on these next week');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN budget_limit NUMERIC(12, 2);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE tasks ADD COLUMN severity_level INTEGER;
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE projects ADD COLUMN project_type VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN author_id INTEGER;
ALTER TABLE departments ADD COLUMN head_manager_id INTEGER;
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE tasks ADD COLUMN due_date DATE;
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE tasks ADD COLUMN priority_rank INTEGER;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE employees ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE projects ADD COLUMN project_phase VARCHAR(50);
ALTER TABLE tasks ADD COLUMN tags VARCHAR(255);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE departments ADD COLUMN email_alias VARCHAR(255);
ALTER TABLE projects ADD COLUMN repository_url VARCHAR(500);
ALTER TABLE tasks ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN assigned_hours_limit INTEGER;
ALTER TABLE task_comments ADD COLUMN edited BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE departments ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN tags_list VARCHAR(255);
ALTER TABLE tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE employees ADD COLUMN profile_picture_url VARCHAR(500);
ALTER TABLE departments ADD COLUMN office_hours VARCHAR(100);
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(50);
ALTER TABLE tasks ADD COLUMN board_column VARCHAR(50);
ALTER TABLE employees ADD COLUMN job_title VARCHAR(255);
ALTER TABLE departments ADD COLUMN region VARCHAR(100);
ALTER TABLE projects ADD COLUMN business_value INTEGER;
ALTER TABLE tasks ADD COLUMN milestone_name VARCHAR(255);
ALTER TABLE employees ADD COLUMN skills TEXT;
ALTER TABLE departments ADD COLUMN slack_channel VARCHAR(100);
ALTER TABLE projects ADD COLUMN objective_description TEXT;
ALTER TABLE tasks ADD COLUMN effort_estimate_days NUMERIC(5, 2);
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE departments ADD COLUMN secretary_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN project_owner_email VARCHAR(255);
ALTER TABLE tasks ADD COLUMN blocker_notes TEXT;
ALTER TABLE employees ADD COLUMN vacation_days_remaining INTEGER;
ALTER TABLE departments ADD COLUMN building_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN stakeholder_list TEXT;
ALTER TABLE tasks ADD COLUMN completion_percentage INTEGER;
ALTER TABLE employees ADD COLUMN performance_score NUMERIC(3, 2)