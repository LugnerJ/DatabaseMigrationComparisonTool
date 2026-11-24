DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS analyst_user;
CREATE TABLE departments (
    dept_id INT PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    manager_id INT
);
CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    dept_id INT REFERENCES departments(dept_id),
    hire_date DATE,
    salary NUMERIC(12, 2),
    status VARCHAR(50),
    phone_number VARCHAR(20),
    address TEXT,
    notes TEXT
);
CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    priority INT,
    budget_allocated NUMERIC(15, 2),
    manager_emp_id INT REFERENCES employees(emp_id),
    department_id INT REFERENCES departments(dept_id),
    description TEXT
);
CREATE TABLE tasks (
    task_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_name VARCHAR(255),
    assigned_to INT REFERENCES employees(emp_id),
    due_date DATE,
    status VARCHAR(50),
    complexity INT,
    is_urgent BOOLEAN DEFAULT FALSE,
    estimated_hours INT,
    actual_hours INT,
    task_type VARCHAR(50)
);
CREATE TABLE task_comments (
    comment_id INT PRIMARY KEY,
    task_id INT REFERENCES tasks(task_id),
    user_id INT,
    content TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_private BOOLEAN DEFAULT FALSE,
    attachment_path VARCHAR(500)
);
CREATE TABLE project_assignments (
    assignment_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    emp_id INT REFERENCES employees(emp_id),
    role VARCHAR(100),
    start_date DATE,
    end_date DATE,
    allocation_percentage INT,
    is_active BOOLEAN DEFAULT TRUE,
    work_location VARCHAR(100)
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON tasks TO analyst_user;
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN security_clearance_level INT;
ALTER TABLE projects ADD COLUMN progress_percentage INT;
ALTER TABLE projects ADD COLUMN target_market VARCHAR(200);
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(100);
ALTER TABLE tasks ADD COLUMN dependencies_list TEXT;
ALTER TABLE tasks ADD COLUMN blocker_reason TEXT;
ALTER TABLE tasks ADD COLUMN resolution_notes TEXT;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN parent_dept_id INT;
ALTER TABLE project_assignments ADD COLUMN cost_center VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN reporting_manager_id INT;
ALTER TABLE project_assignments ADD COLUMN remote_access_granted BOOLEAN DEFAULT FALSE;
INSERT INTO departments (dept_id, name, budget, location) VALUES (1, 'Engineering', 500000.00, 'Building A');
INSERT INTO departments (dept_id, name, budget, location) VALUES (2, 'Finance', 250000.00, 'Building B');
INSERT INTO departments (dept_id, name, budget, location) VALUES (3, 'HR', 150000.00, 'Building C');
INSERT INTO departments (dept_id, name, budget, location) VALUES (4, 'Marketing', 300000.00, 'Building D');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id) VALUES (101, 'John', 'Doe', 'jdoe@corp.com', 1);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id) VALUES (102, 'Jane', 'Smith', 'jsmith@corp.com', 2);
INSERT INTO projects (project_id, project_name, department_id) VALUES (5001, 'Cloud Migration', 1);
INSERT INTO projects (project_id, project_name, department_id) VALUES (5002, 'Budget Optimization', 2);
INSERT INTO tasks (task_id, project_id, task_name, status) VALUES (9001, 5001, 'Setup Server', 'In Progress');
INSERT INTO tasks (task_id, project_id, task_name, status) VALUES (9002, 5002, 'Audit Records', 'Pending');
CREATE INDEX idx_emp_dept ON employees(dept_id);
CREATE INDEX idx_task_proj ON tasks(project_id);
CREATE INDEX idx_proj_dept ON projects(department_id);
CREATE INDEX idx_comment_task ON task_comments(task_id);
CREATE INDEX idx_assignment_emp ON project_assignments(emp_id);
CREATE INDEX idx_assignment_proj ON project_assignments(project_id);
CREATE INDEX idx_emp_email ON employees(email);
CREATE INDEX idx_dept_name ON departments(name);
CREATE INDEX idx_task_status ON tasks(status);
CREATE INDEX idx_proj_manager ON projects(manager_emp_id);
CREATE INDEX idx_task_assigned ON tasks(assigned_to);
CREATE INDEX idx_project_name ON projects(project_name);
CREATE INDEX idx_emp_status ON employees(status);
CREATE INDEX idx_tasks_due ON tasks(due_date);
CREATE INDEX idx_projects_priority ON projects(priority);
CREATE INDEX idx_comments_user ON task_comments(user_id);
CREATE INDEX idx_dept_location ON departments(location);
CREATE INDEX idx_tasks_type ON tasks(task_type);
CREATE INDEX idx_assignments_role ON project_assignments(role);
CREATE INDEX idx_employees_hire_date ON employees(hire_date);