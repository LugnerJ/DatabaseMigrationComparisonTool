DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer;
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary INTEGER,
    status VARCHAR(50)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    priority INTEGER,
    manager_id INTEGER REFERENCES employees(emp_id),
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(500),
    description TEXT,
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date TIMESTAMP,
    status VARCHAR(50)
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    author_id INTEGER REFERENCES employees(emp_id),
    content TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(emp_id),
    role_name VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
INSERT INTO departments (name, office_location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, office_location, budget) VALUES ('Marketing', 'Building B', 250000.00);
INSERT INTO departments (name, office_location, budget) VALUES ('Human Resources', 'Building C', 150000.00);
INSERT INTO employees (first_name, last_name, email, dept_id, hire_date, salary, status) VALUES ('John', 'Doe', 'john.doe@corp.com', 1, '2020-01-10', 85000, 'active');
INSERT INTO employees (first_name, last_name, email, dept_id, hire_date, salary, status) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 1, '2021-05-15', 95000, 'active');
INSERT INTO employees (first_name, last_name, email, dept_id, hire_date, salary, status) VALUES ('Alice', 'Brown', 'alice.brown@corp.com', 2, '2019-03-22', 70000, 'active');
INSERT INTO projects (project_name, start_date, end_date, priority, manager_id, is_active) VALUES ('Cloud Migration', '2023-01-01', '2023-12-31', 1, 2, TRUE);
INSERT INTO projects (project_name, start_date, end_date, priority, manager_id, is_active) VALUES ('Global Branding', '2023-06-01', '2024-06-01', 2, 3, TRUE);
INSERT INTO project_tasks (project_id, title, description, assigned_to, due_date, status) VALUES (1, 'Refactor Auth', 'Rewrite authentication logic', 1, '2023-08-01', 'in-progress');
INSERT INTO project_tasks (project_id, title, description, assigned_to, due_date, status) VALUES (1, 'Database Migration', 'Migrate to PG 16', 2, '2023-09-01', 'pending');
INSERT INTO project_tasks (project_id, title, description, assigned_to, due_date, status) VALUES (2, 'Social Media Campaign', 'Define campaign KPIs', 3, '2023-10-01', 'pending');
INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 2, 'Initial review of the auth module completed.');
INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 1, 'Will start working on the refactoring tomorrow.');
INSERT INTO task_comments (task_id, author_id, content) VALUES (2, 2, 'Checking environment compatibility.');
INSERT INTO project_assignments (project_id, employee_id, role_name) VALUES (1, 1, 'Backend Developer');
INSERT INTO project_assignments (project_id, employee_id, role_name) VALUES (1, 2, 'Lead Architect');
INSERT INTO project_assignments (project_id, employee_id, role_name) VALUES (2, 3, 'Marketing Lead');
GRANT SELECT ON ALL TABLES IN SCHEMA public TO developer;
GRANT INSERT, UPDATE, DELETE ON project_tasks TO developer;
GRANT INSERT, UPDATE, DELETE ON task_comments TO developer;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO project_manager;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN personal_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN office_floor INTEGER;
ALTER TABLE employees ADD COLUMN work_station_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN currency_code VARCHAR(3);
ALTER TABLE projects ADD COLUMN documentation_url TEXT;
ALTER TABLE projects ADD COLUMN stakeholder_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN technical_debt_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_flagged BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN blocker_dependency_id INTEGER;
ALTER TABLE task_comments ADD COLUMN is_private BOOLEAN;
ALTER TABLE task_comments ADD COLUMN edit_count INTEGER;
ALTER TABLE task_comments ADD COLUMN reaction_code VARCHAR(10);
ALTER TABLE task_comments ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE task_comments ADD COLUMN session_id VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN skill_level VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN certification_id VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN bonus_percentage NUMERIC(5, 2);
ALTER TABLE project_assignments ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN clearance_level VARCHAR(50);
ALTER TABLE departments ADD COLUMN regional_head_id INTEGER;
ALTER TABLE departments ADD COLUMN established_date DATE;
ALTER TABLE departments ADD COLUMN tax_id VARCHAR(100);
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE departments ADD COLUMN iso_code VARCHAR(10);