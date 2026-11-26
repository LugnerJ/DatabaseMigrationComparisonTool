DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    is_active BOOLEAN DEFAULT TRUE,
    salary_level INT
);

CREATE TABLE departments (
    department_id INT PRIMARY KEY,
    dept_name VARCHAR(100),
    location VARCHAR(100),
    budget_allocation NUMERIC(15, 2)
);

CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    department_id INT REFERENCES departments(department_id),
    status VARCHAR(50)
);

CREATE TABLE project_members (
    member_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    employee_id INT REFERENCES employees(employee_id),
    role_description TEXT
);

CREATE TABLE project_tasks (
    task_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_name VARCHAR(255),
    priority_level INT,
    assigned_to INT REFERENCES employees(employee_id),
    due_date TIMESTAMP,
    estimated_hours INT,
    actual_hours INT,
    completion_percentage INT
);

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments VALUES (2, 'Marketing', 'Building B', 250000.00);
INSERT INTO employees VALUES (101, 'John', 'Doe', 'jdoe@corp.com', '2020-01-15', TRUE, 5);
INSERT INTO employees VALUES (102, 'Jane', 'Smith', 'jsmith@corp.com', '2021-03-22', TRUE, 4);
INSERT INTO projects VALUES (5001, 'Cloud Migration', '2023-01-01', '2023-12-31', 1, 'In Progress');
INSERT INTO project_members VALUES (1, 5001, 101, 'Lead Architect');
INSERT INTO project_tasks VALUES (10, 5001, 'Setup Servers', 1, 101, '2023-02-01 09:00:00', 40, 35, 100);
INSERT INTO project_tasks VALUES (11, 5001, 'Data Migration', 1, 102, '2023-05-01 09:00:00', 120, 100, 80);

GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;

GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_members TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_room VARCHAR(10);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN linkedin_url VARCHAR(255);
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN manager_id INT;
ALTER TABLE departments ADD COLUMN floor_number INT;
ALTER TABLE departments ADD COLUMN project_count INT;
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN;
ALTER TABLE projects ADD COLUMN project_owner VARCHAR(100);
ALTER TABLE projects ADD COLUMN risk_level INT;
ALTER TABLE projects ADD COLUMN sponsor_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN priority_rank INT;
ALTER TABLE projects ADD COLUMN tech_stack TEXT;
ALTER TABLE project_tasks ADD COLUMN description TEXT;
ALTER TABLE project_tasks ADD COLUMN is_milestone BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN blocker_id INT;
ALTER TABLE project_tasks ADD COLUMN audit_log TEXT;
ALTER TABLE project_tasks ADD COLUMN tags VARCHAR(255);

CREATE TABLE audit_trail (
    audit_id SERIAL PRIMARY KEY,
    table_name VARCHAR(50),
    operation VARCHAR(10),
    changed_by VARCHAR(50),
    changed_at TIMESTAMP
);

CREATE TABLE system_config (
    config_key VARCHAR(50) PRIMARY KEY,
    config_value VARCHAR(255),
    is_enabled BOOLEAN
);

CREATE TABLE vendor_contacts (
    vendor_id SERIAL PRIMARY KEY,
    company_name VARCHAR(100),
    contact_person VARCHAR(100),
    contract_start DATE,
    contract_end DATE
);

CREATE TABLE project_budgets (
    budget_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    total_amount NUMERIC(15, 2),
    spent_amount NUMERIC(15, 2)
);

CREATE TABLE task_dependencies (
    dependency_id SERIAL PRIMARY KEY,
    task_id INT REFERENCES project_tasks(task_id),
    depends_on_task_id INT REFERENCES project_tasks(task_id)
);

CREATE TABLE project_documents (
    doc_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    file_name VARCHAR(255),
    file_path VARCHAR(500),
    upload_date TIMESTAMP
);

CREATE TABLE team_goals (
    goal_id SERIAL PRIMARY KEY,
    department_id INT REFERENCES departments(department_id),
    goal_description TEXT,
    deadline DATE
);

CREATE TABLE access_logs (
    log_id SERIAL PRIMARY KEY,
    user_name VARCHAR(50),
    accessed_table VARCHAR(50),
    access_time TIMESTAMP
);

CREATE TABLE training_sessions (
    session_id SERIAL PRIMARY KEY,
    employee_id INT REFERENCES employees(employee_id),
    course_name VARCHAR(100),
    completion_date DATE
);

CREATE TABLE feedback (
    feedback_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    comments TEXT,
    rating INT
);