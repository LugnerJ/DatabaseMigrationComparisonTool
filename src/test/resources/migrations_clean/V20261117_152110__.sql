DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS junior_dev;
CREATE TABLE departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP
);
CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    dept_id INT REFERENCES departments(dept_id),
    hire_date DATE,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE,
    job_title VARCHAR(100),
    manager_id INT
);
CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INT,
    owner_id INT REFERENCES employees(emp_id),
    client_name VARCHAR(255),
    description TEXT
);
CREATE TABLE tasks (
    task_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_title VARCHAR(255),
    assigned_to INT REFERENCES employees(emp_id),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INT,
    actual_hours INT,
    complexity_level INT,
    category VARCHAR(50)
);
CREATE TABLE task_comments (
    comment_id INT PRIMARY KEY,
    task_id INT REFERENCES tasks(task_id),
    user_id INT REFERENCES employees(emp_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    emp_id INT REFERENCES employees(emp_id),
    role_description VARCHAR(255),
    assigned_date DATE
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER junior_dev WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager;
GRANT SELECT, INSERT ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;
GRANT SELECT ON departments TO junior_dev;
GRANT SELECT ON employees TO junior_dev;
GRANT SELECT ON projects TO junior_dev;
GRANT SELECT, UPDATE (is_completed, actual_hours) ON tasks TO junior_dev;
GRANT SELECT, INSERT ON task_comments TO junior_dev;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20) DEFAULT 'NONE';
ALTER TABLE departments ADD COLUMN head_of_dept INT;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address_line1 VARCHAR(255);
ALTER TABLE employees ADD COLUMN address_line2 VARCHAR(255);
ALTER TABLE employees ADD COLUMN city VARCHAR(100);
ALTER TABLE employees ADD COLUMN postal_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN currency_code VARCHAR(3);
ALTER TABLE projects ADD COLUMN billing_rate NUMERIC(10, 2);
ALTER TABLE projects ADD COLUMN external_reference_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN team_size_capacity INT;
ALTER TABLE tasks ADD COLUMN blocker_task_id INT;
ALTER TABLE tasks ADD COLUMN audit_trail TEXT;
ALTER TABLE tasks ADD COLUMN documentation_url VARCHAR(512);
ALTER TABLE tasks ADD COLUMN quality_score INT;
ALTER TABLE task_comments ADD COLUMN visibility_level VARCHAR(20) DEFAULT 'PUBLIC';
ALTER TABLE task_comments ADD COLUMN edit_count INT DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN allocation_percentage NUMERIC(5, 2);
ALTER TABLE project_assignments ADD COLUMN is_primary_assignment BOOLEAN DEFAULT TRUE;
INSERT INTO departments (dept_id, dept_name, location) VALUES (1, 'Engineering', 'New York');
INSERT INTO departments (dept_id, dept_name, location) VALUES (2, 'Sales', 'San Francisco');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id) VALUES (101, 'John', 'Doe', 'john.doe@corp.com', 1);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id) VALUES (102, 'Jane', 'Smith', 'jane.smith@corp.com', 2);
INSERT INTO projects (project_id, project_name, status, owner_id) VALUES (501, 'Migration Alpha', 'IN_PROGRESS', 101);
INSERT INTO tasks (task_id, project_id, task_title, assigned_to) VALUES (1001, 501, 'Setup DB', 102);
INSERT INTO task_comments (comment_id, task_id, user_id, comment_text) VALUES (9001, 1001, 102, 'Task in progress');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description) VALUES (5001, 501, 102, 'Lead Developer');
CREATE INDEX idx_emp_dept ON employees(dept_id);
CREATE INDEX idx_task_proj ON tasks(project_id);
CREATE INDEX idx_task_assignee ON tasks(assigned_to);
CREATE INDEX idx_project_owner ON projects(owner_id);
CREATE INDEX idx_comment_task ON task_comments(task_id);
CREATE INDEX idx_assignment_emp ON project_assignments(emp_id);
CREATE INDEX idx_assignment_proj ON project_assignments(project_id);
CREATE INDEX idx_dept_name ON departments(dept_name);
CREATE INDEX idx_emp_email ON employees(email);
CREATE INDEX idx_task_status ON tasks(is_completed);
CREATE INDEX idx_projects_status ON projects(status);
CREATE INDEX idx_task_complexity ON tasks(complexity_level);
CREATE INDEX idx_projects_priority ON projects(priority);
CREATE INDEX idx_comments_user ON task_comments(user_id);
CREATE INDEX idx_emp_manager ON employees(manager_id);
CREATE INDEX idx_task_due ON tasks(due_date);
CREATE INDEX idx_projects_start ON projects(start_date);
CREATE INDEX idx_employees_hire ON employees(hire_date);
CREATE INDEX idx_departments_head ON departments(head_of_dept);
CREATE INDEX idx_assignment_date ON project_assignments(assigned_date);
ALTER TABLE departments RENAME COLUMN dept_name TO department_label;
ALTER TABLE projects RENAME COLUMN project_name TO title;
ALTER TABLE tasks RENAME COLUMN task_title TO description;
ALTER TABLE employees RENAME COLUMN is_active TO status_enabled;
ALTER TABLE project_assignments RENAME COLUMN role_description TO job_role;
ALTER TABLE departments RENAME COLUMN internal_code TO internal_ref;
ALTER TABLE employees RENAME COLUMN emergency_contact TO contact_info;
ALTER TABLE projects RENAME COLUMN team_size_capacity TO max_team;
ALTER TABLE task_comments RENAME COLUMN comment_text TO body;
ALTER TABLE tasks RENAME COLUMN blocker_task_id TO depends_on_id;