DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS company_departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS service_app;
DROP USER IF EXISTS data_analyst;
CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE company_departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    manager_id INT REFERENCES employees(employee_id),
    location_code VARCHAR(10)
);
CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50)
);
CREATE TABLE project_tasks (
    task_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_description TEXT,
    priority INT,
    assigned_to INT REFERENCES employees(employee_id),
    due_date TIMESTAMP
);
CREATE TABLE task_comments (
    comment_id INT PRIMARY KEY,
    task_id INT REFERENCES project_tasks(task_id),
    author_id INT REFERENCES employees(employee_id),
    comment_body TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    employee_id INT REFERENCES employees(employee_id),
    role_description VARCHAR(100),
    hours_allocated INT
);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary) VALUES (1, 'Alice', 'Smith', 'alice@company.com', '2020-01-15', 85000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary) VALUES (2, 'Bob', 'Jones', 'bob@company.com', '2021-03-22', 72000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary) VALUES (3, 'Charlie', 'Brown', 'charlie@company.com', '2019-11-01', 95000.00);
INSERT INTO company_departments (department_id, department_name, manager_id, location_code) VALUES (10, 'Engineering', 3, 'NYC');
INSERT INTO company_departments (department_id, department_name, manager_id, location_code) VALUES (20, 'Marketing', 1, 'LA');
INSERT INTO projects (project_id, project_name, start_date, end_date, budget, status) VALUES (101, 'Cloud Migration', '2023-01-01', '2023-12-31', 500000.00, 'IN_PROGRESS');
INSERT INTO projects (project_id, project_name, start_date, end_date, budget, status) VALUES (102, 'Data Analytics', '2023-06-01', '2024-06-01', 250000.00, 'PLANNED');
INSERT INTO project_tasks (task_id, project_id, task_description, priority, assigned_to, due_date) VALUES (1, 101, 'Setup Database Clusters', 1, 3, '2023-05-20 17:00:00');
INSERT INTO project_tasks (task_id, project_id, task_description, priority, assigned_to, due_date) VALUES (2, 101, 'Refactor API Gateway', 2, 2, '2023-08-15 17:00:00');
INSERT INTO task_comments (comment_id, task_id, author_id, comment_body) VALUES (1, 1, 3, 'Infrastructure setup requires high availability configuration.');
INSERT INTO task_comments (comment_id, task_id, author_id, comment_body) VALUES (2, 2, 2, 'Starting on the gateway endpoints next week.');
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_description, hours_allocated) VALUES (1, 101, 1, 'Technical Lead', 160);
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_description, hours_allocated) VALUES (2, 102, 2, 'Analyst', 80);
GRANT SELECT, INSERT, UPDATE ON employees TO service_app;
GRANT SELECT, INSERT, UPDATE ON company_departments TO service_app;
GRANT SELECT, INSERT, UPDATE ON projects TO service_app;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO service_app;
GRANT SELECT, INSERT, UPDATE ON task_comments TO service_app;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO service_app;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON company_departments TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;
GRANT SELECT ON task_comments TO data_analyst;
GRANT SELECT ON project_assignments TO data_analyst;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN department_id INT;
ALTER TABLE employees ADD COLUMN manager_id INT;
ALTER TABLE projects ADD COLUMN last_reviewed_by INT;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INT;
ALTER TABLE project_tasks ADD COLUMN completed_at TIMESTAMP;
ALTER TABLE task_comments ADD COLUMN importance_level INT;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE employees ALTER COLUMN first_name SET DATA TYPE VARCHAR(150);
ALTER TABLE projects ALTER COLUMN budget SET DATA TYPE NUMERIC(18, 2);
ALTER TABLE task_comments ALTER COLUMN comment_body SET DATA TYPE TEXT;
ALTER TABLE employees RENAME COLUMN salary TO base_compensation;
ALTER TABLE projects RENAME COLUMN budget TO allocated_budget;
ALTER TABLE project_tasks RENAME COLUMN task_description TO summary;
ALTER TABLE company_departments RENAME TO corporate_divisions;
ALTER TABLE employees ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE projects ADD COLUMN region_id INT;
ALTER TABLE projects ADD COLUMN priority_level INT;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN blocker_id INT;
ALTER TABLE project_tasks ADD COLUMN quality_score INT;
ALTER TABLE project_tasks ADD COLUMN sprint_id INT;
ALTER TABLE task_comments ADD COLUMN edited_at TIMESTAMP;
ALTER TABLE task_comments ADD COLUMN visibility_mode VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN active_status VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN last_updated_by INT;
ALTER TABLE employees ADD COLUMN personal_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE projects ADD COLUMN steering_committee_lead INT;
ALTER TABLE projects ADD COLUMN architectural_style VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN is_automated BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN retry_count INT;
ALTER TABLE task_comments ADD COLUMN reaction_code VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN billing_rate NUMERIC(10, 2);
ALTER TABLE employees ADD COLUMN secondary_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN employment_type VARCHAR(20);
ALTER TABLE projects ADD COLUMN vendor_contact_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN dependency_graph_path TEXT;
ALTER TABLE task_comments ADD COLUMN pinned_status BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN cost_center_code VARCHAR(20);