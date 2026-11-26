DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS analyst_user;
DROP ROLE IF EXISTS manager_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE,
    salary INTEGER,
    active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    department_id INTEGER REFERENCES departments(id)
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    priority INTEGER,
    estimated_hours INTEGER,
    due_date DATE
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    comment_body TEXT,
    author_name VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    employee_id INTEGER REFERENCES employees(id),
    project_id INTEGER REFERENCES projects(id),
    role_name VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (employee_id, project_id)
);

CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO manager_user;

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, location, budget) VALUES ('Human Resources', 'Building B', 150000.00);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'Building C', 250000.00);
INSERT INTO departments (name, location, budget) VALUES ('Sales', 'Building D', 300000.00);
INSERT INTO departments (name, location, budget) VALUES ('Research', 'Building E', 1000000.00);

INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('John', 'Doe', 'john.doe@corp.com', 1, '2020-01-15', 85000);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 1, '2019-03-22', 92000);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Alice', 'Brown', 'alice.brown@corp.com', 2, '2021-06-10', 65000);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Bob', 'White', 'bob.white@corp.com', 3, '2022-09-01', 70000);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Charlie', 'Green', 'charlie.green@corp.com', 4, '2018-11-12', 75000);

INSERT INTO projects (title, description, start_date, status, department_id) VALUES ('Cloud Migration', 'Move data to AWS', '2023-01-01', 'Active', 1);
INSERT INTO projects (title, description, start_date, status, department_id) VALUES ('Hiring Drive', 'Recruit new staff', '2023-02-01', 'Planning', 2);
INSERT INTO projects (title, description, start_date, status, department_id) VALUES ('Product Launch', 'Launch new software', '2023-03-01', 'In Progress', 3);
INSERT INTO projects (title, description, start_date, status, department_id) VALUES ('Market Expansion', 'Expand to EU', '2023-04-01', 'Active', 4);
INSERT INTO projects (title, description, start_date, status, department_id) VALUES ('Quantum Computing', 'Research project', '2023-05-01', 'Active', 5);

INSERT INTO tasks (project_id, title, priority, estimated_hours, due_date) VALUES (1, 'Setup VPC', 1, 40, '2023-02-15');
INSERT INTO tasks (project_id, title, priority, estimated_hours, due_date) VALUES (1, 'Migrate RDS', 2, 80, '2023-03-01');
INSERT INTO tasks (project_id, title, priority, estimated_hours, due_date) VALUES (2, 'Review Resumes', 1, 20, '2023-02-20');
INSERT INTO tasks (project_id, title, priority, estimated_hours, due_date) VALUES (3, 'Create Ad Copy', 1, 10, '2023-03-15');
INSERT INTO tasks (project_id, title, priority, estimated_hours, due_date) VALUES (5, 'Simulation', 3, 200, '2023-06-01');

INSERT INTO task_comments (task_id, comment_body, author_name) VALUES (1, 'Started work', 'John Doe');
INSERT INTO task_comments (task_id, comment_body, author_name) VALUES (1, 'Completed', 'Jane Smith');
INSERT INTO task_comments (task_id, comment_body, author_name) VALUES (2, 'Waiting for permissions', 'John Doe');
INSERT INTO task_comments (task_id, comment_body, author_name) VALUES (3, 'Pending review', 'Alice Brown');
INSERT INTO task_comments (task_id, comment_body, author_name) VALUES (5, 'Complexity is high', 'Bob White');

INSERT INTO project_assignments (employee_id, project_id, role_name) VALUES (1, 1, 'Lead Engineer');
INSERT INTO project_assignments (employee_id, project_id, role_name) VALUES (2, 1, 'Cloud Architect');
INSERT INTO project_assignments (employee_id, project_id, role_name) VALUES (3, 2, 'Recruiter');
INSERT INTO project_assignments (employee_id, project_id, role_name) VALUES (4, 3, 'Marketing Manager');
INSERT INTO project_assignments (employee_id, project_id, role_name) VALUES (5, 5, 'Researcher');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE tasks ADD COLUMN assigned_to_employee_id INTEGER REFERENCES employees(id);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN manager_id INTEGER REFERENCES employees(id);
ALTER TABLE project_assignments ADD COLUMN cost_center VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN billable BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN owner_id INTEGER REFERENCES employees(id);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE tasks ADD COLUMN dependency_task_id INTEGER REFERENCES tasks(id);
ALTER TABLE task_comments ADD COLUMN visibility_level VARCHAR(20);
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE employees ADD COLUMN nationality VARCHAR(50);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE tasks ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN edited_at TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN contract_id VARCHAR(50);