DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS editor_user;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    office_location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    phone_number VARCHAR(50),
    hire_date DATE,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE,
    job_title VARCHAR(100)
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INTEGER DEFAULT 1,
    description TEXT
);
CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES employees(id),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER
);
CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(id),
    author_id INTEGER REFERENCES employees(id),
    comment_text TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    employee_id INTEGER REFERENCES employees(id),
    project_id INTEGER REFERENCES projects(id),
    role_description VARCHAR(255),
    PRIMARY KEY (employee_id, project_id)
);
CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE editor_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO editor_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO editor_user;
GRANT SELECT, INSERT ON task_comments TO editor_user;
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(255);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(50);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(100);
ALTER TABLE employees ADD COLUMN residency_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN allergies TEXT;
ALTER TABLE departments ADD COLUMN internal_mail_stop VARCHAR(50);
ALTER TABLE departments ADD COLUMN secondary_contact_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN fiscal_year_start_month INTEGER;
ALTER TABLE departments ADD COLUMN operating_region VARCHAR(100);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN contract_value INTEGER;
ALTER TABLE projects ADD COLUMN risk_level INTEGER;
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN difficulty_rating INTEGER;
ALTER TABLE project_tasks ADD COLUMN resource_requirements TEXT;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER REFERENCES project_tasks(id);
INSERT INTO departments (name, code, office_location, budget) VALUES ('Engineering', 'ENG', 'Building A', 500000.00);
INSERT INTO departments (name, code, office_location, budget) VALUES ('Human Resources', 'HR', 'Building B', 150000.00);
INSERT INTO departments (name, code, office_location, budget) VALUES ('Marketing', 'MKT', 'Building C', 250000.00);
INSERT INTO employees (department_id, first_name, last_name, email, job_title) VALUES (1, 'John', 'Doe', 'john.doe@company.com', 'Senior Developer');
INSERT INTO employees (department_id, first_name, last_name, email, job_title) VALUES (1, 'Jane', 'Smith', 'jane.smith@company.com', 'Systems Architect');
INSERT INTO employees (department_id, first_name, last_name, email, job_title) VALUES (2, 'Alice', 'Johnson', 'alice.j@company.com', 'HR Manager');
INSERT INTO projects (name, status, priority, description) VALUES ('Infrastructure Upgrade', 'In Progress', 2, 'Upgrade all server hardware');
INSERT INTO projects (name, status, priority, description) VALUES ('New Website Launch', 'Planned', 1, 'Launch global marketing site');
INSERT INTO project_tasks (project_id, title, assigned_to, estimated_hours) VALUES (1, 'Procure Hardware', 1, 40);
INSERT INTO project_tasks (project_id, title, assigned_to, estimated_hours) VALUES (1, 'Install Racks', 2, 80);
INSERT INTO project_tasks (project_id, title, assigned_to, estimated_hours) VALUES (2, 'Design Mockups', 1, 20);
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'Waiting for budget approval');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 2, 'Vendor selected');
INSERT INTO project_assignments (employee_id, project_id, role_description) VALUES (1, 1, 'Technical Lead');
INSERT INTO project_assignments (employee_id, project_id, role_description) VALUES (2, 1, 'Infrastructure Specialist');
INSERT INTO project_assignments (employee_id, project_id, role_description) VALUES (1, 2, 'Consultant');
COMMENT ON TABLE employees IS 'Table storing core employee records';
COMMENT ON TABLE departments IS 'Organizational structure data';
COMMENT ON TABLE projects IS 'Tracking for company wide projects';
COMMENT ON COLUMN employees.email IS 'Primary work contact email';
COMMENT ON COLUMN projects.priority IS '1 high, 5 low priority';
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (2, 2, 'Installation starting next Monday');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (3, 1, 'Mockups are ready for review');