DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS task_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS migration_app_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    salary INTEGER,
    dept_id INTEGER REFERENCES departments(dept_id),
    is_active BOOLEAN DEFAULT TRUE,
    hire_date DATE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(emp_id),
    status VARCHAR(50)
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_title VARCHAR(500),
    description TEXT,
    priority INTEGER,
    due_date TIMESTAMP,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE task_assignments (
    assignment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_members (
    membership_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role VARCHAR(100)
);

CREATE USER migration_app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO migration_app_user;
GRANT SELECT, INSERT, UPDATE ON employees TO migration_app_user;
GRANT SELECT, INSERT, UPDATE ON projects TO migration_app_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO migration_app_user;
GRANT SELECT, INSERT, UPDATE ON task_assignments TO migration_app_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO migration_app_user;

INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (1, 'Engineering', 'New York', 500000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (2, 'Marketing', 'San Francisco', 250000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (3, 'HR', 'Chicago', 100000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (4, 'Sales', 'Austin', 300000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (5, 'Operations', 'Seattle', 400000.00);

INSERT INTO employees (emp_id, first_name, last_name, email, salary, dept_id, hire_date) VALUES (1, 'John', 'Doe', 'jdoe@corp.com', 85000, 1, '2020-01-15');
INSERT INTO employees (emp_id, first_name, last_name, email, salary, dept_id, hire_date) VALUES (2, 'Jane', 'Smith', 'jsmith@corp.com', 92000, 1, '2019-03-22');
INSERT INTO employees (emp_id, first_name, last_name, email, salary, dept_id, hire_date) VALUES (3, 'Bob', 'Johnson', 'bjohnson@corp.com', 70000, 2, '2021-06-10');
INSERT INTO employees (emp_id, first_name, last_name, email, salary, dept_id, hire_date) VALUES (4, 'Alice', 'Williams', 'awilliams@corp.com', 75000, 2, '2022-02-14');
INSERT INTO employees (emp_id, first_name, last_name, email, salary, dept_id, hire_date) VALUES (5, 'Charlie', 'Brown', 'cbrown@corp.com', 65000, 3, '2023-01-05');

INSERT INTO projects (project_id, project_name, start_date, end_date, manager_id, status) VALUES (1, 'Alpha Migration', '2023-01-01', '2023-12-31', 1, 'In Progress');
INSERT INTO projects (project_id, project_name, start_date, end_date, manager_id, status) VALUES (2, 'Beta Launch', '2023-06-01', '2024-06-01', 2, 'Planned');
INSERT INTO projects (project_id, project_name, start_date, end_date, manager_id, status) VALUES (3, 'Gamma Revamp', '2023-09-01', '2024-09-01', 3, 'Completed');

INSERT INTO tasks (task_id, project_id, task_title, description, priority, due_date) VALUES (1, 1, 'Database Design', 'Schema creation', 1, '2023-02-01');
INSERT INTO tasks (task_id, project_id, task_title, description, priority, due_date) VALUES (2, 1, 'API Setup', 'REST endpoints', 2, '2023-03-01');
INSERT INTO tasks (task_id, project_id, task_title, description, priority, due_date) VALUES (3, 2, 'UI Components', 'React library', 1, '2023-07-01');
INSERT INTO tasks (task_id, project_id, task_title, description, priority, due_date) VALUES (4, 3, 'Documentation', 'Technical manual', 3, '2023-10-01');

INSERT INTO project_members (membership_id, project_id, emp_id, role) VALUES (1, 1, 1, 'Lead');
INSERT INTO project_members (membership_id, project_id, emp_id, role) VALUES (2, 1, 2, 'Developer');
INSERT INTO project_members (membership_id, project_id, emp_id, role) VALUES (3, 2, 3, 'Manager');

INSERT INTO task_assignments (assignment_id, task_id, emp_id) VALUES (1, 1, 1);
INSERT INTO task_assignments (assignment_id, task_id, emp_id) VALUES (2, 2, 2);
INSERT INTO task_assignments (assignment_id, task_id, emp_id) VALUES (3, 3, 3);
INSERT INTO task_assignments (assignment_id, task_id, emp_id) VALUES (4, 4, 4);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE employees ADD COLUMN access_level INTEGER DEFAULT 1;

ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN stakeholder_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE projects ADD COLUMN complexity_score INTEGER;

ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE tasks ADD COLUMN completion_percentage INTEGER;
ALTER TABLE tasks ADD COLUMN blockers TEXT;
ALTER TABLE tasks ADD COLUMN dependency_task_id INTEGER;

ALTER TABLE departments ADD COLUMN department_head_id INTEGER;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN contact_extension VARCHAR(10);

ALTER TABLE project_members ADD COLUMN joined_date DATE;
ALTER TABLE project_members ADD COLUMN weekly_hours_allocated INTEGER;
ALTER TABLE project_members ADD COLUMN reporting_manager_id INTEGER;
ALTER TABLE project_members ADD COLUMN clearance_code VARCHAR(50);
ALTER TABLE project_members ADD COLUMN department_notes TEXT;

ALTER TABLE task_assignments ADD COLUMN status VARCHAR(20);
ALTER TABLE task_assignments ADD COLUMN comment TEXT;
ALTER TABLE task_assignments ADD COLUMN last_updated_by INTEGER;
ALTER TABLE task_assignments ADD COLUMN is_review_needed BOOLEAN DEFAULT FALSE;
ALTER TABLE task_assignments ADD COLUMN efficiency_rating INTEGER;