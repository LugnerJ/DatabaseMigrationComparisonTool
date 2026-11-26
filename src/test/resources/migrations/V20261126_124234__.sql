DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS junior_dev;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    salary INTEGER,
    hire_date DATE
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    lead_id INTEGER REFERENCES employees(id),
    status VARCHAR(50)
);
CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name VARCHAR(255) NOT NULL,
    priority INTEGER,
    deadline TIMESTAMP,
    assigned_to INTEGER REFERENCES employees(id)
);
CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(id),
    author_id INTEGER REFERENCES employees(id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    employee_id INTEGER REFERENCES employees(id),
    project_id INTEGER REFERENCES projects(id),
    assignment_date DATE DEFAULT CURRENT_DATE,
    role_description VARCHAR(255),
    PRIMARY KEY (employee_id, project_id)
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER junior_dev WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;
GRANT SELECT ON departments TO junior_dev;
GRANT SELECT ON employees TO junior_dev;
GRANT SELECT, INSERT ON project_tasks TO junior_dev;
GRANT SELECT, INSERT ON task_comments TO junior_dev;
INSERT INTO departments (name, office_location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, office_location, budget) VALUES ('Marketing', 'Building B', 200000.00);
INSERT INTO departments (name, office_location, budget) VALUES ('Human Resources', 'Building C', 100000.00);
INSERT INTO departments (name, office_location, budget) VALUES ('Finance', 'Building D', 150000.00);
INSERT INTO departments (name, office_location, budget) VALUES ('Operations', 'Building E', 300000.00);
INSERT INTO employees (first_name, last_name, email, department_id, salary, hire_date) VALUES ('Alice', 'Smith', 'alice@company.com', 1, 95000, '2020-01-15');
INSERT INTO employees (first_name, last_name, email, department_id, salary, hire_date) VALUES ('Bob', 'Johnson', 'bob@company.com', 1, 85000, '2021-03-22');
INSERT INTO employees (first_name, last_name, email, department_id, salary, hire_date) VALUES ('Charlie', 'Brown', 'charlie@company.com', 2, 70000, '2022-06-01');
INSERT INTO employees (first_name, last_name, email, department_id, salary, hire_date) VALUES ('David', 'Davis', 'david@company.com', 3, 65000, '2019-11-10');
INSERT INTO employees (first_name, last_name, email, department_id, salary, hire_date) VALUES ('Eve', 'Miller', 'eve@company.com', 4, 80000, '2020-08-30');
INSERT INTO projects (title, description, start_date, end_date, lead_id, status) VALUES ('Cloud Migration', 'Migrating servers to AWS', '2023-01-01', '2023-12-31', 1, 'In Progress');
INSERT INTO projects (title, description, start_date, end_date, lead_id, status) VALUES ('Q3 Marketing Campaign', 'Social media outreach', '2023-07-01', '2023-09-30', 3, 'Planned');
INSERT INTO projects (title, description, start_date, end_date, lead_id, status) VALUES ('Payroll Automation', 'Automating monthly payments', '2023-05-01', '2023-11-01', 5, 'In Progress');
INSERT INTO project_tasks (project_id, task_name, priority, deadline, assigned_to) VALUES (1, 'Backup databases', 1, '2023-02-01 10:00:00', 2);
INSERT INTO project_tasks (project_id, task_name, priority, deadline, assigned_to) VALUES (1, 'Configure VPC', 2, '2023-03-01 17:00:00', 1);
INSERT INTO project_tasks (project_id, task_name, priority, deadline, assigned_to) VALUES (2, 'Design graphics', 1, '2023-07-15 09:00:00', 3);
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'Ensure backup is encrypted.');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 2, 'Encryption enabled successfully.');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (2, 1, 'Need to review security groups.');
INSERT INTO project_assignments (employee_id, project_id, role_description) VALUES (1, 1, 'Technical Lead');
INSERT INTO project_assignments (employee_id, project_id, role_description) VALUES (2, 1, 'SysAdmin');
INSERT INTO project_assignments (employee_id, project_id, role_description) VALUES (3, 2, 'Project Lead');
INSERT INTO project_assignments (employee_id, project_id, role_description) VALUES (5, 3, 'Finance Liaison');
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN budget_limit NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN completion_percentage INTEGER;
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN repository_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN jira_ticket_link VARCHAR(500);
ALTER TABLE departments ADD COLUMN manager_id INTEGER REFERENCES employees(id);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN block_reason TEXT;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN importance_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN is_primary_project BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN allocation_percentage INTEGER;