DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS office_locations;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS intern_user;

CREATE TABLE office_locations (
    location_id INTEGER PRIMARY KEY,
    city VARCHAR(100),
    zip_code VARCHAR(20),
    region VARCHAR(100),
    country VARCHAR(100),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    name VARCHAR(255),
    budget NUMERIC(15, 2),
    location_id INTEGER REFERENCES office_locations(location_id),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary INTEGER,
    job_title VARCHAR(100)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    title VARCHAR(255),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INTEGER
);

CREATE TABLE project_members (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_description VARCHAR(255)
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255),
    description TEXT,
    due_date TIMESTAMP,
    assigned_to INTEGER REFERENCES employees(emp_id)
);

CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES employees(emp_id),
    content TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    allocated_hours INTEGER,
    assignment_date DATE
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE USER intern_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_role;

GRANT SELECT ON projects TO developer_role;
GRANT SELECT, INSERT, UPDATE ON tasks TO developer_role;
GRANT SELECT, INSERT ON task_comments TO developer_role;

GRANT SELECT ON projects TO intern_user;
GRANT SELECT ON tasks TO intern_user;

INSERT INTO office_locations (location_id, city, zip_code, region, country) VALUES (1, 'New York', '10001', 'East', 'USA');
INSERT INTO office_locations (location_id, city, zip_code, region, country) VALUES (2, 'London', 'EC1A', 'Europe', 'UK');
INSERT INTO office_locations (location_id, city, zip_code, region, country) VALUES (3, 'Tokyo', '100-0001', 'Asia', 'Japan');
INSERT INTO office_locations (location_id, city, zip_code, region, country) VALUES (4, 'Berlin', '10115', 'Europe', 'Germany');
INSERT INTO office_locations (location_id, city, zip_code, region, country) VALUES (5, 'Sydney', '2000', 'Pacific', 'Australia');

INSERT INTO departments (dept_id, name, budget, location_id) VALUES (10, 'Engineering', 5000000.00, 1);
INSERT INTO departments (dept_id, name, budget, location_id) VALUES (20, 'Human Resources', 1000000.00, 2);
INSERT INTO departments (dept_id, name, budget, location_id) VALUES (30, 'Finance', 2500000.00, 3);
INSERT INTO departments (dept_id, name, budget, location_id) VALUES (40, 'Marketing', 1500000.00, 4);
INSERT INTO departments (dept_id, name, budget, location_id) VALUES (50, 'Sales', 3000000.00, 5);

INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, job_title) VALUES (1, 'John', 'Doe', 'john.doe@corp.com', 10, '2020-01-01', 95000, 'Senior Engineer');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, job_title) VALUES (2, 'Jane', 'Smith', 'jane.smith@corp.com', 10, '2021-03-15', 88000, 'Software Engineer');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, job_title) VALUES (3, 'Alice', 'Brown', 'alice.brown@corp.com', 20, '2019-06-10', 70000, 'HR Manager');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, job_title) VALUES (4, 'Bob', 'Johnson', 'bob.johnson@corp.com', 30, '2022-02-20', 110000, 'Financial Analyst');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, job_title) VALUES (5, 'Charlie', 'Davis', 'charlie.davis@corp.com', 50, '2023-01-05', 65000, 'Sales Rep');

INSERT INTO projects (project_id, title, start_date, end_date, status, priority) VALUES (101, 'Cloud Migration', '2024-01-01', '2024-12-31', 'Active', 1);
INSERT INTO projects (project_id, title, start_date, end_date, status, priority) VALUES (102, 'Mobile App Launch', '2024-03-01', '2024-09-30', 'Planning', 2);
INSERT INTO projects (project_id, title, start_date, end_date, status, priority) VALUES (103, 'Global Sales Drive', '2024-02-01', '2024-06-01', 'Active', 3);
INSERT INTO projects (project_id, title, start_date, end_date, status, priority) VALUES (104, 'HR Systems Update', '2024-04-01', '2024-07-01', 'Review', 4);
INSERT INTO projects (project_id, title, start_date, end_date, status, priority) VALUES (105, 'Financial Audit', '2024-05-01', '2024-08-01', 'Stalled', 5);

INSERT INTO tasks (task_id, project_id, title, description, due_date, assigned_to) VALUES (1001, 101, 'Setup Server', 'Configure AWS instances', '2024-02-01', 1);
INSERT INTO tasks (task_id, project_id, title, description, due_date, assigned_to) VALUES (1002, 101, 'Database Migration', 'Move legacy data', '2024-03-01', 2);
INSERT INTO tasks (task_id, project_id, title, description, due_date, assigned_to) VALUES (1003, 102, 'UI Design', 'Wireframe application', '2024-04-01', 1);
INSERT INTO tasks (task_id, project_id, title, description, due_date, assigned_to) VALUES (1004, 103, 'Prepare Pitch', 'Develop marketing slides', '2024-05-01', 5);
INSERT INTO tasks (task_id, project_id, title, description, due_date, assigned_to) VALUES (1005, 104, 'Data Cleanup', 'Review employee files', '2024-06-01', 3);

INSERT INTO task_comments (comment_id, task_id, author_id, content) VALUES (1, 1001, 1, 'Server setup complete.');
INSERT INTO task_comments (comment_id, task_id, author_id, content) VALUES (2, 1001, 2, 'Checking performance.');
INSERT INTO task_comments (comment_id, task_id, author_id, content) VALUES (3, 1002, 2, 'Migration ongoing.');
INSERT INTO task_comments (comment_id, task_id, author_id, content) VALUES (4, 1004, 5, 'Pitch ready for review.');
INSERT INTO task_comments (comment_id, task_id, author_id, content) VALUES (5, 1005, 3, 'Data cleanup proceeding slowly.');

ALTER TABLE projects ADD COLUMN cost_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE tasks ADD COLUMN status VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN visibility VARCHAR(10);

INSERT INTO project_assignments (project_id, emp_id, allocated_hours, assignment_date) VALUES (101, 1, 40, '2024-01-01');
INSERT INTO project_assignments (project_id, emp_id, allocated_hours, assignment_date) VALUES (101, 2, 40, '2024-01-01');
INSERT INTO project_assignments (project_id, emp_id, allocated_hours, assignment_date) VALUES (102, 1, 20, '2024-03-01');
INSERT INTO project_assignments (project_id, emp_id, allocated_hours, assignment_date) VALUES (103, 5, 30, '2024-02-01');
INSERT INTO project_assignments (project_id, emp_id, allocated_hours, assignment_date) VALUES (104, 3, 10, '2024-04-01');

UPDATE employees SET salary = salary + 5000 WHERE salary < 80000;
UPDATE projects SET status = 'Completed' WHERE end_date < CURRENT_DATE;
UPDATE tasks SET status = 'Pending' WHERE status IS NULL;
UPDATE tasks SET status = 'In-Progress' WHERE due_date > CURRENT_TIMESTAMP;
UPDATE office_locations SET is_active = FALSE WHERE city = 'Unknown';

ALTER TABLE employees RENAME COLUMN email TO contact_email;
ALTER TABLE tasks RENAME COLUMN description TO details;
ALTER TABLE departments RENAME COLUMN name TO department_name;
ALTER TABLE projects RENAME COLUMN title TO project_name;
ALTER TABLE office_locations RENAME COLUMN city TO town;