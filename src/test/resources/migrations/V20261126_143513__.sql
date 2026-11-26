DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS service_manager;
DROP USER IF EXISTS report_viewer;
CREATE USER service_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget_allocation NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employee_profiles (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE,
    is_active BOOLEAN DEFAULT TRUE,
    work_phone VARCHAR(50),
    emergency_contact_name VARCHAR(255),
    emergency_contact_phone VARCHAR(50)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    project_code VARCHAR(50) UNIQUE NOT NULL,
    start_date DATE,
    estimated_end_date DATE,
    priority_level INTEGER,
    project_status VARCHAR(50),
    manager_id INTEGER REFERENCES employee_profiles(employee_id)
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employee_profiles(employee_id),
    due_date DATE,
    task_priority INTEGER DEFAULT 1,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    author_id INTEGER REFERENCES employee_profiles(employee_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employee_profiles(employee_id),
    role_description VARCHAR(255),
    assignment_date DATE DEFAULT CURRENT_DATE
);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE employee_profiles ADD COLUMN social_security_hash VARCHAR(255);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN updated_at TIMESTAMP;
ALTER TABLE task_comments ADD COLUMN is_private BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN allocation_percentage INTEGER;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO report_viewer;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO service_manager;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO service_manager;
INSERT INTO departments (department_name, office_location, budget_allocation, internal_code) VALUES ('Engineering', 'Building A', 500000.00, 'ENG-001');
INSERT INTO departments (department_name, office_location, budget_allocation, internal_code) VALUES ('Human Resources', 'Building B', 150000.00, 'HR-002');
INSERT INTO employee_profiles (first_name, last_name, email, department_id, hire_date, work_phone) VALUES ('John', 'Doe', 'john.doe@corp.com', 1, '2022-01-15', '555-0101');
INSERT INTO employee_profiles (first_name, last_name, email, department_id, hire_date, work_phone) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 1, '2022-02-20', '555-0102');
INSERT INTO projects (project_name, project_code, start_date, estimated_end_date, priority_level, project_status, manager_id, client_name) VALUES ('Core Migration', 'PROJ-001', '2023-01-01', '2023-12-31', 1, 'IN_PROGRESS', 1, 'Alpha Corp');
INSERT INTO project_tasks (project_id, task_description, assigned_to, due_date, task_priority, estimated_hours) VALUES (1, 'Schema Design', 1, '2023-03-01', 1, 40);
INSERT INTO project_tasks (project_id, task_description, assigned_to, due_date, task_priority, estimated_hours) VALUES (1, 'Data Migration', 2, '2023-04-01', 2, 80);
INSERT INTO task_comments (task_id, author_id, comment_text, is_private) VALUES (1, 1, 'Initial schema looks good.', FALSE);
INSERT INTO task_comments (task_id, author_id, comment_text, is_private) VALUES (2, 2, 'Starting the import script.', FALSE);
INSERT INTO project_assignments (project_id, employee_id, role_description, allocation_percentage) VALUES (1, 1, 'Lead Architect', 100);
INSERT INTO project_assignments (project_id, employee_id, role_description, allocation_percentage) VALUES (1, 2, 'Senior Dev', 50);