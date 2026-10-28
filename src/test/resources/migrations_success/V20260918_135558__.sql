DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    manager_id INTEGER,
    dept_code CHAR(5)
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary INTEGER,
    dept_id INTEGER REFERENCES departments(dept_id),
    is_active BOOLEAN DEFAULT TRUE,
    job_title VARCHAR(100)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INTEGER,
    budget_allocated INTEGER,
    description TEXT
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255),
    description TEXT,
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date DATE,
    status VARCHAR(50),
    estimated_hours INTEGER
);

CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    user_id INTEGER REFERENCES employees(emp_id),
    comment_text TEXT,
    commented_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role VARCHAR(100),
    assigned_date DATE
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;
GRANT SELECT ON projects TO developer_user;

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_address TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN region VARCHAR(100);
ALTER TABLE projects ADD COLUMN contract_value INTEGER;
ALTER TABLE tasks ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE tasks ADD COLUMN reported_by INTEGER;
ALTER TABLE tasks ADD COLUMN resolution_notes TEXT;

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000.00, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 101, 'ENG01');
INSERT INTO departments VALUES (2, 'HR', 'Building B', 100000.00, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 102, 'HR001');
INSERT INTO employees VALUES (101, 'John', 'Doe', 'john.doe@corp.com', '2020-01-15', 85000, 1, TRUE, 'Lead Engineer', '555-0101', 'Suite 101', 'Jane Doe');
INSERT INTO employees VALUES (102, 'Alice', 'Smith', 'alice.smith@corp.com', '2019-03-22', 75000, 2, TRUE, 'HR Manager', '555-0102', 'Suite 202', 'Bob Smith');
INSERT INTO projects VALUES (1, 'Cloud Migration', '2023-01-01', '2024-01-01', 'In Progress', 1, 200000, 'Migrating on-prem to cloud', 'GlobalCorp', 'North', 500000);
INSERT INTO tasks VALUES (501, 1, 'Setup VPC', 'Configure VPC and subnets', 101, '2023-02-01', 'Completed', 40, 'High', 101, 'Completed successfully');
INSERT INTO task_comments VALUES (1001, 501, 101, 'Initial phase completed.', CURRENT_TIMESTAMP);
INSERT INTO project_assignments VALUES (1, 1, 101, 'Project Lead', '2023-01-01');

CREATE INDEX idx_tasks_project ON tasks(project_id);
CREATE INDEX idx_tasks_assigned ON tasks(assigned_to);
CREATE INDEX idx_employees_dept ON employees(dept_id);
CREATE INDEX idx_comments_task ON task_comments(task_id);
CREATE INDEX idx_assignments_emp ON project_assignments(emp_id);
CREATE INDEX idx_projects_status ON projects(status);
CREATE INDEX idx_emp_email ON employees(email);
CREATE INDEX idx_dept_name ON departments(dept_name);
CREATE INDEX idx_tasks_due ON tasks(due_date);
CREATE INDEX idx_projects_priority ON projects(priority);
CREATE INDEX idx_comments_user ON task_comments(user_id);
CREATE INDEX idx_assignments_project ON project_assignments(project_id);
CREATE INDEX idx_employees_job ON employees(job_title);
CREATE INDEX idx_tasks_severity ON tasks(severity_level);
CREATE INDEX idx_projects_region ON projects(region);
CREATE INDEX idx_departments_manager ON departments(manager_id);
CREATE INDEX idx_employees_active ON employees(is_active);
CREATE INDEX idx_tasks_status ON tasks(status);
CREATE INDEX idx_dept_code ON departments(dept_code);
CREATE INDEX idx_projects_client ON projects(client_name);
CREATE INDEX idx_employees_hire_date ON employees(hire_date);
CREATE INDEX idx_projects_end_date ON projects(end_date);
CREATE INDEX idx_tasks_title ON tasks(title);
CREATE INDEX idx_comments_time ON task_comments(commented_at);
CREATE INDEX idx_assignments_role ON project_assignments(role);
CREATE INDEX idx_employees_salary ON employees(salary);
CREATE INDEX idx_projects_budget ON projects(budget_allocated);
CREATE INDEX idx_tasks_hours ON tasks(estimated_hours);
CREATE INDEX idx_dept_location ON departments(location);
CREATE INDEX idx_projects_name ON projects(project_name);
CREATE INDEX idx_employees_last_name ON employees(last_name);
CREATE INDEX idx_tasks_reported ON tasks(reported_by);
CREATE INDEX idx_comments_id ON task_comments(comment_id);
CREATE INDEX idx_projects_id ON projects(project_id);
CREATE INDEX idx_tasks_id ON tasks(task_id);
CREATE INDEX idx_employees_id ON employees(emp_id);
CREATE INDEX idx_departments_id ON departments(dept_id);
CREATE INDEX idx_assignments_id ON project_assignments(assignment_id);
CREATE INDEX idx_projects_start_date ON projects(start_date);
CREATE INDEX idx_employees_first_name ON employees(first_name)