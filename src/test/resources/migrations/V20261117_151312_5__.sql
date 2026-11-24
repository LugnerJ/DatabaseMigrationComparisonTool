DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS analyst_user;
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget_allocation NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE DEFAULT CURRENT_DATE,
    active BOOLEAN DEFAULT TRUE
);
CREATE TABLE employee_profiles (
    profile_id INTEGER PRIMARY KEY,
    emp_id INTEGER UNIQUE REFERENCES employees(emp_id),
    bio TEXT,
    social_handle VARCHAR(100),
    emergency_contact VARCHAR(100),
    last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER DEFAULT 1,
    status_code VARCHAR(50)
);
CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date DATE,
    estimated_hours INTEGER
);
CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    comment_text TEXT,
    author_id INTEGER REFERENCES employees(emp_id),
    posted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(emp_id),
    role_description VARCHAR(255),
    is_lead BOOLEAN DEFAULT FALSE
);
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;
GRANT SELECT ON task_comments TO analyst_user;
INSERT INTO departments (dept_id, dept_name, office_location, budget_allocation) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_id, dept_name, office_location, budget_allocation) VALUES (2, 'Marketing', 'Building B', 250000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id) VALUES (101, 'Alice', 'Smith', 'alice.smith@corp.com', 1);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id) VALUES (102, 'Bob', 'Jones', 'bob.jones@corp.com', 1);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id) VALUES (103, 'Charlie', 'Brown', 'charlie.brown@corp.com', 2);
INSERT INTO projects (project_id, project_name, start_date, end_date, priority_level, status_code) VALUES (501, 'Cloud Migration', '2023-01-01', '2024-01-01', 5, 'IN_PROGRESS');
INSERT INTO projects (project_id, project_name, start_date, end_date, priority_level, status_code) VALUES (502, 'New Website', '2023-06-01', '2023-12-01', 3, 'PLANNED');
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, due_date, estimated_hours) VALUES (1001, 501, 'Setup AWS', 101, '2023-02-01', 40);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, due_date, estimated_hours) VALUES (1002, 501, 'Migrate DB', 102, '2023-03-01', 80);
INSERT INTO task_comments (comment_id, task_id, comment_text, author_id) VALUES (9001, 1001, 'Initial phase started', 101);
INSERT INTO task_comments (comment_id, task_id, comment_text, author_id) VALUES (9002, 1002, 'Waiting for credentials', 102);
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_description, is_lead) VALUES (8001, 501, 101, 'Architect', TRUE);
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_description, is_lead) VALUES (8002, 501, 102, 'Engineer', FALSE);
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_description, is_lead) VALUES (8003, 502, 103, 'Marketing Lead', TRUE);
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE employees RENAME TO staff_members;
ALTER TABLE staff_members RENAME TO employees;
ALTER TABLE employees ALTER COLUMN first_name SET NOT NULL;
ALTER TABLE departments ALTER COLUMN dept_name SET NOT NULL;
ALTER TABLE project_tasks ALTER COLUMN task_name SET NOT NULL;
COMMIT;