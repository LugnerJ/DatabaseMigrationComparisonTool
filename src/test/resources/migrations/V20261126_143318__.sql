DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary NUMERIC(12, 2)
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    manager_id INTEGER REFERENCES employees(emp_id)
);
CREATE TABLE project_milestones (
    milestone_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    milestone_name VARCHAR(255),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255),
    description TEXT,
    assigned_to INTEGER REFERENCES employees(emp_id),
    priority INTEGER,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    author_id INTEGER REFERENCES employees(emp_id),
    comment_text TEXT,
    posted_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_name VARCHAR(100),
    hours_allocated INTEGER
);
INSERT INTO departments (dept_id, name, budget, location) VALUES (1, 'Engineering', 500000.00, 'Building A');
INSERT INTO departments (dept_id, name, budget, location) VALUES (2, 'Design', 250000.00, 'Building B');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (101, 'Alice', 'Smith', 'alice@company.com', 1, '2020-01-15', 85000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (102, 'Bob', 'Jones', 'bob@company.com', 1, '2021-03-22', 72000.00);
INSERT INTO projects (project_id, project_name, start_date, end_date, status, manager_id) VALUES (1, 'Alpha', '2023-01-01', '2023-12-31', 'Active', 101);
INSERT INTO project_tasks (task_id, project_id, title, description, assigned_to, priority) VALUES (1, 1, 'Initial Setup', 'Initialize the database schema', 102, 1);
INSERT INTO task_comments (comment_id, task_id, author_id, comment_text) VALUES (1, 1, 101, 'Looks good, proceed.');
GRANT SELECT ON ALL TABLES IN SCHEMA public TO developer_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO developer_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO developer_user;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO project_manager;
GRANT USAGE ON SCHEMA public TO developer_user;
GRANT USAGE ON SCHEMA public TO project_manager;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN priority_score INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN complexity_level INTEGER;
ALTER TABLE departments ADD COLUMN head_of_department INTEGER REFERENCES employees(emp_id);
ALTER TABLE departments ADD COLUMN region_code VARCHAR(5);
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE project_assignments ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN last_edited TIMESTAMP WITH TIME ZONE;
ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 0;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'Pending';
ALTER TABLE project_milestones ALTER COLUMN is_completed SET DEFAULT FALSE;
ALTER TABLE project_tasks ALTER COLUMN priority SET DEFAULT 3;
INSERT INTO departments (dept_id, name, budget, location) VALUES (3, 'HR', 100000.00, 'Building C');
INSERT INTO departments (dept_id, name, budget, location) VALUES (4, 'Sales', 300000.00, 'Building D');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', 3, '2019-06-01', 60000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (104, 'Diana', 'Prince', 'diana@company.com', 4, '2022-09-10', 95000.00);
INSERT INTO projects (project_id, project_name, start_date, end_date, status, manager_id) VALUES (2, 'Beta', '2023-06-01', '2024-06-01', 'Planning', 103);
INSERT INTO project_milestones (milestone_id, project_id, milestone_name, due_date) VALUES (1, 1, 'Phase 1 Completion', '2023-06-30');
INSERT INTO project_milestones (milestone_id, project_id, milestone_name, due_date) VALUES (2, 2, 'Design Review', '2023-08-15');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_name, hours_allocated) VALUES (1, 1, 102, 'Developer', 160);
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_name, hours_allocated) VALUES (2, 2, 104, 'Manager', 80);
INSERT INTO task_comments (comment_id, task_id, author_id, comment_text) VALUES (2, 1, 102, 'Task almost finished');
INSERT INTO task_comments (comment_id, task_id, author_id, comment_text) VALUES (3, 1, 101, 'Approved');
REVOKE ALL PRIVILEGES ON TABLE departments FROM developer_user;
REVOKE ALL PRIVILEGES ON TABLE employees FROM developer_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON task_comments TO project_manager;
INSERT INTO departments (dept_id, name, budget, location) VALUES (5, 'Support', 150000.00, 'Building E');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (105, 'Eve', 'White', 'eve@company.com', 5, '2023-01-10', 55000.00);
INSERT INTO projects (project_id, project_name, start_date, end_date, status, manager_id) VALUES (3, 'Gamma', '2024-01-01', '2024-12-31', 'Planning', 105);