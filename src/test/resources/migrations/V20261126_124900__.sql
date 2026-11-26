DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS report_user;
DROP USER IF EXISTS app_admin;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(12, 2),
    dept_id INTEGER REFERENCES departments(dept_id),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER DEFAULT 1,
    status VARCHAR(50) DEFAULT 'planned'
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(emp_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    due_date TIMESTAMP,
    estimated_hours NUMERIC(5, 2)
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    project_id INTEGER REFERENCES projects(project_id),
    role VARCHAR(100),
    assigned_on TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES employees(emp_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER report_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON ALL TABLES IN SCHEMA public TO report_user;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO app_admin;

INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (2, 'Marketing', 'Building B', 250000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, salary, dept_id) VALUES (101, 'John', 'Doe', 'jdoe@corp.com', 85000.00, 1);
INSERT INTO employees (emp_id, first_name, last_name, email, salary, dept_id) VALUES (102, 'Jane', 'Smith', 'jsmith@corp.com', 92000.00, 1);
INSERT INTO projects (project_id, project_name, priority_level) VALUES (50, 'System Upgrade', 3);
INSERT INTO tasks (task_id, project_id, title, estimated_hours) VALUES (1001, 50, 'Database Migration', 40.5);
INSERT INTO project_assignments (assignment_id, emp_id, project_id, role) VALUES (1, 101, 50, 'Lead Developer');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE tasks ADD COLUMN severity VARCHAR(20);
ALTER TABLE tasks ADD COLUMN completion_percentage INTEGER;

INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (3, 'HR', 'Building C', 150000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (4, 'Sales', 'Building D', 300000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (5, 'Support', 'Building E', 100000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, salary, dept_id) VALUES (103, 'Alice', 'Brown', 'abrown@corp.com', 65000.00, 2);
INSERT INTO employees (emp_id, first_name, last_name, email, salary, dept_id) VALUES (104, 'Bob', 'White', 'bwhite@corp.com', 70000.00, 3);
INSERT INTO projects (project_id, project_name, priority_level) VALUES (51, 'Q4 Campaign', 2);
INSERT INTO projects (project_id, project_name, priority_level) VALUES (52, 'Cloud Migration', 5);
INSERT INTO tasks (task_id, project_id, title, estimated_hours) VALUES (1002, 51, 'Social Media Ads', 15.0);
INSERT INTO tasks (task_id, project_id, title, estimated_hours) VALUES (1003, 52, 'Cloud Config', 120.0);
INSERT INTO task_comments (comment_id, task_id, author_id, comment_text) VALUES (1, 1001, 101, 'Starting migration');
INSERT INTO task_comments (comment_id, task_id, author_id, comment_text) VALUES (2, 1001, 102, 'Looks good');
INSERT INTO task_comments (comment_id, task_id, author_id, comment_text) VALUES (3, 1002, 103, 'Need budget approval');

ALTER TABLE tasks ADD COLUMN tags TEXT;
ALTER TABLE projects ADD COLUMN owner_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN contact_person VARCHAR(100);
ALTER TABLE employees ADD COLUMN manager_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN active_status BOOLEAN DEFAULT TRUE;

INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (6, 'R&D', 'Lab 1', 1000000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, salary, dept_id) VALUES (105, 'Charlie', 'Green', 'cgreen@corp.com', 95000.00, 6);
INSERT INTO projects (project_id, project_name, priority_level) VALUES (53, 'AI Research', 5);
INSERT INTO tasks (task_id, project_id, title, estimated_hours) VALUES (1004, 53, 'Model Training', 500.0);
INSERT INTO task_comments (comment_id, task_id, author_id, comment_text) VALUES (4, 1004, 105, 'Initiated first epoch');