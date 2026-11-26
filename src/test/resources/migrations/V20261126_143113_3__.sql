DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary INTEGER,
    job_title VARCHAR(50)
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(20) DEFAULT 'planned',
    manager_id INTEGER REFERENCES employees(emp_id)
);
CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(200),
    priority INTEGER,
    assigned_to INTEGER REFERENCES employees(emp_id),
    deadline TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_description TEXT
);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (1, 'Engineering', 'Building A', 500000);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (2, 'Design', 'Building B', 250000);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, job_title) VALUES (101, 'Alice', 'Smith', 'alice@company.com', 1, '2020-01-10', 85000, 'Senior Engineer');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, job_title) VALUES (102, 'Bob', 'Jones', 'bob@company.com', 1, '2021-03-15', 70000, 'Junior Engineer');
INSERT INTO projects (project_id, project_name, start_date, end_date, manager_id) VALUES (1, 'Cloud Migration', '2023-01-01', '2023-12-31', 101);
INSERT INTO project_tasks (task_id, project_id, task_name, priority, assigned_to, deadline) VALUES (501, 1, 'Database Setup', 1, 102, '2023-02-01 17:00:00');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description) VALUES (1001, 1, 102, 'Lead Backend Developer');
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;
GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, UPDATE ON project_tasks TO developer_user;
GRANT SELECT ON project_assignments TO developer_user;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_room VARCHAR(10);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER;
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE project_assignments ADD COLUMN joined_date DATE;
ALTER TABLE project_assignments ADD COLUMN exit_date DATE;
ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 0;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'draft';
ALTER TABLE employees RENAME COLUMN job_title TO job_role;
ALTER TABLE projects RENAME COLUMN project_name TO title;
ALTER TABLE project_tasks RENAME COLUMN task_name TO description;
ALTER TABLE departments RENAME COLUMN location TO building_address;
ALTER TABLE project_assignments RENAME COLUMN role_description TO responsibilities;
ALTER TABLE employees ALTER COLUMN email SET DATA TYPE VARCHAR(150);
ALTER TABLE projects ALTER COLUMN title SET DATA TYPE VARCHAR(250);
ALTER TABLE departments ALTER COLUMN dept_name SET DATA TYPE VARCHAR(200);
ALTER TABLE project_tasks ALTER COLUMN description SET DATA TYPE TEXT;
ALTER TABLE project_assignments ALTER COLUMN responsibilities SET DATA TYPE VARCHAR(500);
CREATE INDEX idx_emp_dept ON employees(dept_id);
CREATE INDEX idx_project_manager ON projects(manager_id);
CREATE INDEX idx_task_assignee ON project_tasks(assigned_to);
CREATE INDEX idx_assignment_project ON project_assignments(project_id);
CREATE INDEX idx_dept_name ON departments(dept_name);
CREATE INDEX idx_emp_email ON employees(email);
CREATE INDEX idx_project_status ON projects(status);
CREATE INDEX idx_task_deadline ON project_tasks(deadline);
CREATE INDEX idx_assignment_emp ON project_assignments(emp_id);
CREATE INDEX idx_emp_hire_date ON employees(hire_date);
CREATE INDEX idx_project_start_date ON projects(start_date);
CREATE INDEX idx_task_priority ON project_tasks(priority);
CREATE INDEX idx_dept_budget ON departments(budget);
CREATE INDEX idx_projects_priority ON projects(priority_level);
CREATE INDEX idx_tasks_actual_hours ON project_tasks(actual_hours);
CREATE INDEX idx_emp_phone ON employees(phone_number);
CREATE INDEX idx_proj_progress ON projects(progress_percentage);
CREATE INDEX idx_dept_mgr ON departments(manager_name);
CREATE INDEX idx_tasks_est ON project_tasks(estimated_hours);
CREATE INDEX idx_assign_joined ON project_assignments(joined_date);
CREATE INDEX idx_assign_exit ON project_assignments(exit_date)