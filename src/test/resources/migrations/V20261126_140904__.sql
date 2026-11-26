DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS task_status_history;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS reporting_user;
CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE,
    job_title VARCHAR(100)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(employee_id),
    priority INTEGER,
    description TEXT
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(employee_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    due_date TIMESTAMP WITH TIME ZONE,
    priority VARCHAR(50),
    estimated_hours INTEGER
);
CREATE TABLE task_status_history (
    history_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    status VARCHAR(50),
    changed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    changed_by INTEGER REFERENCES employees(employee_id)
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    commenter_id INTEGER REFERENCES employees(employee_id),
    comment_text TEXT NOT NULL,
    posted_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role VARCHAR(100),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON task_status_history TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON task_comments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager_user;
GRANT SELECT ON departments TO reporting_user;
GRANT SELECT ON employees TO reporting_user;
GRANT SELECT ON projects TO reporting_user;
GRANT SELECT ON tasks TO reporting_user;
GRANT SELECT ON task_status_history TO reporting_user;
GRANT SELECT ON task_comments TO reporting_user;
GRANT SELECT ON project_assignments TO reporting_user;
INSERT INTO departments (name, budget, location) VALUES ('Engineering', 5000000, 'Building A');
INSERT INTO departments (name, budget, location) VALUES ('Human Resources', 1000000, 'Building B');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, job_title) 
VALUES (1, 'John', 'Doe', 'john.doe@example.com', '2020-01-15', 85000, 'Software Engineer');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, job_title) 
VALUES (1, 'Jane', 'Smith', 'jane.smith@example.com', '2019-05-20', 95000, 'Senior Engineer');
INSERT INTO projects (name, start_date, manager_id, priority, description) 
VALUES ('Migration Alpha', '2023-01-01', 2, 1, 'Database migration project');
INSERT INTO tasks (project_id, assigned_to, title, priority, estimated_hours) 
VALUES (1, 1, 'Analyze legacy schema', 'High', 40);
INSERT INTO tasks (project_id, assigned_to, title, priority, estimated_hours) 
VALUES (1, 2, 'Design new schema', 'High', 80);
INSERT INTO task_comments (task_id, commenter_id, comment_text) 
VALUES (1, 2, 'Initial review of the existing schema is complete.');
INSERT INTO task_status_history (task_id, status, changed_by) 
VALUES (1, 'In Progress', 1);
INSERT INTO project_assignments (project_id, employee_id, role) 
VALUES (1, 1, 'Developer');
INSERT INTO project_assignments (project_id, employee_id, role) 
VALUES (1, 2, 'Lead');
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER;
ALTER TABLE tasks ADD COLUMN created_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN budget_estimate INTEGER;
ALTER TABLE tasks ADD COLUMN blocker_reason TEXT;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN is_active BOOLEAN;
ALTER TABLE employees ALTER COLUMN salary TYPE NUMERIC(18,2);
ALTER TABLE tasks ALTER COLUMN priority TYPE VARCHAR(100);
ALTER TABLE projects ALTER COLUMN name TYPE VARCHAR(500);
ALTER TABLE departments ALTER COLUMN name TYPE VARCHAR(500);
ALTER TABLE employees ALTER COLUMN email TYPE VARCHAR(500);
ALTER TABLE tasks ALTER COLUMN title TYPE VARCHAR(500);
ALTER TABLE task_comments ALTER COLUMN comment_text TYPE TEXT;
ALTER TABLE task_status_history ALTER COLUMN status TYPE VARCHAR(100);
ALTER TABLE project_assignments ALTER COLUMN role TYPE VARCHAR(200);
ALTER TABLE employees ADD COLUMN personal_email VARCHAR(500);
ALTER TABLE projects ADD COLUMN tags VARCHAR(255);
ALTER TABLE tasks ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN head_of_department_id INTEGER;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN compliance_level VARCHAR(50);
ALTER TABLE tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE task_comments ADD COLUMN edited_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_assignments ADD COLUMN assigned_hours_limit INTEGER;
ALTER TABLE employees ADD COLUMN clearance_level INTEGER;