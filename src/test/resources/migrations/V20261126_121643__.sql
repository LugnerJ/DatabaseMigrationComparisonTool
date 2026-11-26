DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS intern_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2)
);

CREATE TABLE projects (
    proj_id INTEGER PRIMARY KEY,
    proj_name VARCHAR(100),
    start_date DATE,
    end_date DATE,
    status VARCHAR(20)
);

CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    proj_id INTEGER REFERENCES projects(proj_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_assigned VARCHAR(50)
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    proj_id INTEGER REFERENCES projects(proj_id),
    title VARCHAR(200),
    description TEXT,
    priority INTEGER,
    due_date TIMESTAMP
);

CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    author VARCHAR(100),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    task_id INTEGER REFERENCES project_tasks(task_id),
    assigned_date DATE
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE USER intern_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_members TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON task_comments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;

GRANT SELECT ON projects TO developer_role;
GRANT SELECT ON project_tasks TO developer_role;
GRANT SELECT, INSERT ON task_comments TO developer_role;

GRANT SELECT ON project_tasks TO intern_user;

INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (2, 'Marketing', 'Building B', 250000.00);
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, hire_date, salary) VALUES (101, 1, 'John', 'Doe', 'john.doe@company.com', '2020-01-15', 75000.00);
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, hire_date, salary) VALUES (102, 1, 'Jane', 'Smith', 'jane.smith@company.com', '2021-03-22', 82000.00);
INSERT INTO projects (proj_id, proj_name, start_date, end_date, status) VALUES (50, 'Cloud Migration', '2023-01-01', '2023-12-31', 'In Progress');
INSERT INTO project_tasks (task_id, proj_id, title, description, priority, due_date) VALUES (1001, 50, 'Database setup', 'Install Postgres', 1, '2023-02-01 12:00:00');
INSERT INTO task_comments (comment_id, task_id, author, comment_text) VALUES (1, 1001, 'John Doe', 'Initial setup completed');
INSERT INTO project_members (member_id, proj_id, emp_id, role_assigned) VALUES (501, 50, 101, 'Lead');
INSERT INTO project_assignments (assignment_id, emp_id, task_id, assigned_date) VALUES (900, 101, 1001, '2023-01-20');

INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (3, 'HR', 'Building C', 100000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (4, 'Sales', 'Building D', 300000.00);
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, hire_date, salary) VALUES (103, 2, 'Alice', 'Brown', 'alice.brown@company.com', '2022-05-10', 65000.00);
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, hire_date, salary) VALUES (104, 3, 'Bob', 'White', 'bob.white@company.com', '2022-06-15', 60000.00);
INSERT INTO projects (proj_id, proj_name, start_date, end_date, status) VALUES (51, 'Brand Refresh', '2023-06-01', '2023-11-30', 'Planned');
INSERT INTO project_tasks (task_id, proj_id, title, description, priority, due_date) VALUES (1002, 51, 'Design Logo', 'Create vector assets', 2, '2023-07-01 09:00:00');
INSERT INTO task_comments (comment_id, task_id, author, comment_text) VALUES (2, 1002, 'Alice Brown', 'Waiting for assets');
INSERT INTO project_members (member_id, proj_id, emp_id, role_assigned) VALUES (502, 51, 103, 'Designer');
INSERT INTO project_assignments (assignment_id, emp_id, task_id, assigned_date) VALUES (901, 103, 1002, '2023-06-05');

INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (5, 'Legal', 'Building E', 150000.00);
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, hire_date, salary) VALUES (105, 4, 'Charlie', 'Green', 'charlie.green@company.com', '2022-08-20', 70000.00);
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, hire_date, salary) VALUES (106, 5, 'Diana', 'Black', 'diana.black@company.com', '2022-09-01', 95000.00);
INSERT INTO projects (proj_id, proj_name, start_date, end_date, status) VALUES (52, 'Contract Audit', '2023-09-01', '2023-12-01', 'Active');
INSERT INTO project_tasks (task_id, proj_id, title, description, priority, due_date) VALUES (1003, 52, 'Review NDA', 'Check legal clauses', 1, '2023-09-15 17:00:00');
INSERT INTO task_comments (comment_id, task_id, author, comment_text) VALUES (3, 1003, 'Diana Black', 'Review in progress');
INSERT INTO project_members (member_id, proj_id, emp_id, role_assigned) VALUES (503, 52, 106, 'Consultant');
INSERT INTO project_assignments (assignment_id, emp_id, task_id, assigned_date) VALUES (902, 106, 1003, '2023-09-05');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE task_comments ADD COLUMN visibility_level INTEGER;
ALTER TABLE project_assignments ADD COLUMN completion_status BOOLEAN;
ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 0;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'New';
ALTER TABLE departments ALTER COLUMN dept_name SET NOT NULL;
ALTER TABLE project_tasks ALTER COLUMN priority SET DEFAULT 3;
ALTER TABLE task_comments ALTER COLUMN created_at SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_assignments ALTER COLUMN completion_status SET DEFAULT FALSE;