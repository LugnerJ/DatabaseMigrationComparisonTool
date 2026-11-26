DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;
CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(emp_id),
    status VARCHAR(50)
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255),
    priority INTEGER,
    estimated_hours INTEGER,
    assigned_to INTEGER REFERENCES employees(emp_id)
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    comment_text TEXT,
    commented_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_description VARCHAR(255)
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;
GRANT SELECT ON task_comments TO data_analyst;
GRANT SELECT ON project_assignments TO data_analyst;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN performance_rating INTEGER;
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE project_tasks ADD COLUMN is_milestone BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN completion_percentage INTEGER;
ALTER TABLE departments ADD COLUMN manager_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN office_number INTEGER;
ALTER TABLE task_comments ADD COLUMN author_id INTEGER;
ALTER TABLE task_comments ADD COLUMN visibility_level VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN edited_at TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN hours_allocated INTEGER;
ALTER TABLE project_assignments ADD COLUMN assigned_date DATE;
ALTER TABLE project_assignments ADD COLUMN status VARCHAR(20);
INSERT INTO departments (dept_name, location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_name, location, budget) VALUES ('Marketing', 'Building B', 250000.00);
INSERT INTO employees (first_name, last_name, email, dept_id, hire_date, salary) VALUES ('John', 'Doe', 'john.doe@corp.com', 1, '2023-01-15', 85000);
INSERT INTO employees (first_name, last_name, email, dept_id, hire_date, salary) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 2, '2023-02-20', 75000);
INSERT INTO projects (project_name, start_date, status, manager_id) VALUES ('Alpha', '2023-03-01', 'In Progress', 1);
INSERT INTO projects (project_name, start_date, status, manager_id) VALUES ('Beta', '2023-04-01', 'Planned', 2);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Database Schema', 1, 40);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'API Design', 2, 60);
INSERT INTO task_comments (task_id, comment_text) VALUES (1, 'Need to normalize tables');
INSERT INTO task_comments (task_id, comment_text) VALUES (2, 'Reviewing Swagger docs');
INSERT INTO project_assignments (project_id, emp_id, role_description) VALUES (1, 1, 'Lead Developer');
INSERT INTO project_assignments (project_id, emp_id, role_description) VALUES (2, 2, 'Marketing Lead');
ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 0;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'Pending';
ALTER TABLE project_tasks ALTER COLUMN priority SET DEFAULT 3;
ALTER TABLE task_comments ALTER COLUMN comment_text SET NOT NULL;
ALTER TABLE project_assignments ALTER COLUMN role_description SET DEFAULT 'Contributor';
ALTER TABLE employees ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE departments ALTER COLUMN dept_name SET NOT NULL;
ALTER TABLE projects ALTER COLUMN project_name SET NOT NULL;
ALTER TABLE project_tasks ALTER COLUMN title SET NOT NULL;
ALTER TABLE departments ADD COLUMN description TEXT;
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE project_tasks ADD COLUMN description TEXT;
ALTER TABLE project_assignments ADD COLUMN notes TEXT;
ALTER TABLE departments ADD COLUMN department_head_id INTEGER;
ALTER TABLE employees ADD COLUMN job_title VARCHAR(100);
ALTER TABLE projects ADD COLUMN confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE task_comments ADD COLUMN is_private BOOLEAN DEFAULT FALSE;