DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS auditor;
CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    location_code VARCHAR(10),
    budget_allocation NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200),
    start_date DATE,
    end_date DATE,
    priority_level INTEGER
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employees(employee_id),
    status VARCHAR(20),
    due_date TIMESTAMP,
    estimated_hours INTEGER
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    comment_body TEXT,
    author_id INTEGER REFERENCES employees(employee_id),
    posted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description VARCHAR(100),
    assigned_date DATE
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER auditor WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;
GRANT SELECT ON departments TO auditor;
GRANT SELECT ON employees TO auditor;
GRANT SELECT ON projects TO auditor;
GRANT SELECT ON tasks TO auditor;
GRANT SELECT ON task_comments TO auditor;
GRANT SELECT ON project_assignments TO auditor;
INSERT INTO departments (department_name, location_code, budget_allocation) VALUES ('Engineering', 'NYC-01', 500000.00);
INSERT INTO departments (department_name, location_code, budget_allocation) VALUES ('Marketing', 'LAX-02', 250000.00);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('John', 'Doe', 'john.doe@corp.com', 1, '2022-01-15', 85000);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 1, '2021-06-20', 92000);
INSERT INTO projects (project_name, start_date, priority_level) VALUES ('Cloud Migration', '2023-01-01', 1);
INSERT INTO projects (project_name, start_date, priority_level) VALUES ('Website Redesign', '2023-03-15', 2);
INSERT INTO tasks (project_id, task_description, assigned_to, status, estimated_hours) VALUES (1, 'Database schema migration', 1, 'IN_PROGRESS', 40);
INSERT INTO tasks (project_id, task_description, assigned_to, status, estimated_hours) VALUES (1, 'Load balancer configuration', 2, 'OPEN', 20);
INSERT INTO project_assignments (project_id, employee_id, role_description, assigned_date) VALUES (1, 1, 'Lead Engineer', '2023-01-01');
INSERT INTO task_comments (task_id, comment_body, author_id) VALUES (1, 'Initial analysis completed', 1);
ALTER TABLE employees ADD COLUMN seniority_level VARCHAR(20) DEFAULT 'Junior';
ALTER TABLE projects ADD COLUMN manager_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE tasks ADD COLUMN severity_score INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN status_flag BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(15);
ALTER TABLE tasks ADD COLUMN created_by INTEGER REFERENCES employees(employee_id);
ALTER TABLE project_assignments ADD COLUMN is_primary BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN head_of_dept INTEGER REFERENCES employees(employee_id);
ALTER TABLE task_comments ADD COLUMN visibility_level VARCHAR(10) DEFAULT 'PUBLIC';
ALTER TABLE employees ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN department_id INTEGER REFERENCES departments(department_id);
ALTER TABLE tasks ADD COLUMN priority_label VARCHAR(10);
ALTER TABLE projects ADD COLUMN audit_trail_ref VARCHAR(100);
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE tasks ADD COLUMN documentation_link VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN hourly_rate NUMERIC(10, 2);
ALTER TABLE task_comments ADD COLUMN attachment_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN project_lead_email VARCHAR(100);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(3);
ALTER TABLE tasks ADD COLUMN sprint_identifier VARCHAR(10);
ALTER TABLE departments ADD COLUMN region_id INTEGER;
ALTER TABLE projects ADD COLUMN annual_review_date DATE;
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE tasks ADD COLUMN risk_assessment_rating VARCHAR(5);
ALTER TABLE project_assignments ADD COLUMN bonus_percentage NUMERIC(5, 2);
ALTER TABLE task_comments ADD COLUMN system_log_id INTEGER;
ALTER TABLE projects ADD COLUMN contingency_budget NUMERIC(12, 2);
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(20) DEFAULT 'EN';