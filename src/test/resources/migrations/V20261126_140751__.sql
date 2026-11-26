DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS roles;
DROP USER IF EXISTS manager_user;
DROP USER IF EXISTS analyst_user;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE,
    salary NUMERIC(12, 2),
    is_manager BOOLEAN DEFAULT FALSE
);

CREATE TABLE roles (
    role_id INTEGER PRIMARY KEY,
    role_name VARCHAR(50),
    access_level INTEGER
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200),
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(employee_id),
    status VARCHAR(20)
);

CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    assigned_role_id INTEGER REFERENCES roles(role_id),
    join_date DATE
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(250),
    priority INTEGER,
    deadline TIMESTAMP,
    assigned_to INTEGER REFERENCES employees(employee_id)
);

CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    comment_text TEXT,
    author_id INTEGER REFERENCES employees(employee_id),
    posted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    department_id INTEGER REFERENCES departments(department_id),
    allocation_percentage NUMERIC(5, 2),
    notes TEXT
);

CREATE USER manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO manager_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_user;

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 5000000.00, CURRENT_TIMESTAMP, TRUE);
INSERT INTO departments VALUES (2, 'Marketing', 'Building B', 2000000.00, CURRENT_TIMESTAMP, TRUE);
INSERT INTO departments VALUES (3, 'Human Resources', 'Building C', 1000000.00, CURRENT_TIMESTAMP, TRUE);
INSERT INTO departments VALUES (4, 'Sales', 'Building D', 3000000.00, CURRENT_TIMESTAMP, TRUE);
INSERT INTO departments VALUES (5, 'Operations', 'Building E', 4000000.00, CURRENT_TIMESTAMP, TRUE);

INSERT INTO employees VALUES (101, 'Alice', 'Smith', 'alice@example.com', 1, '2020-01-01', 95000.00, TRUE);
INSERT INTO employees VALUES (102, 'Bob', 'Jones', 'bob@example.com', 1, '2021-06-15', 80000.00, FALSE);
INSERT INTO employees VALUES (103, 'Charlie', 'Brown', 'charlie@example.com', 2, '2022-03-10', 75000.00, FALSE);
INSERT INTO employees VALUES (104, 'Diana', 'Prince', 'diana@example.com', 4, '2019-11-20', 85000.00, TRUE);
INSERT INTO employees VALUES (105, 'Edward', 'Norton', 'edward@example.com', 5, '2023-01-05', 70000.00, FALSE);

INSERT INTO roles VALUES (1, 'Lead Developer', 10);
INSERT INTO roles VALUES (2, 'Support Engineer', 5);
INSERT INTO roles VALUES (3, 'Account Manager', 8);
INSERT INTO roles VALUES (4, 'Project Analyst', 4);
INSERT INTO roles VALUES (5, 'Department Head', 15);

INSERT INTO projects VALUES (1001, 'Cloud Migration', '2024-01-01', '2024-12-31', 101, 'Active');
INSERT INTO projects VALUES (1002, 'Brand Refresh', '2024-02-01', '2024-06-30', 104, 'Planning');
INSERT INTO projects VALUES (1003, 'Automation', '2024-03-01', '2024-09-01', 101, 'Active');

INSERT INTO project_members VALUES (1, 1001, 101, 1, '2024-01-01');
INSERT INTO project_members VALUES (2, 1001, 102, 2, '2024-01-05');
INSERT INTO project_members VALUES (3, 1002, 103, 4, '2024-02-10');
INSERT INTO project_members VALUES (4, 1003, 102, 1, '2024-03-15');
INSERT INTO project_members VALUES (5, 1003, 105, 2, '2024-03-16');

INSERT INTO project_tasks VALUES (5001, 1001, 'Define Architecture', 1, '2024-02-01 17:00:00', 101);
INSERT INTO project_tasks VALUES (5002, 1001, 'Setup CI/CD', 2, '2024-03-01 17:00:00', 102);
INSERT INTO project_tasks VALUES (5003, 1002, 'Design Logo', 1, '2024-04-01 17:00:00', 103);
INSERT INTO project_tasks VALUES (5004, 1003, 'Write Scripts', 3, '2024-05-01 17:00:00', 105);
INSERT INTO project_tasks VALUES (5005, 1001, 'Test Migration', 1, '2024-06-01 17:00:00', 102);

INSERT INTO task_comments VALUES (1, 5001, 'Initial phase completed.', 101, CURRENT_TIMESTAMP);
INSERT INTO task_comments VALUES (2, 5002, 'CI/CD pipeline is running.', 102, CURRENT_TIMESTAMP);
INSERT INTO task_comments VALUES (3, 5003, 'Drafts submitted to management.', 103, CURRENT_TIMESTAMP);
INSERT INTO task_comments VALUES (4, 5004, 'Scripting in progress.', 105, CURRENT_TIMESTAMP);
INSERT INTO task_comments VALUES (5, 5005, 'Found minor bugs during tests.', 102, CURRENT_TIMESTAMP);

INSERT INTO project_assignments VALUES (10, 1001, 1, 50.00, 'Main project');
INSERT INTO project_assignments VALUES (11, 1002, 2, 100.00, 'Marketing priority');
INSERT INTO project_assignments VALUES (12, 1003, 1, 25.00, 'Secondary project');
INSERT INTO project_assignments VALUES (13, 1001, 5, 25.00, 'Support from operations');
INSERT INTO project_assignments VALUES (14, 1002, 4, 10.00, 'Sales sync');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE projects ADD COLUMN budget_approved BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN tax_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE roles ADD COLUMN description VARCHAR(255);
ALTER TABLE employees ADD COLUMN active_status VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN phase_name VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN hours_logged NUMERIC(10, 2);
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER;

UPDATE employees SET middle_name = 'J' WHERE employee_id = 101;
UPDATE projects SET budget_approved = TRUE WHERE project_id = 1001;
UPDATE departments SET tax_code = 'TAX-123' WHERE department_id = 1;
UPDATE project_tasks SET estimated_hours = 40 WHERE task_id = 5001;
UPDATE roles SET description = 'Main developer lead' WHERE role_id = 1;
UPDATE employees SET active_status = 'Active' WHERE employee_id = 101;
UPDATE project_assignments SET phase_name = 'Phase 1' WHERE assignment_id = 10;
UPDATE task_comments SET is_flagged = FALSE WHERE comment_id = 1;
UPDATE project_members SET hours_logged = 120.50 WHERE member_id = 1;
UPDATE departments SET parent_department_id = NULL WHERE department_id = 1;

VACUUM ANALYZE;