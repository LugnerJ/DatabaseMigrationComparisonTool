DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS company_departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS developer_user;
DROP USER IF EXISTS manager_user;

CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    is_active BOOLEAN DEFAULT TRUE,
    job_title VARCHAR(100),
    salary INTEGER,
    department_id INTEGER
);

CREATE TABLE company_departments (
    department_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location_city VARCHAR(100),
    budget NUMERIC(15, 2)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description TEXT
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    priority_score INTEGER
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    author_id INTEGER REFERENCES employees(employee_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    department_id INTEGER REFERENCES company_departments(department_id),
    assignment_date DATE DEFAULT CURRENT_DATE
);

INSERT INTO company_departments (dept_name, location_city, budget) VALUES ('Engineering', 'New York', 5000000.00);
INSERT INTO company_departments (dept_name, location_city, budget) VALUES ('Marketing', 'San Francisco', 2500000.00);
INSERT INTO employees (first_name, last_name, email, job_title, salary, department_id) VALUES ('Alice', 'Smith', 'alice@company.com', 'Senior Engineer', 120000, 1);
INSERT INTO employees (first_name, last_name, email, job_title, salary, department_id) VALUES ('Bob', 'Jones', 'bob@company.com', 'Manager', 150000, 1);
INSERT INTO projects (project_id, project_name, start_date, priority_level) VALUES (1, 'Migration Alpha', '2023-01-01', 1);
INSERT INTO projects (project_id, project_name, start_date, priority_level) VALUES (2, 'Migration Beta', '2023-01-01', 1);
INSERT INTO projects (project_id, project_name, start_date, priority_level) VALUES (3, 'Migration Gamma', '2023-01-01', 1);
INSERT INTO project_tasks (project_id, task_name, priority_score) VALUES (1, 'Schema Cleanup', 10);
INSERT INTO project_tasks (project_id, task_name, priority_score) VALUES (1, 'Data Indexing', 5);
INSERT INTO project_tasks (project_id, task_name, priority_score) VALUES (1, 'User Migration', 8);
INSERT INTO project_tasks (project_id, task_name, priority_score) VALUES (1, 'Cleanup Old Data', 2);
INSERT INTO project_tasks (project_id, task_name, priority_score) VALUES (2, 'Backup Files', 9);
INSERT INTO project_tasks (project_id, task_name, priority_score) VALUES (2, 'Verify Checksums', 7);
INSERT INTO project_tasks (project_id, task_name, priority_score) VALUES (2, 'Update Documentation', 3);
INSERT INTO project_tasks (project_id, task_name, priority_score) VALUES (2, 'Node Scaling', 6);
INSERT INTO project_tasks (project_id, task_name, priority_score) VALUES (3, 'Security Patch', 10);
INSERT INTO project_tasks (project_id, task_name, priority_score) VALUES (3, 'SSL Config', 4);

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO developer_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO manager_user;

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address_line1 VARCHAR(255);
ALTER TABLE employees ADD COLUMN address_line2 VARCHAR(255);
ALTER TABLE employees ADD COLUMN zip_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN country VARCHAR(50);
ALTER TABLE employees ADD COLUMN personal_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN project_manager_id INTEGER;
ALTER TABLE projects ADD COLUMN status_code INTEGER;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN risk_factor INTEGER;
ALTER TABLE projects ADD COLUMN technology_stack VARCHAR(500);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN;
ALTER TABLE projects ADD COLUMN git_repository_url VARCHAR(500);
ALTER TABLE company_departments ADD COLUMN manager_id INTEGER;
ALTER TABLE company_departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE company_departments ADD COLUMN is_active BOOLEAN;
ALTER TABLE company_departments ADD COLUMN floor_number INTEGER;
ALTER TABLE company_departments ADD COLUMN office_number VARCHAR(10);
ALTER TABLE company_departments ADD COLUMN contact_extension VARCHAR(10);
ALTER TABLE task_comments ADD COLUMN reaction_code INTEGER;
ALTER TABLE task_comments ADD COLUMN is_pinned BOOLEAN;
ALTER TABLE task_comments ADD COLUMN is_edited BOOLEAN;
ALTER TABLE task_comments ADD COLUMN attachment_id INTEGER;
ALTER TABLE task_comments ADD COLUMN visibility_level INTEGER;
ALTER TABLE task_comments ADD COLUMN sentiment_score NUMERIC(3, 2);
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(11);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN license_number VARCHAR(50);
ALTER TABLE projects ADD COLUMN audit_log_active BOOLEAN;
ALTER TABLE projects ADD COLUMN primary_language VARCHAR(50);
ALTER TABLE projects ADD COLUMN secondary_language VARCHAR(50);
ALTER TABLE projects ADD COLUMN deployment_environment VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN blockers_count INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20)