DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    department_id INTEGER REFERENCES departments(department_id)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    priority INTEGER,
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date TIMESTAMP
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    content TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role VARCHAR(100),
    assigned_date DATE DEFAULT CURRENT_DATE
);

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;

GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;
GRANT SELECT ON task_comments TO data_analyst;
GRANT SELECT ON project_assignments TO data_analyst;

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, location, budget) VALUES ('Human Resources', 'Building B', 100000.00);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'Building C', 250000.00);
INSERT INTO departments (name, location, budget) VALUES ('Finance', 'Building A', 300000.00);
INSERT INTO departments (name, location, budget) VALUES ('Sales', 'Building D', 400000.00);

INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (1, 'John', 'Doe', 'john.doe@example.com', 85000);
INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (1, 'Jane', 'Smith', 'jane.smith@example.com', 92000);
INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (2, 'Robert', 'Brown', 'robert.brown@example.com', 60000);
INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (3, 'Emily', 'Davis', 'emily.davis@example.com', 75000);
INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (4, 'Michael', 'Wilson', 'michael.wilson@example.com', 95000);

INSERT INTO projects (name, department_id, status) VALUES ('Cloud Migration', 1, 'In Progress');
INSERT INTO projects (name, department_id, status) VALUES ('Talent Acquisition', 2, 'Planning');
INSERT INTO projects (name, department_id, status) VALUES ('Brand Refresh', 3, 'Completed');
INSERT INTO projects (name, department_id, status) VALUES ('Q4 Budget Review', 4, 'In Progress');
INSERT INTO projects (name, department_id, status) VALUES ('Sales Expansion', 5, 'Started');

INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'Server Setup', 'Prepare cloud infrastructure', 1);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'Data Backup', 'Migrate existing databases', 2);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (2, 'Job Posting', 'Post jobs on portals', 3);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (3, 'Logo Design', 'Draft new brand logo', 1);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (4, 'Audit Reports', 'Compile expense reports', 2);

INSERT INTO task_comments (task_id, employee_id, content) VALUES (1, 1, 'Started server provisioning.');
INSERT INTO task_comments (task_id, employee_id, content) VALUES (1, 2, 'Ensure security groups are locked.');
INSERT INTO task_comments (task_id, employee_id, content) VALUES (2, 1, 'Backup initiated successfully.');
INSERT INTO task_comments (task_id, employee_id, content) VALUES (3, 3, 'Drafts uploaded to share folder.');
INSERT INTO task_comments (task_id, employee_id, content) VALUES (5, 5, 'Review meeting scheduled for Friday.');

INSERT INTO project_assignments (project_id, employee_id, role) VALUES (1, 1, 'Lead Engineer');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (1, 2, 'Developer');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (2, 3, 'HR Specialist');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (3, 4, 'Designer');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (5, 5, 'Sales Manager');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15,2);
ALTER TABLE departments ADD COLUMN building_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;