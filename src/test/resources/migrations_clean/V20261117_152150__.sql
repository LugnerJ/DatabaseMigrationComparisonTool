DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_user;

CREATE ROLE manager_role;
CREATE ROLE developer_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INT REFERENCES departments(id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE,
    is_active BOOLEAN DEFAULT TRUE,
    salary_grade INT,
    performance_score FLOAT
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    department_id INT REFERENCES departments(id),
    title VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned',
    priority INT
);

CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    employee_id INT REFERENCES employees(id),
    role_assigned VARCHAR(100),
    joined_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    assigned_to INT REFERENCES employees(id),
    description TEXT,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INT,
    actual_hours INT
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INT REFERENCES tasks(id),
    commenter_id INT REFERENCES employees(id),
    comment_text TEXT,
    comment_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    employee_id INT REFERENCES employees(id),
    assignment_type VARCHAR(50),
    is_primary BOOLEAN
);

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO manager_role;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO developer_user;

INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000.00, 'New York');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 250000.00, 'London');
INSERT INTO departments (name, budget, location) VALUES ('HR', 150000.00, 'Berlin');
INSERT INTO departments (name, budget, location) VALUES ('Finance', 300000.00, 'Tokyo');
INSERT INTO departments (name, budget, location) VALUES ('Sales', 400000.00, 'Paris');
INSERT INTO departments (name, budget, location) VALUES ('Support', 100000.00, 'San Francisco');
INSERT INTO departments (name, budget, location) VALUES ('Legal', 200000.00, 'Chicago');
INSERT INTO departments (name, budget, location) VALUES ('Operations', 450000.00, 'Sydney');
INSERT INTO departments (name, budget, location) VALUES ('IT', 600000.00, 'Toronto');
INSERT INTO departments (name, budget, location) VALUES ('Research', 750000.00, 'Seattle');

INSERT INTO employees (department_id, first_name, last_name, email, salary_grade, performance_score) VALUES (1, 'John', 'Doe', 'john.doe@company.com', 5, 4.5);
INSERT INTO employees (department_id, first_name, last_name, email, salary_grade, performance_score) VALUES (1, 'Jane', 'Smith', 'jane.smith@company.com', 6, 4.8);
INSERT INTO employees (department_id, first_name, last_name, email, salary_grade, performance_score) VALUES (2, 'Bob', 'Johnson', 'bob.johnson@company.com', 4, 3.9);
INSERT INTO employees (department_id, first_name, last_name, email, salary_grade, performance_score) VALUES (3, 'Alice', 'Brown', 'alice.brown@company.com', 5, 4.2);
INSERT INTO employees (department_id, first_name, last_name, email, salary_grade, performance_score) VALUES (4, 'Charlie', 'Davis', 'charlie.davis@company.com', 7, 4.9);
INSERT INTO employees (department_id, first_name, last_name, email, salary_grade, performance_score) VALUES (5, 'Eve', 'Wilson', 'eve.wilson@company.com', 4, 4.1);
INSERT INTO employees (department_id, first_name, last_name, email, salary_grade, performance_score) VALUES (6, 'Frank', 'Miller', 'frank.miller@company.com', 3, 3.5);
INSERT INTO employees (department_id, first_name, last_name, email, salary_grade, performance_score) VALUES (7, 'Grace', 'Moore', 'grace.moore@company.com', 6, 4.6);
INSERT INTO employees (department_id, first_name, last_name, email, salary_grade, performance_score) VALUES (8, 'Hank', 'Taylor', 'hank.taylor@company.com', 5, 4.0);
INSERT INTO employees (department_id, first_name, last_name, email, salary_grade, performance_score) VALUES (9, 'Ivy', 'Anderson', 'ivy.anderson@company.com', 7, 4.7);

INSERT INTO projects (department_id, title, status, priority) VALUES (1, 'Cloud Migration', 'in-progress', 1);
INSERT INTO projects (department_id, title, status, priority) VALUES (2, 'Brand Refresh', 'planned', 2);
INSERT INTO projects (department_id, title, status, priority) VALUES (3, 'Policy Update', 'completed', 3);
INSERT INTO projects (department_id, title, status, priority) VALUES (4, 'Budget Audit', 'in-progress', 1);
INSERT INTO projects (department_id, title, status, priority) VALUES (5, 'New Market Entry', 'planned', 2);
INSERT INTO projects (department_id, title, status, priority) VALUES (6, 'Support Tooling', 'in-progress', 3);
INSERT INTO projects (department_id, title, status, priority) VALUES (7, 'Compliance Review', 'planned', 1);
INSERT INTO projects (department_id, title, status, priority) VALUES (8, 'Inventory System', 'in-progress', 2);
INSERT INTO projects (department_id, title, status, priority) VALUES (9, 'Security Hardening', 'planned', 1);
INSERT INTO projects (department_id, title, status, priority) VALUES (10, 'Innovation Lab', 'in-progress', 3);

INSERT INTO tasks (project_id, assigned_to, description, estimated_hours) VALUES (1, 1, 'Setup Database', 20);
INSERT INTO tasks (project_id, assigned_to, description, estimated_hours) VALUES (1, 2, 'Migration Script', 40);
INSERT INTO tasks (project_id, assigned_to, description, estimated_hours) VALUES (2, 3, 'Create Graphics', 30);
INSERT INTO tasks (project_id, assigned_to, description, estimated_hours) VALUES (3, 4, 'Draft Documents', 15);
INSERT INTO tasks (project_id, assigned_to, description, estimated_hours) VALUES (4, 5, 'Review Ledgers', 50);
INSERT INTO tasks (project_id, assigned_to, description, estimated_hours) VALUES (5, 6, 'Market Research', 25);
INSERT INTO tasks (project_id, assigned_to, description, estimated_hours) VALUES (6, 7, 'Ticket System', 35);
INSERT INTO tasks (project_id, assigned_to, description, estimated_hours) VALUES (7, 8, 'Check Regulations', 20);
INSERT INTO tasks (project_id, assigned_to, description, estimated_hours) VALUES (8, 9, 'Stock Tracking', 45);
INSERT INTO tasks (project_id, assigned_to, description, estimated_hours) VALUES (9, 10, 'Penetration Test', 60);

INSERT INTO task_comments (task_id, commenter_id, comment_text) VALUES (1, 1, 'Started working on DB schema');
INSERT INTO task_comments (task_id, commenter_id, comment_text) VALUES (1, 2, 'Reviewing your changes');
INSERT INTO task_comments (task_id, commenter_id, comment_text) VALUES (2, 3, 'Design files are uploaded');
INSERT INTO task_comments (task_id, commenter_id, comment_text) VALUES (3, 4, 'Almost finished with HR docs');
INSERT INTO task_comments (task_id, commenter_id, comment_text) VALUES (4, 5, 'Found discrepancy in budget');
INSERT INTO task_comments (task_id, commenter_id, comment_text) VALUES (5, 6, 'Market trend analysis done');
INSERT INTO task_comments (task_id, commenter_id, comment_text) VALUES (6, 7, 'Fixing UI bugs in support tool');
INSERT INTO task_comments (task_id, commenter_id, comment_text) VALUES (7, 8, 'Legal review phase starting');
INSERT INTO task_comments (task_id, commenter_id, comment_text) VALUES (8, 9, 'Inventory sync enabled');
INSERT INTO task_comments (task_id, commenter_id, comment_text) VALUES (9, 10, 'Security report generated');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE tasks ADD COLUMN severity_level INT;
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN manager_id INT;
ALTER TABLE tasks ADD COLUMN status_update TEXT;
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE projects ADD COLUMN technical_notes TEXT;
ALTER TABLE tasks ADD COLUMN dependency_id INT;