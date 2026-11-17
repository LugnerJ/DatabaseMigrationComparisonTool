DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS task_metadata;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary INTEGER,
    dept_id INTEGER REFERENCES departments(dept_id)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(emp_id)
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    priority INTEGER,
    status VARCHAR(50),
    due_date TIMESTAMP
);

CREATE TABLE task_metadata (
    metadata_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    key_name VARCHAR(100),
    value_data VARCHAR(255)
);

CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES employees(emp_id),
    content TEXT,
    created_at TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_name VARCHAR(100),
    assigned_at TIMESTAMP
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON task_metadata TO project_manager;
GRANT SELECT, INSERT, UPDATE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;

GRANT SELECT ON departments TO developer;
GRANT SELECT, INSERT ON tasks TO developer;
GRANT SELECT, INSERT ON task_comments TO developer;

INSERT INTO departments (dept_id, dept_name, office_location, budget) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_id, dept_name, office_location, budget) VALUES (2, 'Design', 'Building B', 200000.00);
INSERT INTO departments (dept_id, dept_name, office_location, budget) VALUES (3, 'HR', 'Building C', 100000.00);
INSERT INTO departments (dept_id, dept_name, office_location, budget) VALUES (4, 'Sales', 'Building D', 300000.00);
INSERT INTO departments (dept_id, dept_name, office_location, budget) VALUES (5, 'Marketing', 'Building E', 250000.00);
INSERT INTO departments (dept_id, dept_name, office_location, budget) VALUES (6, 'Finance', 'Building F', 400000.00);
INSERT INTO departments (dept_id, dept_name, office_location, budget) VALUES (7, 'Legal', 'Building G', 150000.00);
INSERT INTO departments (dept_id, dept_name, office_location, budget) VALUES (8, 'IT', 'Building H', 350000.00);
INSERT INTO departments (dept_id, dept_name, office_location, budget) VALUES (9, 'Operations', 'Building I', 600000.00);
INSERT INTO departments (dept_id, dept_name, office_location, budget) VALUES (10, 'Support', 'Building J', 120000.00);

INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id) VALUES (1, 'John', 'Doe', 'john.doe@corp.com', '2020-01-01', 80000, 1);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id) VALUES (2, 'Jane', 'Smith', 'jane.smith@corp.com', '2020-02-15', 85000, 1);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id) VALUES (3, 'Bob', 'Johnson', 'bob.j@corp.com', '2021-03-10', 70000, 2);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id) VALUES (4, 'Alice', 'Brown', 'alice.b@corp.com', '2021-06-20', 75000, 2);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id) VALUES (5, 'Charlie', 'Davis', 'charlie.d@corp.com', '2022-01-05', 90000, 8);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id) VALUES (6, 'Eve', 'Wilson', 'eve.w@corp.com', '2022-04-12', 65000, 3);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id) VALUES (7, 'Frank', 'Miller', 'frank.m@corp.com', '2022-09-01', 95000, 9);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id) VALUES (8, 'Grace', 'Moore', 'grace.m@corp.com', '2023-01-15', 72000, 4);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id) VALUES (9, 'Hank', 'Taylor', 'hank.t@corp.com', '2023-03-20', 68000, 5);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id) VALUES (10, 'Ivy', 'Anderson', 'ivy.a@corp.com', '2023-07-10', 78000, 6);

INSERT INTO projects (project_id, project_name, start_date, end_date, manager_id) VALUES (1, 'Alpha', '2024-01-01', '2024-06-01', 1);
INSERT INTO projects (project_id, project_name, start_date, end_date, manager_id) VALUES (2, 'Beta', '2024-02-01', '2024-07-01', 2);
INSERT INTO projects (project_id, project_name, start_date, end_date, manager_id) VALUES (3, 'Gamma', '2024-03-01', '2024-08-01', 3);
INSERT INTO projects (project_id, project_name, start_date, end_date, manager_id) VALUES (4, 'Delta', '2024-04-01', '2024-09-01', 4);
INSERT INTO projects (project_id, project_name, start_date, end_date, manager_id) VALUES (5, 'Epsilon', '2024-05-01', '2024-10-01', 5);
INSERT INTO projects (project_id, project_name, start_date, end_date, manager_id) VALUES (6, 'Zeta', '2024-06-01', '2024-11-01', 6);
INSERT INTO projects (project_id, project_name, start_date, end_date, manager_id) VALUES (7, 'Eta', '2024-07-01', '2024-12-01', 7);
INSERT INTO projects (project_id, project_name, start_date, end_date, manager_id) VALUES (8, 'Theta', '2024-08-01', '2025-01-01', 8);
INSERT INTO projects (project_id, project_name, start_date, end_date, manager_id) VALUES (9, 'Iota', '2024-09-01', '2025-02-01', 9);
INSERT INTO projects (project_id, project_name, start_date, end_date, manager_id) VALUES (10, 'Kappa', '2024-10-01', '2025-03-01', 10);

INSERT INTO tasks (task_id, project_id, task_description, priority, status, due_date) VALUES (1, 1, 'Setup DB', 1, 'In Progress', '2024-01-15');
INSERT INTO tasks (task_id, project_id, task_description, priority, status, due_date) VALUES (2, 1, 'Create API', 2, 'Pending', '2024-02-01');
INSERT INTO tasks (task_id, project_id, task_description, priority, status, due_date) VALUES (3, 2, 'Design Mockups', 1, 'Completed', '2024-02-15');
INSERT INTO tasks (task_id, project_id, task_description, priority, status, due_date) VALUES (4, 2, 'Frontend Layout', 3, 'Pending', '2024-03-01');
INSERT INTO tasks (task_id, project_id, task_description, priority, status, due_date) VALUES (5, 3, 'Hire Staff', 2, 'In Progress', '2024-03-15');
INSERT INTO tasks (task_id, project_id, task_description, priority, status, due_date) VALUES (6, 4, 'Marketing Launch', 1, 'Pending', '2024-04-15');
INSERT INTO tasks (task_id, project_id, task_description, priority, status, due_date) VALUES (7, 5, 'Server Config', 3, 'Completed', '2024-05-15');
INSERT INTO tasks (task_id, project_id, task_description, priority, status, due_date) VALUES (8, 6, 'Annual Review', 2, 'Pending', '2024-06-15');
INSERT INTO tasks (task_id, project_id, task_description, priority, status, due_date) VALUES (9, 7, 'Budget Audit', 1, 'Pending', '2024-07-15');
INSERT INTO tasks (task_id, project_id, task_description, priority, status, due_date) VALUES (10, 8, 'System Security', 1, 'In Progress', '2024-08-15');

INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_name, assigned_at) VALUES (1, 1, 1, 'Lead', '2024-01-01');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_name, assigned_at) VALUES (2, 1, 2, 'Developer', '2024-01-01');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_name, assigned_at) VALUES (3, 2, 3, 'Designer', '2024-02-01');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_name, assigned_at) VALUES (4, 2, 4, 'Frontend', '2024-02-01');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_name, assigned_at) VALUES (5, 3, 6, 'Recruiter', '2024-03-01');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_name, assigned_at) VALUES (6, 4, 8, 'Sales Lead', '2024-04-01');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_name, assigned_at) VALUES (7, 5, 5, 'SysAdmin', '2024-05-01');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_name, assigned_at) VALUES (8, 6, 7, 'Analyst', '2024-06-01');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_name, assigned_at) VALUES (9, 7, 10, 'Auditor', '2024-07-01');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_name, assigned_at) VALUES (10, 8, 5, 'Security', '2024-08-01');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN estimated_hours NUMERIC(5, 2);
ALTER TABLE tasks ADD COLUMN actual_hours NUMERIC(5, 2);
ALTER TABLE tasks ADD COLUMN created_by_id INTEGER;
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;