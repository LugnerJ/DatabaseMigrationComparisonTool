DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS developer_user;
CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE,
    salary INTEGER,
    status VARCHAR(50)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(255),
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget INTEGER,
    priority INTEGER
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255),
    assigned_to INTEGER REFERENCES employees(employee_id),
    status VARCHAR(50),
    due_date DATE
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE developer_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO manager_user;
GRANT SELECT ON departments TO developer_user;
GRANT SELECT, UPDATE ON project_tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;
INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'New York', 5000000);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'San Francisco', 2000000);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, status) VALUES ('John', 'Doe', 'john.doe@corp.com', 1, '2020-01-15', 85000, 'Active');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, status) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 1, '2021-03-22', 92000, 'Active');
INSERT INTO projects (title, description, start_date, end_date, budget, priority) VALUES ('Cloud Migration', 'Moving internal servers to AWS', '2023-01-01', '2023-12-31', 500000, 1);
INSERT INTO projects (title, description, start_date, end_date, budget, priority) VALUES ('New Product Launch', 'Launching the new CRM tool', '2023-06-01', '2024-06-01', 250000, 2);
INSERT INTO project_tasks (project_id, title, assigned_to, status, due_date) VALUES (1, 'Setup VPC', 1, 'In Progress', '2023-02-01');
INSERT INTO project_tasks (project_id, title, assigned_to, status, due_date) VALUES (1, 'Configure Databases', 2, 'Pending', '2023-03-01');
INSERT INTO task_comments (task_id, employee_id, comment_text) VALUES (1, 1, 'Initial network setup completed');
INSERT INTO task_comments (task_id, employee_id, comment_text) VALUES (1, 2, 'Starting subnet configuration');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (1, 2, 'Database Engineer');
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE projects ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE departments ADD COLUMN phone_extension VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN priority_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE task_comments ADD COLUMN is_visible_to_client BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN reaction_code INTEGER;
ALTER TABLE project_assignments ADD COLUMN is_lead BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN allocation_percentage INTEGER;
INSERT INTO departments (name, location, budget, phone_extension) VALUES ('Human Resources', 'Chicago', 1000000, '101');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, status, phone_number, office_building) VALUES ('Alice', 'Brown', 'alice.b@corp.com', 3, '2019-11-10', 75000, 'Active', '555-0101', 'Building A');
INSERT INTO projects (title, description, start_date, end_date, budget, priority, category, is_active) VALUES ('Office Renovation', 'Redesigning the break room', '2023-10-01', '2023-12-01', 50000, 3, 'Facilities', TRUE);
INSERT INTO project_tasks (project_id, title, assigned_to, status, due_date, priority_level, estimated_hours) VALUES (3, 'Select Furniture', 3, 'Open', '2023-10-15', 2, 20);
INSERT INTO task_comments (task_id, employee_id, comment_text, is_visible_to_client, reaction_code) VALUES (3, 3, 'Checking catalog for ergonomic chairs', FALSE, 1);
INSERT INTO project_assignments (project_id, employee_id, role, is_lead, allocation_percentage) VALUES (3, 3, 'Coordinator', TRUE, 100);
ALTER TABLE projects ALTER COLUMN priority SET DEFAULT 5;
ALTER TABLE employees ALTER COLUMN status SET DEFAULT 'Active';
ALTER TABLE departments ALTER COLUMN budget SET DEFAULT 0;
ALTER TABLE project_tasks ALTER COLUMN status SET DEFAULT 'Pending';
ALTER TABLE project_assignments ALTER COLUMN role SET DEFAULT 'Member';
ALTER TABLE task_comments ALTER COLUMN is_visible_to_client SET DEFAULT FALSE;
ALTER TABLE projects ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE employees ALTER COLUMN hire_date SET DEFAULT CURRENT_DATE;
ALTER TABLE project_tasks ALTER COLUMN priority_level SET DEFAULT 3;
ALTER TABLE project_assignments ALTER COLUMN allocation_percentage SET DEFAULT 50;
ALTER TABLE projects ALTER COLUMN title SET NOT NULL;
ALTER TABLE departments ALTER COLUMN name SET NOT NULL;
ALTER TABLE employees ALTER COLUMN email SET NOT NULL;
ALTER TABLE project_tasks ALTER COLUMN title SET NOT NULL;
ALTER TABLE project_assignments ALTER COLUMN project_id SET NOT NULL;
ALTER TABLE project_assignments ALTER COLUMN employee_id SET NOT NULL;
ALTER TABLE task_comments ALTER COLUMN task_id SET NOT NULL;
ALTER TABLE task_comments ALTER COLUMN employee_id SET NOT NULL;
ALTER TABLE employees ALTER COLUMN first_name SET NOT NULL;
ALTER TABLE employees ALTER COLUMN last_name SET NOT NULL;
ALTER TABLE projects ALTER COLUMN start_date SET NOT NULL;
ALTER TABLE project_tasks ALTER COLUMN project_id SET NOT NULL;
ALTER TABLE project_tasks ALTER COLUMN assigned_to SET NOT NULL;
ALTER TABLE task_comments ALTER COLUMN comment_text SET NOT NULL;