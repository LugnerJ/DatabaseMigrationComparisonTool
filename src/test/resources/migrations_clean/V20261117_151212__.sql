DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS system_auditor;
CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    salary INTEGER,
    hire_date DATE,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    priority SMALLINT
);
CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255),
    description TEXT,
    due_date DATE,
    assigned_to INTEGER REFERENCES employees(employee_id)
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    project_id INTEGER REFERENCES projects(project_id),
    role_name VARCHAR(100),
    assigned_date TIMESTAMP
);
CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    author_id INTEGER REFERENCES employees(employee_id),
    comment_body TEXT,
    commented_at TIMESTAMP
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER system_auditor WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON task_comments TO project_manager;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO system_auditor;
ALTER TABLE departments ADD COLUMN description_text TEXT;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(100);
ALTER TABLE projects ADD COLUMN sponsor_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN estimated_cost INTEGER;
ALTER TABLE project_tasks ADD COLUMN priority_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN status_flag BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN workload_percentage INTEGER;
ALTER TABLE project_assignments ADD COLUMN manager_approval BOOLEAN;
ALTER TABLE task_comments ADD COLUMN visibility_level INTEGER;
ALTER TABLE task_comments ADD COLUMN attachment_ref VARCHAR(255);
INSERT INTO departments VALUES (1, 'Engineering', 500000.00, 'Building A', CURRENT_TIMESTAMP, 'Core Development', 'ENG-001');
INSERT INTO departments VALUES (2, 'Marketing', 250000.00, 'Building B', CURRENT_TIMESTAMP, 'Brand Strategy', 'MKT-001');
INSERT INTO employees VALUES (101, 1, 'John', 'Doe', 'john.doe@example.com', 95000, '2020-01-15', TRUE, 'Edward', 'AB123456');
INSERT INTO employees VALUES (102, 1, 'Jane', 'Smith', 'jane.smith@example.com', 98000, '2019-03-22', TRUE, 'Marie', 'CD789012');
INSERT INTO projects VALUES (500, 'Cloud Migration', '2023-01-01', '2024-01-01', 1, 'TechCorp', 150000);
INSERT INTO projects VALUES (501, 'New Brand Launch', '2023-06-01', '2023-12-31', 2, 'Global Market', 75000);
INSERT INTO project_tasks VALUES (1001, 500, 'Setup Servers', 'Provision AWS instances', '2023-02-01', 101, 1, TRUE);
INSERT INTO project_tasks VALUES (1002, 500, 'Database Schema', 'Design migration scripts', '2023-02-15', 102, 1, TRUE);
INSERT INTO project_assignments VALUES (9001, 101, 500, 'Lead Architect', CURRENT_TIMESTAMP, 100, TRUE);
INSERT INTO project_assignments VALUES (9002, 102, 500, 'DB Engineer', CURRENT_TIMESTAMP, 100, TRUE);
INSERT INTO task_comments VALUES (8001, 1001, 101, 'Initial phase complete', CURRENT_TIMESTAMP, 1, 'doc_001.pdf');
INSERT INTO task_comments VALUES (8002, 1002, 102, 'Refining index strategy', CURRENT_TIMESTAMP, 1, 'doc_002.pdf');
ALTER TABLE departments ALTER COLUMN name SET NOT NULL;
ALTER TABLE employees ALTER COLUMN email SET NOT NULL;
ALTER TABLE projects ALTER COLUMN name SET NOT NULL;
ALTER TABLE project_tasks ALTER COLUMN title SET NOT NULL;
ALTER TABLE project_assignments ALTER COLUMN role_name SET NOT NULL;
ALTER TABLE task_comments ALTER COLUMN comment_body SET NOT NULL;
ALTER TABLE departments ADD COLUMN region_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN office_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN project_owner VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN entry_mode VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE departments ALTER COLUMN region_code SET DEFAULT 'NA';
ALTER TABLE employees ALTER COLUMN office_phone SET DEFAULT 'N/A';
ALTER TABLE projects ALTER COLUMN project_owner SET DEFAULT 'Unknown';
ALTER TABLE project_tasks ALTER COLUMN complexity_score SET DEFAULT 0;
ALTER TABLE project_assignments ALTER COLUMN entry_mode SET DEFAULT 'Manual';
ALTER TABLE task_comments ALTER COLUMN ip_address SET DEFAULT '127.0.0.1'