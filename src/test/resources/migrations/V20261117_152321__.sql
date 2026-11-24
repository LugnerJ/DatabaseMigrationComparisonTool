DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS task_history;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary INTEGER,
    dept_id INTEGER REFERENCES departments(dept_id),
    job_title VARCHAR(100),
    manager_id INTEGER REFERENCES employees(emp_id),
    performance_rating INTEGER
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(20),
    priority INTEGER,
    dept_id INTEGER REFERENCES departments(dept_id)
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(200) NOT NULL,
    description TEXT,
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date TIMESTAMP WITH TIME ZONE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    severity VARCHAR(20)
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    comment_text TEXT,
    comment_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE task_history (
    history_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    changed_by INTEGER REFERENCES employees(emp_id),
    change_description TEXT,
    change_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role VARCHAR(50),
    is_lead BOOLEAN DEFAULT FALSE,
    assigned_date DATE DEFAULT CURRENT_DATE
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO project_manager;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO developer_user;
GRANT INSERT, UPDATE ON tasks, task_comments, task_history TO developer_user;

CREATE INDEX idx_emp_dept ON employees(dept_id);
CREATE INDEX idx_tasks_project ON tasks(project_id);
CREATE INDEX idx_tasks_assigned ON tasks(assigned_to);
CREATE INDEX idx_projects_status ON projects(status);
CREATE INDEX idx_project_assignments_emp ON project_assignments(emp_id);
CREATE INDEX idx_employees_email ON employees(email);
CREATE INDEX idx_tasks_due_date ON tasks(due_date);
CREATE INDEX idx_comments_task ON task_comments(task_id);

INSERT INTO departments (dept_name, location, budget) VALUES ('Engineering', 'Building A', 5000000.00);
INSERT INTO departments (dept_name, location, budget) VALUES ('HR', 'Building B', 1000000.00);
INSERT INTO departments (dept_name, location, budget) VALUES ('Sales', 'Building C', 2500000.00);

INSERT INTO employees (first_name, last_name, email, hire_date, salary, dept_id, job_title) VALUES ('John', 'Doe', 'john.doe@corp.com', '2020-01-15', 85000, 1, 'Senior Engineer');
INSERT INTO employees (first_name, last_name, email, hire_date, salary, dept_id, job_title) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', '2019-03-22', 95000, 1, 'Lead Engineer');
INSERT INTO employees (first_name, last_name, email, hire_date, salary, dept_id, job_title) VALUES ('Alice', 'Brown', 'alice.brown@corp.com', '2021-06-01', 60000, 2, 'HR Specialist');

INSERT INTO projects (project_name, description, status, priority, dept_id) VALUES ('Database Migration', 'Migrate old systems', 'In Progress', 1, 1);
INSERT INTO projects (project_name, description, status, priority, dept_id) VALUES ('UI Overhaul', 'Modernize interface', 'Planned', 2, 1);

INSERT INTO tasks (project_id, title, assigned_to, severity) VALUES (1, 'Schema Design', 2, 'High');
INSERT INTO tasks (project_id, title, assigned_to, severity) VALUES (1, 'Data Backup', 1, 'Critical');

INSERT INTO project_assignments (project_id, emp_id, role, is_lead) VALUES (1, 2, 'Lead Developer', TRUE);
INSERT INTO project_assignments (project_id, emp_id, role, is_lead) VALUES (1, 1, 'Developer', FALSE);

INSERT INTO task_comments (task_id, emp_id, comment_text) VALUES (1, 2, 'Starting the schema design phase today.');
INSERT INTO task_comments (task_id, emp_id, comment_text) VALUES (2, 1, 'Ensuring all data is consistent before migration.');

ALTER TABLE departments ALTER COLUMN dept_name SET STORAGE EXTENDED;
ALTER TABLE employees ALTER COLUMN email SET STORAGE MAIN;
ALTER TABLE projects ALTER COLUMN description SET STORAGE EXTERNAL;
ALTER TABLE tasks ALTER COLUMN description SET STORAGE EXTERNAL;
ALTER TABLE task_comments ALTER COLUMN comment_text SET STORAGE EXTERNAL;

INSERT INTO task_history (task_id, changed_by, change_description) VALUES (1, 2, 'Task created by project lead');
INSERT INTO task_history (task_id, changed_by, change_description) VALUES (2, 1, 'Initial backup scheduled');