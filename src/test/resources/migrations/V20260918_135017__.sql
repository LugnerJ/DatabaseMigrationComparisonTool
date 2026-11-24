DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS report_generator;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    department_id INTEGER REFERENCES departments(department_id),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    priority INTEGER DEFAULT 1,
    description TEXT
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(employee_id),
    title VARCHAR(255) NOT NULL,
    status VARCHAR(50) DEFAULT 'OPEN',
    due_date TIMESTAMP
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES employees(employee_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_title VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER report_generator WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON ALL TABLES IN SCHEMA public TO report_generator;
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO data_analyst;

INSERT INTO departments (department_name, budget, location) VALUES ('Engineering', 500000.00, 'Building A');
INSERT INTO departments (department_name, budget, location) VALUES ('Human Resources', 150000.00, 'Building B');
INSERT INTO departments (department_name, budget, location) VALUES ('Marketing', 250000.00, 'Building C');
INSERT INTO departments (department_name, budget, location) VALUES ('Sales', 300000.00, 'Building D');
INSERT INTO departments (department_name, budget, location) VALUES ('Operations', 400000.00, 'Building E');

INSERT INTO employees (first_name, last_name, email, department_id) VALUES ('John', 'Doe', 'john.doe@corp.com', 1);
INSERT INTO employees (first_name, last_name, email, department_id) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 1);
INSERT INTO employees (first_name, last_name, email, department_id) VALUES ('Alice', 'Johnson', 'alice.j@corp.com', 2);
INSERT INTO employees (first_name, last_name, email, department_id) VALUES ('Bob', 'Brown', 'bob.b@corp.com', 3);
INSERT INTO employees (first_name, last_name, email, department_id) VALUES ('Charlie', 'Davis', 'charlie.d@corp.com', 4);

INSERT INTO projects (project_name, start_date, priority, description) VALUES ('Cloud Migration', '2023-01-01', 1, 'Moving internal servers to cloud');
INSERT INTO projects (project_name, start_date, priority, description) VALUES ('Employee Portal', '2023-02-15', 2, 'Centralized HR interface');
INSERT INTO projects (project_name, start_date, priority, description) VALUES ('Market Research', '2023-03-10', 3, 'Analyze Q3 trends');

INSERT INTO tasks (project_id, assigned_to, title, status) VALUES (1, 1, 'Setup VPC', 'COMPLETED');
INSERT INTO tasks (project_id, assigned_to, title, status) VALUES (1, 2, 'Database Migration', 'IN_PROGRESS');
INSERT INTO tasks (project_id, assigned_to, title, status) VALUES (2, 3, 'Requirement Gathering', 'PENDING');
INSERT INTO tasks (project_id, assigned_to, title, status) VALUES (3, 4, 'Competitor Analysis', 'IN_PROGRESS');

INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 2, 'VPC configuration finished successfully.');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (2, 1, 'Migration started.');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (4, 4, 'Research looks promising.');

ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN manager_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(100);
ALTER TABLE tasks ADD COLUMN difficulty_score INTEGER DEFAULT 0;
ALTER TABLE tasks ADD COLUMN estimated_hours DECIMAL(5,2);
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);

UPDATE projects SET progress_percentage = 100 WHERE project_id = 1;
UPDATE projects SET progress_percentage = 45 WHERE project_id = 2;
UPDATE projects SET progress_percentage = 10 WHERE project_id = 3;
UPDATE tasks SET difficulty_score = 5, estimated_hours = 20.5 WHERE task_id = 1;
UPDATE tasks SET difficulty_score = 8, estimated_hours = 40.0 WHERE task_id = 2;
UPDATE tasks SET difficulty_score = 3, estimated_hours = 10.0 WHERE task_id = 3;
UPDATE tasks SET difficulty_score = 6, estimated_hours = 15.5 WHERE task_id = 4;

ALTER TABLE employees ALTER COLUMN phone_number SET DEFAULT 'N/A';
ALTER TABLE departments ALTER COLUMN internal_code SET DEFAULT 'DEPT-000';
ALTER TABLE projects ALTER COLUMN category SET DEFAULT 'General';
ALTER TABLE projects ALTER COLUMN project_name SET DATA TYPE VARCHAR(500);
ALTER TABLE employees ALTER COLUMN last_name SET DATA TYPE VARCHAR(150);

INSERT INTO project_assignments (project_id, employee_id, role_title) VALUES (1, 1, 'Lead Engineer');
INSERT INTO project_assignments (project_id, employee_id, role_title) VALUES (1, 2, 'Database Admin');
INSERT INTO project_assignments (project_id, employee_id, role_title) VALUES (2, 3, 'HR Lead');
INSERT INTO project_assignments (project_id, employee_id, role_title) VALUES (3, 4, 'Marketing Specialist');
INSERT INTO project_assignments (project_id, employee_id, role_title) VALUES (2, 5, 'Consultant');

ALTER TABLE departments ALTER COLUMN budget SET DATA TYPE NUMERIC(20, 2);
ALTER TABLE tasks ALTER COLUMN status SET DEFAULT 'OPEN';
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN importance_level INTEGER DEFAULT 1;

UPDATE tasks SET status = 'IN_PROGRESS' WHERE status = 'IN_PROGRESS';
UPDATE employees SET is_active = TRUE WHERE is_active IS NULL;
UPDATE projects SET category = 'IT' WHERE project_id = 1;
UPDATE projects SET category = 'HR' WHERE project_id = 2;
UPDATE projects SET category = 'Marketing' WHERE project_id = 3;

ALTER TABLE employees ALTER COLUMN email TYPE VARCHAR(320);
ALTER TABLE projects ALTER COLUMN description TYPE VARCHAR(2000);
ALTER TABLE tasks ALTER COLUMN title TYPE VARCHAR(500);
ALTER TABLE task_comments ALTER COLUMN comment_text TYPE VARCHAR(4000);
ALTER TABLE departments ALTER COLUMN location TYPE VARCHAR(250);

ALTER TABLE employees ADD COLUMN job_title VARCHAR(100);
ALTER TABLE projects ADD COLUMN is_public BOOLEAN DEFAULT TRUE;
ALTER TABLE task_comments ADD COLUMN updated_at TIMESTAMP;
ALTER TABLE tasks ADD COLUMN created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;

UPDATE employees SET job_title = 'Senior Developer' WHERE employee_id = 1;
UPDATE employees SET job_title = 'Database Engineer' WHERE employee_id = 2;
UPDATE employees SET job_title = 'HR Manager' WHERE employee_id = 3;
UPDATE employees SET job_title = 'Marketing Lead' WHERE employee_id = 4;
UPDATE employees SET job_title = 'Operations Analyst' WHERE employee_id = 5;