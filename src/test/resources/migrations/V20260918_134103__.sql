DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_details;
DROP TABLE IF EXISTS project_categories;
DROP TABLE IF EXISTS company_employees;
DROP TABLE IF EXISTS department_groups;
DROP USER IF EXISTS service_app_admin;
DROP USER IF EXISTS report_viewer;
CREATE TABLE department_groups (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    internal_code VARCHAR(50) UNIQUE,
    budget_limit NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    modified_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE company_employees (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES department_groups(id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary_grade INTEGER,
    access_level SMALLINT DEFAULT 1
);
CREATE TABLE project_categories (
    id SERIAL PRIMARY KEY,
    category_name VARCHAR(100) NOT NULL,
    priority_level INTEGER
);
CREATE TABLE project_details (
    id SERIAL PRIMARY KEY,
    category_id INTEGER REFERENCES project_categories(id),
    title VARCHAR(500),
    description TEXT,
    start_date DATE,
    end_date DATE,
    status_code VARCHAR(20)
);
CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES project_details(id),
    title VARCHAR(500),
    estimated_hours INTEGER,
    assigned_lead_id INTEGER REFERENCES company_employees(id)
);
CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(id),
    comment_body TEXT,
    author_id INTEGER REFERENCES company_employees(id),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    employee_id INTEGER REFERENCES company_employees(id),
    project_id INTEGER REFERENCES project_details(id),
    role_description VARCHAR(255),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (employee_id, project_id)
);
CREATE USER service_app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE department_groups TO service_app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE company_employees TO service_app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_categories TO service_app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_details TO service_app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_tasks TO service_app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE task_comments TO service_app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_assignments TO service_app_admin;
GRANT SELECT ON TABLE department_groups TO report_viewer;
GRANT SELECT ON TABLE company_employees TO report_viewer;
GRANT SELECT ON TABLE project_categories TO report_viewer;
GRANT SELECT ON TABLE project_details TO report_viewer;
GRANT SELECT ON TABLE project_tasks TO report_viewer;
GRANT SELECT ON TABLE task_comments TO report_viewer;
GRANT SELECT ON TABLE project_assignments TO report_viewer;
INSERT INTO department_groups (name, internal_code, budget_limit) VALUES ('Engineering', 'ENG-001', 500000.00);
INSERT INTO department_groups (name, internal_code, budget_limit) VALUES ('Operations', 'OPS-001', 250000.00);
INSERT INTO department_groups (name, internal_code, budget_limit) VALUES ('Marketing', 'MKT-001', 150000.00);
INSERT INTO department_groups (name, internal_code, budget_limit) VALUES ('Finance', 'FIN-001', 100000.00);
INSERT INTO department_groups (name, internal_code, budget_limit) VALUES ('HR', 'HR-001', 75000.00);
INSERT INTO project_categories (category_name, priority_level) VALUES ('Software Development', 1);
INSERT INTO project_categories (category_name, priority_level) VALUES ('Infrastructure', 2);
INSERT INTO project_categories (category_name, priority_level) VALUES ('Market Research', 3);
INSERT INTO company_employees (department_id, first_name, last_name, email, salary_grade) VALUES (1, 'Alice', 'Smith', 'alice@company.com', 5);
INSERT INTO company_employees (department_id, first_name, last_name, email, salary_grade) VALUES (1, 'Bob', 'Jones', 'bob@company.com', 4);
INSERT INTO company_employees (department_id, first_name, last_name, email, salary_grade) VALUES (2, 'Charlie', 'Brown', 'charlie@company.com', 3);
INSERT INTO project_details (category_id, title, status_code) VALUES (1, 'Migration V2', 'IN_PROGRESS');
INSERT INTO project_details (category_id, title, status_code) VALUES (1, 'API Refactoring', 'PLANNED');
INSERT INTO project_details (category_id, title, status_code) VALUES (2, 'Network Audit', 'PLANNED');
INSERT INTO project_tasks (project_id, title, estimated_hours, assigned_lead_id) VALUES (1, 'Database Schema update', 40, 1);
INSERT INTO project_tasks (project_id, title, estimated_hours, assigned_lead_id) VALUES (1, 'Data integrity check', 20, 2);
INSERT INTO project_tasks (project_id, title, estimated_hours, assigned_lead_id) VALUES (2, 'Endpoint documentation', 10, 1);
INSERT INTO task_comments (task_id, comment_body, author_id) VALUES (1, 'Needs more review', 1);
INSERT INTO task_comments (task_id, comment_body, author_id) VALUES (2, 'Data cleanup started', 2);
INSERT INTO project_assignments (employee_id, project_id, role_description) VALUES (1, 1, 'Lead Developer');
INSERT INTO project_assignments (employee_id, project_id, role_description) VALUES (2, 1, 'QA Engineer');
INSERT INTO project_assignments (employee_id, project_id, role_description) VALUES (3, 3, 'Network Analyst');
ALTER TABLE company_employees ADD COLUMN IF NOT EXISTS phone_number VARCHAR(20);
ALTER TABLE company_employees ADD COLUMN IF NOT EXISTS office_location VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS is_urgent BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS deadline_date DATE;
ALTER TABLE project_details ADD COLUMN IF NOT EXISTS manager_id INTEGER REFERENCES company_employees(id);
ALTER TABLE project_details ADD COLUMN IF NOT EXISTS documentation_url VARCHAR(500);
ALTER TABLE department_groups ADD COLUMN IF NOT EXISTS region_code VARCHAR(10);
ALTER TABLE department_groups ADD COLUMN IF NOT EXISTS supervisor_id INTEGER REFERENCES company_employees(id);
ALTER TABLE project_categories ADD COLUMN IF NOT EXISTS requires_approval BOOLEAN DEFAULT TRUE;
ALTER TABLE project_categories ADD COLUMN IF NOT EXISTS archive_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS parent_comment_id INTEGER REFERENCES task_comments(id);
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS reaction_code VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS end_date DATE;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS is_primary BOOLEAN DEFAULT TRUE;