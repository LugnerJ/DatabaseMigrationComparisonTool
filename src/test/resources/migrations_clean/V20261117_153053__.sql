DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;
CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    dept_code VARCHAR(10) UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255),
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50)
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    priority INTEGER,
    due_date DATE
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;
GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, INSERT ON project_tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;
INSERT INTO departments (dept_name, dept_code) VALUES ('Engineering', 'ENG');
INSERT INTO departments (dept_name, dept_code) VALUES ('Human Resources', 'HR');
INSERT INTO departments (dept_name, dept_code) VALUES ('Marketing', 'MKT');
INSERT INTO employees (first_name, last_name, email, dept_id, salary) VALUES ('Alice', 'Smith', 'alice@company.com', 1, 85000.00);
INSERT INTO employees (first_name, last_name, email, dept_id, salary) VALUES ('Bob', 'Jones', 'bob@company.com', 1, 75000.00);
INSERT INTO employees (first_name, last_name, email, dept_id, salary) VALUES ('Charlie', 'Brown', 'charlie@company.com', 2, 60000.00);
INSERT INTO projects (project_name, budget, status) VALUES ('Database Migration', 50000.00, 'IN_PROGRESS');
INSERT INTO projects (project_name, budget, status) VALUES ('Mobile App', 120000.00, 'PLANNED');
INSERT INTO project_tasks (project_id, task_description, priority) VALUES (1, 'Design schema', 1);
INSERT INTO project_tasks (project_id, task_description, priority) VALUES (1, 'Implement migration', 2);
INSERT INTO task_comments (task_id, emp_id, comment_text) VALUES (1, 1, 'Initial schema design completed.');
INSERT INTO task_comments (task_id, emp_id, comment_text) VALUES (1, 2, 'Looks good to me.');
INSERT INTO project_assignments (project_id, emp_id, role) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_assignments (project_id, emp_id, role) VALUES (1, 2, 'Developer');
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE projects ADD COLUMN manager_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE departments ADD COLUMN office_location VARCHAR(255);
ALTER TABLE task_comments ALTER COLUMN comment_text SET NOT NULL;
ALTER TABLE employees ALTER COLUMN first_name SET NOT NULL;
ALTER TABLE employees ALTER COLUMN last_name SET NOT NULL;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'PLANNED';
ALTER TABLE project_tasks ALTER COLUMN priority SET DEFAULT 3;
ALTER TABLE project_assignments ALTER COLUMN role SET DEFAULT 'Contributor';
ALTER TABLE departments RENAME COLUMN office_location TO location_address;
ALTER TABLE employees RENAME COLUMN middle_name TO m_name;
ALTER TABLE employees RENAME COLUMN date_of_birth TO birth_date;
ALTER TABLE projects RENAME COLUMN budget TO allocated_budget;
ALTER TABLE project_tasks RENAME COLUMN estimated_hours TO time_estimate;
ALTER TABLE task_comments RENAME COLUMN comment_text TO body;
ALTER TABLE task_comments RENAME COLUMN created_at TO posted_at;
ALTER TABLE project_assignments RENAME COLUMN role TO job_role;
ALTER TABLE project_assignments RENAME COLUMN assigned_at TO start_time;
ALTER TABLE employees RENAME TO staff_members;
ALTER TABLE staff_members RENAME TO employees;
ALTER TABLE departments RENAME TO company_departments;
ALTER TABLE company_departments RENAME TO departments;
ALTER TABLE projects RENAME TO active_projects;
ALTER TABLE active_projects RENAME TO projects;
ALTER TABLE project_tasks RENAME TO tasks;
ALTER TABLE tasks RENAME TO project_tasks;
ALTER TABLE task_comments RENAME TO comments;
ALTER TABLE comments RENAME TO task_comments;
ALTER TABLE project_assignments RENAME TO work_assignments;
ALTER TABLE work_assignments RENAME TO project_assignments;