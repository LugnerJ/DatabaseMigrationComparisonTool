DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS task_analyst;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    budget_code INTEGER,
    location_region VARCHAR(100)
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE DEFAULT CURRENT_DATE,
    salary_grade INTEGER
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_title VARCHAR(255),
    assigned_to INTEGER REFERENCES employees(employee_id),
    status VARCHAR(50),
    estimated_hours INTEGER
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    comment_body TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    project_id INTEGER REFERENCES projects(project_id),
    role_description VARCHAR(255)
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER task_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;

GRANT SELECT ON departments TO task_analyst;
GRANT SELECT ON employees TO task_analyst;
GRANT SELECT ON tasks TO task_analyst;
GRANT SELECT ON task_comments TO task_analyst;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN manager_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE tasks ADD COLUMN deadline TIMESTAMP;
ALTER TABLE tasks ADD COLUMN severity_score INTEGER;
ALTER TABLE tasks ADD COLUMN legacy_system_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN internal_phone_extension VARCHAR(20);
ALTER TABLE departments ADD COLUMN cost_center_id INTEGER;
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(255);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN funding_source VARCHAR(200);
ALTER TABLE projects ADD COLUMN oversight_committee_name VARCHAR(200);
ALTER TABLE task_comments ADD COLUMN author_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE task_comments ADD COLUMN visibility_level VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN allocation_percentage NUMERIC(5,2);
ALTER TABLE project_assignments ADD COLUMN entry_date DATE;

INSERT INTO departments (department_name, budget_code, location_region) VALUES ('Engineering', 101, 'North');
INSERT INTO departments (department_name, budget_code, location_region) VALUES ('Human Resources', 102, 'South');
INSERT INTO departments (department_name, budget_code, location_region) VALUES ('Marketing', 103, 'East');
INSERT INTO departments (department_name, budget_code, location_region) VALUES ('Operations', 104, 'West');
INSERT INTO departments (department_name, budget_code, location_region) VALUES ('Legal', 105, 'Global');

INSERT INTO employees (first_name, last_name, email, department_id, salary_grade) VALUES ('John', 'Doe', 'jdoe@corp.com', 1, 5);
INSERT INTO employees (first_name, last_name, email, department_id, salary_grade) VALUES ('Jane', 'Smith', 'jsmith@corp.com', 1, 6);
INSERT INTO employees (first_name, last_name, email, department_id, salary_grade) VALUES ('Alice', 'Brown', 'abrown@corp.com', 2, 4);

INSERT INTO projects (project_name, start_date, end_date, priority_level) VALUES ('Alpha migration', '2023-01-01', '2023-12-31', 1);
INSERT INTO projects (project_name, start_date, end_date, priority_level) VALUES ('Beta rollout', '2023-06-01', '2024-06-01', 2);

INSERT INTO tasks (project_id, task_title, assigned_to, status, estimated_hours) VALUES (1, 'Schema design', 1, 'In Progress', 40);
INSERT INTO tasks (project_id, task_title, assigned_to, status, estimated_hours) VALUES (1, 'Data loading', 2, 'Pending', 80);

INSERT INTO task_comments (task_id, comment_body, author_id) VALUES (1, 'Starting design phase', 1);
INSERT INTO task_comments (task_id, comment_body, author_id) VALUES (1, 'Initial draft completed', 2);

INSERT INTO project_assignments (employee_id, project_id, role_description, allocation_percentage) VALUES (1, 1, 'Lead', 100.00);
INSERT INTO project_assignments (employee_id, project_id, role_description, allocation_percentage) VALUES (2, 1, 'Developer', 50.00);

CREATE TABLE audit_log (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(50),
    event_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    user_name VARCHAR(100)
);

ALTER TABLE audit_log ADD COLUMN table_name VARCHAR(100);
ALTER TABLE audit_log ADD COLUMN record_id INTEGER;
ALTER TABLE audit_log ADD COLUMN old_value TEXT;
ALTER TABLE audit_log ADD COLUMN new_value TEXT;

GRANT SELECT ON audit_log TO project_manager;

ALTER TABLE projects ADD COLUMN status_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN work_location_building VARCHAR(50);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE tasks ADD COLUMN risk_assessment_date DATE;
ALTER TABLE tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE projects ADD COLUMN total_budget_allocated NUMERIC(15,2);
ALTER TABLE employees ADD COLUMN direct_manager_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE task_comments ADD COLUMN is_pinned BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN end_of_service_date DATE;
ALTER TABLE departments ADD COLUMN department_head_id INTEGER REFERENCES employees(employee_id);