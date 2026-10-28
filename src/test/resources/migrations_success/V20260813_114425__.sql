DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS company_departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS data_analyst_user;

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    is_active BOOLEAN DEFAULT TRUE,
    salary NUMERIC(15, 2) DEFAULT 0.00,
    department_code VARCHAR(20)
);

CREATE TABLE company_departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    manager_id INTEGER REFERENCES employees(employee_id)
);

CREATE TABLE project_milestones (
    milestone_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255),
    deadline DATE,
    completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    milestone_id INTEGER REFERENCES project_milestones(milestone_id),
    title VARCHAR(255),
    assigned_to INTEGER REFERENCES employees(employee_id),
    priority INTEGER DEFAULT 1,
    description TEXT
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    author_id INTEGER REFERENCES employees(employee_id),
    content TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_name VARCHAR(100),
    allocation_percentage INTEGER DEFAULT 100
);

CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON employees TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager_user;
GRANT SELECT ON employees TO data_analyst_user;
GRANT SELECT ON projects TO data_analyst_user;
GRANT SELECT ON project_tasks TO data_analyst_user;
GRANT SELECT ON project_assignments TO data_analyst_user;

INSERT INTO employees (first_name, last_name, email, salary) VALUES ('John', 'Doe', 'john.doe@corp.com', 75000);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 85000);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Robert', 'Brown', 'robert.brown@corp.com', 65000);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Alice', 'White', 'alice.white@corp.com', 95000);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Charlie', 'Black', 'charlie.black@corp.com', 55000);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Diana', 'Green', 'diana.green@corp.com', 72000);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Edward', 'Blue', 'edward.blue@corp.com', 68000);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Fiona', 'Yellow', 'fiona.yellow@corp.com', 81000);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('George', 'Gray', 'george.gray@corp.com', 60000);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Helen', 'Gold', 'helen.gold@corp.com', 89000);

INSERT INTO company_departments (name, location, budget) VALUES ('Engineering', 'Building A', 500000);
INSERT INTO company_departments (name, location, budget) VALUES ('Marketing', 'Building B', 250000);
INSERT INTO company_departments (name, location, budget) VALUES ('HR', 'Building A', 100000);

INSERT INTO projects (project_name, status, manager_id) VALUES ('Alpha Deployment', 'In Progress', 2);
INSERT INTO projects (project_name, status, manager_id) VALUES ('Beta Optimization', 'Planned', 4);
INSERT INTO projects (project_name, status, manager_id) VALUES ('Gamma Research', 'Completed', 10);

INSERT INTO project_milestones (project_id, title, deadline) VALUES (1, 'Phase 1 Init', '2024-05-01');
INSERT INTO project_milestones (project_id, title, deadline) VALUES (1, 'Phase 2 Testing', '2024-06-01');
INSERT INTO project_milestones (project_id, title, deadline) VALUES (2, 'Requirements', '2024-07-01');

INSERT INTO project_tasks (milestone_id, title, assigned_to, priority) VALUES (1, 'Setup DB', 1, 1);
INSERT INTO project_tasks (milestone_id, title, assigned_to, priority) VALUES (1, 'Setup API', 3, 2);
INSERT INTO project_tasks (milestone_id, title, assigned_to, priority) VALUES (2, 'Load Tests', 5, 1);
INSERT INTO project_tasks (milestone_id, title, assigned_to, priority) VALUES (2, 'UAT', 6, 3);

INSERT INTO project_assignments (project_id, employee_id, role_name) VALUES (1, 1, 'Dev');
INSERT INTO project_assignments (project_id, employee_id, role_name) VALUES (1, 3, 'Lead');
INSERT INTO project_assignments (project_id, employee_id, role_name) VALUES (2, 7, 'QA');
INSERT INTO project_assignments (project_id, employee_id, role_name) VALUES (3, 8, 'Researcher');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE company_departments ADD COLUMN manager_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE employees ADD COLUMN skill_level INTEGER;
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE project_milestones ADD COLUMN progress_pct INTEGER;
ALTER TABLE task_comments ADD COLUMN visibility_level VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN category VARCHAR(50);
ALTER TABLE company_departments ADD COLUMN region VARCHAR(50);
ALTER TABLE project_milestones ADD COLUMN notes TEXT;
ALTER TABLE task_comments ADD COLUMN attachment_path TEXT;
ALTER TABLE employees ADD COLUMN contract_type VARCHAR(50);