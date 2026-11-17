DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    department_id INT PRIMARY KEY,
    department_name TEXT NOT NULL,
    office_location TEXT,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL,
    department_id INT REFERENCES departments(department_id),
    hire_date DATE,
    salary INT,
    job_title TEXT,
    is_active BOOLEAN DEFAULT TRUE,
    phone_number TEXT
);

CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_name TEXT NOT NULL,
    start_date DATE,
    end_date DATE,
    manager_id INT REFERENCES employees(employee_id),
    status TEXT DEFAULT 'planned',
    priority INT DEFAULT 1,
    description TEXT
);

CREATE TABLE project_tasks (
    task_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_name TEXT NOT NULL,
    assigned_to INT REFERENCES employees(employee_id),
    due_date DATE,
    estimated_hours INT,
    status TEXT
);

CREATE TABLE task_comments (
    comment_id INT PRIMARY KEY,
    task_id INT REFERENCES project_tasks(task_id),
    author_id INT REFERENCES employees(employee_id),
    content TEXT,
    posted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    employee_id INT REFERENCES employees(employee_id),
    role TEXT,
    assigned_date DATE
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;
GRANT SELECT ON task_comments TO data_analyst;
GRANT SELECT ON project_assignments TO data_analyst;

ALTER TABLE departments ADD COLUMN description_text TEXT;
ALTER TABLE departments ADD COLUMN internal_code TEXT;
ALTER TABLE employees ADD COLUMN middle_name TEXT;
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE employees ADD COLUMN emergency_contact_name TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact_phone TEXT;
ALTER TABLE projects ADD COLUMN progress_percentage INT;
ALTER TABLE projects ADD COLUMN client_name TEXT;
ALTER TABLE projects ADD COLUMN contract_value INT;
ALTER TABLE project_tasks ADD COLUMN priority_level TEXT;
ALTER TABLE project_tasks ADD COLUMN actual_hours INT;
ALTER TABLE project_tasks ADD COLUMN completion_notes TEXT;
ALTER TABLE task_comments ADD COLUMN visibility_level TEXT;
ALTER TABLE task_comments ADD COLUMN edit_count INT DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN allocation_percentage INT;
ALTER TABLE project_assignments ADD COLUMN is_primary_project BOOLEAN DEFAULT FALSE;

INSERT INTO departments (department_id, department_name, office_location, budget) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (department_id, department_name, office_location, budget) VALUES (2, 'Marketing', 'Building B', 250000.00);
INSERT INTO departments (department_id, department_name, office_location, budget) VALUES (3, 'HR', 'Building C', 100000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, salary, job_title) VALUES (1, 'John', 'Doe', 'john@company.com', 1, 90000, 'Lead Engineer');
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, salary, job_title) VALUES (2, 'Jane', 'Smith', 'jane@company.com', 2, 85000, 'Marketing Manager');
INSERT INTO projects (project_id, project_name, manager_id, status, priority) VALUES (101, 'Cloud Migration', 1, 'in-progress', 5);
INSERT INTO projects (project_id, project_name, manager_id, status, priority) VALUES (102, 'Brand Campaign', 2, 'planned', 3);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, status) VALUES (1001, 101, 'Infrastructure Setup', 1, 'started');
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, status) VALUES (1002, 102, 'Design Assets', 2, 'pending');
INSERT INTO task_comments (comment_id, task_id, author_id, content) VALUES (5001, 1001, 1, 'Setup phase initiated');
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role) VALUES (9001, 101, 1, 'Lead');
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role) VALUES (9002, 102, 2, 'Manager');