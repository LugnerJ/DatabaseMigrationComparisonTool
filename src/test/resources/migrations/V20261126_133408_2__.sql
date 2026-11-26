DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS application_user;
DROP USER IF EXISTS reporting_user;
CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE,
    salary NUMERIC(15, 2),
    job_title VARCHAR(100)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INTEGER DEFAULT 1
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(employee_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    due_date TIMESTAMP,
    estimated_hours INTEGER
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    commenter_name VARCHAR(100),
    comment_text TEXT,
    posted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO application_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO reporting_user;
INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, location, budget) VALUES ('HR', 'Building B', 100000.00);
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (1, 'John', 'Doe', 'john.doe@corp.com', '2020-01-15', 85000.00, 'Developer');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (1, 'Jane', 'Smith', 'jane.smith@corp.com', '2021-03-22', 92000.00, 'Senior Developer');
INSERT INTO projects (name, start_date, end_date, status, priority) VALUES ('Migration V1', '2023-01-01', '2023-12-31', 'In Progress', 1);
INSERT INTO tasks (project_id, assigned_to, title, description, due_date, estimated_hours) VALUES (1, 1, 'Setup DB', 'Initialize schema', '2023-02-01', 10);
INSERT INTO task_comments (task_id, commenter_name, comment_text) VALUES (1, 'System', 'Task initiated');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (1, 1, 'Lead');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (1, 2, 'Contributor');
INSERT INTO departments (name, location, budget) VALUES ('Sales', 'Building C', 250000.00);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'Building D', 150000.00);
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (2, 'Alice', 'Brown', 'alice.b@corp.com', '2019-05-10', 60000.00, 'HR Assistant');
INSERT INTO projects (name, start_date, end_date, status, priority) VALUES ('Campaign X', '2023-06-01', '2023-09-01', 'Planned', 2);
INSERT INTO tasks (project_id, assigned_to, title, description, due_date, estimated_hours) VALUES (1, 2, 'Review Code', 'Peer review', '2023-03-01', 5);
INSERT INTO task_comments (task_id, commenter_name, comment_text) VALUES (1, 'Jane', 'Looks good to me');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (1, 1, 'Reviewer');
INSERT INTO departments (name, location, budget) VALUES ('Support', 'Building E', 120000.00);
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (3, 'Bob', 'White', 'bob.w@corp.com', '2022-08-15', 55000.00, 'Support Lead');
INSERT INTO projects (name, start_date, end_date, status, priority) VALUES ('Maintenance', '2023-01-01', '2025-01-01', 'Active', 3);
INSERT INTO tasks (project_id, assigned_to, title, description, due_date, estimated_hours) VALUES (1, 1, 'Optimization', 'Query tuning', '2023-04-01', 20);
INSERT INTO task_comments (task_id, commenter_name, comment_text) VALUES (1, 'John', 'Added indexes');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (1, 2, 'Architect');
INSERT INTO departments (name, location, budget) VALUES ('Legal', 'Building F', 300000.00);
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (4, 'Eve', 'Black', 'eve.b@corp.com', '2018-11-20', 110000.00, 'Legal Counsel');
INSERT INTO projects (name, start_date, end_date, status, priority) VALUES ('Audit', '2023-10-01', '2023-12-01', 'On Hold', 1);
INSERT INTO tasks (project_id, assigned_to, title, description, due_date, estimated_hours) VALUES (1, 2, 'Documentation', 'Write docs', '2023-05-01', 15);
INSERT INTO task_comments (task_id, commenter_name, comment_text) VALUES (1, 'Jane', 'Documentation complete');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (1, 1, 'Manager');
INSERT INTO departments (name, location, budget) VALUES ('IT', 'Building G', 400000.00);
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (5, 'Frank', 'Green', 'frank.g@corp.com', '2020-09-05', 95000.00, 'IT Manager');
INSERT INTO projects (name, start_date, end_date, status, priority) VALUES ('Security', '2023-07-01', '2023-12-01', 'In Progress', 1);
INSERT INTO tasks (project_id, assigned_to, title, description, due_date, estimated_hours) VALUES (1, 1, 'PenTest', 'Security scan', '2023-06-01', 30);
INSERT INTO task_comments (task_id, commenter_name, comment_text) VALUES (1, 'Frank', 'Scan initiated');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (1, 1, 'Lead');
INSERT INTO departments (name, location, budget) VALUES ('Finance', 'Building H', 200000.00);
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (6, 'Grace', 'Blue', 'grace.b@corp.com', '2017-02-14', 80000.00, 'Analyst');
INSERT INTO projects (name, start_date, end_date, status, priority) VALUES ('Budgeting', '2023-11-01', '2023-12-31', 'Planned', 2);
INSERT INTO tasks (project_id, assigned_to, title, description, due_date, estimated_hours) VALUES (1, 2, 'Fiscal Report', 'Draft yearly report', '2023-11-15', 40);
INSERT INTO task_comments (task_id, commenter_name, comment_text) VALUES (1, 'Grace', 'Ready for review');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (1, 2, 'Lead');
INSERT INTO departments (name, location, budget) VALUES ('R&D', 'Building I', 600000.00);
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (7, 'Hank', 'Gray', 'hank.g@corp.com', '2016-04-12', 120000.00, 'Researcher');
INSERT INTO projects (name, start_date, end_date, status, priority) VALUES ('Innovation', '2023-01-01', '2024-01-01', 'In Progress', 1);
INSERT INTO tasks (project_id, assigned_to, title, description, due_date, estimated_hours) VALUES (1, 1, 'Prototyping', 'Build V1', '2023-07-01', 100);
INSERT INTO task_comments (task_id, commenter_name, comment_text) VALUES (1, 'Hank', 'Prototype working');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (1, 1, 'Lead');
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN manager_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE departments ADD COLUMN phone_extension VARCHAR(10);
ALTER TABLE tasks ADD COLUMN created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN status VARCHAR(20) DEFAULT 'ACTIVE';
ALTER TABLE employees ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN budget_total NUMERIC(15, 2);
ALTER TABLE departments ADD COLUMN head_of_department_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE tasks ADD COLUMN complexity_level INTEGER;
ALTER TABLE task_comments ADD COLUMN is_public BOOLEAN DEFAULT TRUE;