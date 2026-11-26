DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS department_staff;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS junior_dev;
CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(100) UNIQUE,
    location_code VARCHAR(10),
    budget NUMERIC(20, 2),
    manager_id INT,
    FOREIGN KEY (manager_id) REFERENCES employees(employee_id)
);
CREATE TABLE department_staff (
    department_id INT,
    employee_id INT,
    role_description TEXT,
    assignment_start DATE,
    PRIMARY KEY (department_id, employee_id),
    FOREIGN KEY (department_id) REFERENCES departments(department_id),
    FOREIGN KEY (employee_id) REFERENCES employees(employee_id)
);
CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    deadline DATE,
    status VARCHAR(50),
    priority_level INT
);
CREATE TABLE tasks (
    task_id INT PRIMARY KEY,
    project_id INT,
    assigned_to INT,
    task_description TEXT,
    due_date DATE,
    is_completed BOOLEAN,
    FOREIGN KEY (project_id) REFERENCES projects(project_id),
    FOREIGN KEY (assigned_to) REFERENCES employees(employee_id)
);
CREATE TABLE task_comments (
    comment_id INT PRIMARY KEY,
    task_id INT,
    commenter_id INT,
    comment_text TEXT,
    created_at TIMESTAMP,
    FOREIGN KEY (task_id) REFERENCES tasks(task_id),
    FOREIGN KEY (commenter_id) REFERENCES employees(employee_id)
);
CREATE TABLE project_assignments (
    project_id INT,
    employee_id INT,
    role VARCHAR(100),
    hours_allocated INT,
    PRIMARY KEY (project_id, employee_id),
    FOREIGN KEY (project_id) REFERENCES projects(project_id),
    FOREIGN KEY (employee_id) REFERENCES employees(employee_id)
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER junior_dev WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT ON employees TO junior_dev;
GRANT SELECT, INSERT ON tasks TO junior_dev;
GRANT SELECT, INSERT ON task_comments TO junior_dev;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN education_level VARCHAR(100);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN project_scope TEXT;
ALTER TABLE projects ADD COLUMN documentation_url VARCHAR(512);
ALTER TABLE projects ADD COLUMN risk_score INT;
ALTER TABLE tasks ADD COLUMN complexity_score INT;
ALTER TABLE tasks ADD COLUMN blockers TEXT;
ALTER TABLE tasks ADD COLUMN resolution_notes TEXT;
ALTER TABLE tasks ADD COLUMN peer_reviewer_id INT;
ALTER TABLE tasks ADD CONSTRAINT fk_reviewer FOREIGN KEY (peer_reviewer_id) REFERENCES employees(employee_id);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN region VARCHAR(100);
ALTER TABLE departments ADD COLUMN building_id INT;
ALTER TABLE departments ADD COLUMN operating_hours VARCHAR(100);
ALTER TABLE department_staff ADD COLUMN clearance_level INT;
ALTER TABLE department_staff ADD COLUMN access_key VARCHAR(100);
ALTER TABLE department_staff ADD COLUMN full_time_equivalent NUMERIC(3, 2);
ALTER TABLE department_staff ADD COLUMN vacation_days INT;
ALTER TABLE task_comments ADD COLUMN visibility_level VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN attachment_path VARCHAR(512);
ALTER TABLE task_comments ADD COLUMN sentiment_score NUMERIC(3, 2);
ALTER TABLE task_comments ADD COLUMN edit_count INT DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN phase_id INT;
ALTER TABLE project_assignments ADD COLUMN utilization_percentage INT;
ALTER TABLE project_assignments ADD COLUMN daily_cost_rate NUMERIC(10, 2);
ALTER TABLE project_assignments ADD COLUMN bonus_potential NUMERIC(10, 2);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary) VALUES (1, 'Admin', 'User', 'admin@corp.com', '2023-01-01', 100000.00);
INSERT INTO departments (department_id, department_name, location_code, budget, manager_id) VALUES (1, 'Engineering', 'ENG-01', 5000000.00, 1);
INSERT INTO projects (project_id, project_name, start_date, deadline, status, priority_level) VALUES (1, 'Infrastructure', '2023-02-01', '2024-02-01', 'Active', 1);
INSERT INTO tasks (task_id, project_id, assigned_to, task_description, due_date, is_completed) VALUES (1, 1, 1, 'Initial Setup', '2023-03-01', FALSE);
INSERT INTO department_staff (department_id, employee_id, role_description, assignment_start) VALUES (1, 1, 'Manager', '2023-01-01');
INSERT INTO project_assignments (project_id, employee_id, role, hours_allocated) VALUES (1, 1, 'Lead', 40);
INSERT INTO task_comments (comment_id, task_id, commenter_id, comment_text, created_at) VALUES (1, 1, 1, 'Project started successfully', CURRENT_TIMESTAMP);