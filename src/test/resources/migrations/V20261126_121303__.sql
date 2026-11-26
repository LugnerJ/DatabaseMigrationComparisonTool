DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS staff_user;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary INTEGER,
    department_id INTEGER REFERENCES departments(department_id),
    active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    department_id INTEGER REFERENCES departments(department_id)
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    priority INTEGER,
    status VARCHAR(50)
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    task_id INTEGER REFERENCES project_tasks(task_id),
    assigned_date DATE DEFAULT CURRENT_DATE,
    hours_allocated NUMERIC(5, 2)
);

CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE staff_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO manager_user;

GRANT SELECT ON departments TO staff_user;
GRANT SELECT ON employees TO staff_user;
GRANT SELECT ON projects TO staff_user;
GRANT SELECT, UPDATE(status) ON project_tasks TO staff_user;
GRANT SELECT, INSERT(employee_id, task_id) ON project_assignments TO staff_user;

INSERT INTO departments (department_id, name, location, budget) VALUES (1, 'Engineering', 'New York', 500000.00);
INSERT INTO departments (department_id, name, location, budget) VALUES (2, 'Sales', 'London', 300000.00);
INSERT INTO departments (department_id, name, location, budget) VALUES (3, 'HR', 'Berlin', 150000.00);

INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_id) VALUES (101, 'Alice', 'Smith', 'alice.smith@example.com', '2020-01-15', 85000, 1);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_id) VALUES (102, 'Bob', 'Jones', 'bob.jones@example.com', '2021-03-22', 72000, 1);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_id) VALUES (103, 'Charlie', 'Brown', 'charlie.b@example.com', '2019-11-05', 65000, 2);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_id) VALUES (104, 'Diana', 'Prince', 'diana.p@example.com', '2022-07-19', 90000, 3);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_id) VALUES (105, 'Edward', 'Norton', 'edward.n@example.com', '2023-01-10', 60000, 2);

INSERT INTO projects (project_id, project_name, start_date, department_id) VALUES (1, 'Cloud Migration', '2023-05-01', 1);
INSERT INTO projects (project_id, project_name, start_date, department_id) VALUES (2, 'Q3 Sales Expansion', '2023-06-01', 2);
INSERT INTO projects (project_id, project_name, start_date, department_id) VALUES (3, 'Internal Training', '2023-09-01', 3);

INSERT INTO project_tasks (task_id, project_id, title, priority, status) VALUES (1, 1, 'Architecture Design', 1, 'In Progress');
INSERT INTO project_tasks (task_id, project_id, title, priority, status) VALUES (2, 1, 'Load Testing', 2, 'Pending');
INSERT INTO project_tasks (task_id, project_id, title, priority, status) VALUES (3, 2, 'CRM Setup', 1, 'Completed');
INSERT INTO project_tasks (task_id, project_id, title, priority, status) VALUES (4, 3, 'Documentation', 3, 'Pending');

INSERT INTO project_assignments (assignment_id, employee_id, task_id, hours_allocated) VALUES (1, 101, 1, 40.00);
INSERT INTO project_assignments (assignment_id, employee_id, task_id, hours_allocated) VALUES (2, 102, 1, 20.00);
INSERT INTO project_assignments (assignment_id, employee_id, task_id, hours_allocated) VALUES (3, 103, 3, 10.00);
INSERT INTO project_assignments (assignment_id, employee_id, task_id, hours_allocated) VALUES (4, 104, 4, 5.00);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 0;
ALTER TABLE projects ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE project_assignments ADD COLUMN completion_percentage INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN feedback TEXT;
ALTER TABLE departments RENAME COLUMN name TO dept_name;
ALTER TABLE departments RENAME COLUMN location TO dept_location;
ALTER TABLE employees RENAME TO staff_members;
ALTER TABLE staff_members RENAME COLUMN first_name TO given_name;
ALTER TABLE staff_members RENAME COLUMN last_name TO surname;
ALTER TABLE staff_members RENAME COLUMN email TO contact_email;
ALTER TABLE staff_members RENAME COLUMN salary TO annual_salary;
ALTER TABLE staff_members RENAME COLUMN hire_date TO joined_at;
ALTER TABLE projects RENAME COLUMN project_name TO title;
ALTER TABLE projects RENAME COLUMN start_date TO kickoff_date;
ALTER TABLE projects RENAME COLUMN end_date TO deadline;
ALTER TABLE project_tasks RENAME COLUMN title TO task_title;
ALTER TABLE project_tasks RENAME COLUMN priority TO importance_level;
ALTER TABLE project_tasks RENAME COLUMN status TO workflow_state;
ALTER TABLE project_assignments RENAME COLUMN hours_allocated TO estimated_work_hours;
ALTER TABLE project_assignments RENAME COLUMN assigned_date TO entry_timestamp;