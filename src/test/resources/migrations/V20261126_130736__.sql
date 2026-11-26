DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS application_manager;
DROP USER IF EXISTS read_only_analyst;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    location TEXT,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    department_id INTEGER REFERENCES departments(department_id),
    rank_level INTEGER DEFAULT 1,
    status TEXT DEFAULT 'full-time'
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name TEXT NOT NULL,
    deadline DATE,
    priority_score INTEGER,
    manager_id INTEGER REFERENCES employees(employee_id),
    department_id INTEGER REFERENCES departments(department_id),
    description TEXT,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title TEXT NOT NULL,
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date TIMESTAMP,
    is_urgent BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    comment_text TEXT,
    author_id INTEGER REFERENCES employees(employee_id),
    post_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    project_id INTEGER REFERENCES projects(project_id),
    role_description TEXT,
    start_date DATE DEFAULT CURRENT_DATE,
    is_lead BOOLEAN DEFAULT FALSE
);

CREATE USER application_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER read_only_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO application_manager;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO application_manager;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO read_only_analyst;

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'Building B', 200000.00);
INSERT INTO departments (name, location, budget) VALUES ('Human Resources', 'Building A', 100000.00);
INSERT INTO departments (name, location, budget) VALUES ('Sales', 'Building C', 300000.00);
INSERT INTO departments (name, location, budget) VALUES ('Support', 'Building B', 150000.00);

INSERT INTO employees (first_name, last_name, email, salary, department_id) VALUES ('John', 'Doe', 'j.doe@company.com', 85000, 1);
INSERT INTO employees (first_name, last_name, email, salary, department_id) VALUES ('Jane', 'Smith', 'j.smith@company.com', 92000, 1);
INSERT INTO employees (first_name, last_name, email, salary, department_id) VALUES ('Alice', 'Johnson', 'a.j@company.com', 75000, 2);
INSERT INTO employees (first_name, last_name, email, salary, department_id) VALUES ('Bob', 'Brown', 'b.brown@company.com', 60000, 3);
INSERT INTO employees (first_name, last_name, email, salary, department_id) VALUES ('Charlie', 'Davis', 'c.davis@company.com', 70000, 4);

INSERT INTO projects (project_name, priority_score, manager_id, department_id) VALUES ('Cloud Migration', 10, 1, 1);
INSERT INTO projects (project_name, priority_score, manager_id, department_id) VALUES ('Q3 Campaign', 8, 3, 2);
INSERT INTO projects (project_name, priority_score, manager_id, department_id) VALUES ('Office Renovation', 5, 4, 3);
INSERT INTO projects (project_name, priority_score, manager_id, department_id) VALUES ('New Market Entry', 9, 5, 4);
INSERT INTO projects (project_name, priority_score, manager_id, department_id) VALUES ('Security Audit', 7, 2, 1);

INSERT INTO project_tasks (project_id, title, assigned_to, estimated_hours) VALUES (1, 'Data Backup', 1, 20);
INSERT INTO project_tasks (project_id, title, assigned_to, estimated_hours) VALUES (1, 'Server Setup', 2, 40);
INSERT INTO project_tasks (project_id, title, assigned_to, estimated_hours) VALUES (2, 'Social Media Post', 3, 5);
INSERT INTO project_tasks (project_id, title, assigned_to, estimated_hours) VALUES (3, 'Layout Review', 4, 10);
INSERT INTO project_tasks (project_id, title, assigned_to, estimated_hours) VALUES (4, 'Competitor Analysis', 5, 30);

ALTER TABLE employees ADD COLUMN phone_number TEXT;
ALTER TABLE employees ADD COLUMN office_room TEXT;
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN priority_level TEXT DEFAULT 'Medium';
ALTER TABLE departments ADD COLUMN manager_name TEXT;
ALTER TABLE project_assignments ADD COLUMN allocation_percentage INTEGER DEFAULT 100;
ALTER TABLE employees ADD COLUMN personal_email TEXT;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN is_read BOOLEAN DEFAULT FALSE;