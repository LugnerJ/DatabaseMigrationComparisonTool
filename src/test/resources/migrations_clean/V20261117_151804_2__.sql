DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS task_status_history;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS data_analyst_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    location_code VARCHAR(10) DEFAULT 'HQ',
    budget NUMERIC(15, 2) DEFAULT 0.00,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    job_title VARCHAR(150),
    salary_grade INTEGER,
    office_phone VARCHAR(50)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    project_code VARCHAR(50) UNIQUE NOT NULL,
    start_date DATE,
    end_date DATE,
    project_manager_id INTEGER REFERENCES employees(employee_id),
    priority_level INTEGER DEFAULT 1,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    phase_description TEXT
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(employee_id),
    task_title VARCHAR(255) NOT NULL,
    task_description TEXT,
    due_date TIMESTAMP WITH TIME ZONE,
    priority VARCHAR(50),
    is_milestone BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE task_status_history (
    history_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    previous_status VARCHAR(50),
    new_status VARCHAR(50),
    changed_by INTEGER REFERENCES employees(employee_id),
    change_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES employees(employee_id),
    comment_text TEXT,
    is_internal BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_name VARCHAR(100),
    allocation_percentage INTEGER DEFAULT 100,
    start_date DATE,
    end_date DATE
);

CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_status_history TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager_user;

GRANT SELECT ON departments TO data_analyst_user;
GRANT SELECT ON employees TO data_analyst_user;
GRANT SELECT ON projects TO data_analyst_user;
GRANT SELECT ON tasks TO data_analyst_user;
GRANT SELECT ON task_status_history TO data_analyst_user;
GRANT SELECT ON task_comments TO data_analyst_user;
GRANT SELECT ON project_assignments TO data_analyst_user;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(200);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(50);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN project_tags TEXT[];
ALTER TABLE tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE tasks ADD COLUMN effort_estimate_days INTEGER;
ALTER TABLE departments ADD COLUMN department_head_id INTEGER;
ALTER TABLE departments ADD COLUMN internal_mail_code VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN last_modified_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_assignments ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;

INSERT INTO departments (department_name, location_code, budget) VALUES ('Engineering', 'B1', 500000.00);
INSERT INTO departments (department_name, location_code, budget) VALUES ('Marketing', 'B2', 250000.00);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id) VALUES ('John', 'Doe', 'john.doe@example.com', '2023-01-15', 1);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id) VALUES ('Jane', 'Smith', 'jane.smith@example.com', '2022-05-20', 2);
INSERT INTO projects (project_name, project_code, project_manager_id) VALUES ('Migration Project', 'MP-001', 1);
INSERT INTO tasks (project_id, task_title, assigned_to) VALUES (1, 'Initial Setup', 1);
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'Starting the migration phase.');
INSERT INTO project_assignments (project_id, employee_id, role_name) VALUES (1, 1, 'Lead Developer');