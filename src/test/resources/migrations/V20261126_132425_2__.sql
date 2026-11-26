DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary NUMERIC(12, 2),
    dept_id INTEGER REFERENCES departments(department_id),
    active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(20) DEFAULT 'planned',
    manager_id INTEGER REFERENCES employees(employee_id)
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    priority INTEGER,
    due_date TIMESTAMP
);

CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES employees(employee_id),
    comment_text TEXT,
    posted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE ROLE manager_role;
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_role;
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000.00, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (2, 'Marketing', 'Building B', 250000.00, CURRENT_TIMESTAMP);
INSERT INTO employees VALUES (101, 'John', 'Doe', 'john.doe@example.com', '2020-01-15', 85000.00, 1, TRUE);
INSERT INTO employees VALUES (102, 'Jane', 'Smith', 'jane.smith@example.com', '2021-03-22', 92000.00, 1, TRUE);
INSERT INTO projects VALUES (50, 'Cloud Migration', '2023-06-01', '2024-06-01', 'active', 101);
INSERT INTO tasks VALUES (1001, 50, 'Setup Environment', 'Prepare dev clusters', 1, '2023-07-01 17:00:00');
INSERT INTO tasks VALUES (1002, 50, 'Migrate DB', 'Move production data', 2, '2023-08-01 17:00:00');
INSERT INTO task_comments VALUES (5001, 1001, 102, 'Environment configured successfully.', CURRENT_TIMESTAMP);
INSERT INTO project_assignments VALUES (9001, 50, 102, 'Lead Developer', CURRENT_TIMESTAMP);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE projects ADD COLUMN cost_estimate NUMERIC(15, 2);
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN performance_rating INTEGER;
ALTER TABLE employees ADD COLUMN years_of_service INTEGER;
ALTER TABLE employees ADD COLUMN certification_status BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN phase_name VARCHAR(50);
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN budget_currency VARCHAR(3);
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE tasks ADD COLUMN reviewer_id INTEGER;
ALTER TABLE tasks ADD COLUMN blocker_status BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN visibility_level VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN edit_count INTEGER DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN allocation_percentage INTEGER;
ALTER TABLE project_assignments ADD COLUMN is_remote BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN reporting_manager_id INTEGER;

INSERT INTO departments (department_id, name, location, budget, created_at, manager_name, floor_number) VALUES (3, 'HR', 'Building C', 100000.00, CURRENT_TIMESTAMP, 'Alice Brown', 1);
INSERT INTO departments (department_id, name, location, budget, created_at, manager_name, floor_number) VALUES (4, 'Sales', 'Building D', 300000.00, CURRENT_TIMESTAMP, 'Bob White', 2);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, dept_id, active, phone_number, performance_rating) VALUES (103, 'Charlie', 'Davis', 'charlie.d@example.com', '2022-05-10', 70000.00, 3, TRUE, '555-0101', 5);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, dept_id, active, phone_number, performance_rating) VALUES (104, 'Diana', 'Evans', 'diana.e@example.com', '2021-11-20', 75000.00, 4, TRUE, '555-0102', 4);
INSERT INTO projects (project_id, project_name, start_date, status, manager_id, cost_estimate, phase_name) VALUES (51, 'Q4 Sales Growth', '2023-10-01', 'active', 104, 50000.00, 'Initiation');
INSERT INTO tasks (task_id, project_id, title, description, priority, estimated_hours, complexity_score) VALUES (1003, 51, 'Market Research', 'Analyze competitor data', 1, 40, 3);
INSERT INTO tasks (task_id, project_id, title, description, priority, estimated_hours, complexity_score) VALUES (1004, 51, 'Client Outreach', 'Contact legacy clients', 2, 80, 4);
INSERT INTO task_comments (comment_id, task_id, author_id, comment_text, visibility_level) VALUES (5002, 1003, 104, 'Initial research started.', 'public');
INSERT INTO task_comments (comment_id, task_id, author_id, comment_text, visibility_level) VALUES (5003, 1004, 104, 'Outreach list prepared.', 'team');
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_description, allocation_percentage, is_remote) VALUES (9002, 51, 104, 'Project Lead', 100, FALSE);
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_description, allocation_percentage, is_remote) VALUES (9003, 51, 103, 'HR Support', 20, TRUE);