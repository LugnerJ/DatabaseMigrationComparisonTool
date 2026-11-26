DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_details;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS manager_user;
DROP USER IF EXISTS analyst_user;

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    is_active BOOLEAN DEFAULT TRUE,
    salary_grade INTEGER
);

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    head_employee_id INTEGER REFERENCES employees(employee_id)
);

CREATE TABLE employee_details (
    detail_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    ssn_last_four VARCHAR(4),
    emergency_contact_name VARCHAR(100),
    emergency_contact_phone VARCHAR(20),
    home_address TEXT,
    city VARCHAR(100),
    postal_code VARCHAR(20),
    blood_type VARCHAR(5)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50),
    priority_level INTEGER
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description TEXT,
    joined_date DATE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    description TEXT,
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date DATE,
    estimated_hours NUMERIC(10, 2)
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
    dept_id INTEGER REFERENCES departments(dept_id),
    assignment_date DATE
);

CREATE USER manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE employees TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE departments TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE employee_details TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_members TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE task_comments TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_assignments TO manager_user;

GRANT SELECT ON TABLE employees TO analyst_user;
GRANT SELECT ON TABLE departments TO analyst_user;
GRANT SELECT ON TABLE projects TO analyst_user;
GRANT SELECT ON TABLE project_tasks TO analyst_user;

INSERT INTO employees (first_name, last_name, email, salary_grade) VALUES ('John', 'Doe', 'john.doe@example.com', 1);
INSERT INTO employees (first_name, last_name, email, salary_grade) VALUES ('Jane', 'Smith', 'jane.smith@example.com', 2);
INSERT INTO departments (dept_name, location, head_employee_id) VALUES ('Engineering', 'New York', 1);
INSERT INTO projects (project_name, start_date, budget, status, priority_level) VALUES ('Cloud Migration', '2023-01-01', 50000.00, 'In Progress', 1);
INSERT INTO project_tasks (project_id, task_name, description, assigned_to, due_date, estimated_hours) VALUES (1, 'Setup VPC', 'Configure network infrastructure', 2, '2023-02-01', 40.00);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE departments ADD COLUMN budget_center_code VARCHAR(20);
ALTER TABLE employee_details ADD COLUMN birth_date DATE;
ALTER TABLE project_tasks ADD COLUMN is_milestone BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN is_private BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN last_updated_by VARCHAR(100);
ALTER TABLE employees ADD COLUMN nickname VARCHAR(50);
ALTER TABLE departments ADD COLUMN office_number VARCHAR(10);
ALTER TABLE projects ADD COLUMN owner_id INTEGER;
ALTER TABLE project_members ADD COLUMN hours_allocated NUMERIC(8, 2);
ALTER TABLE project_tasks ADD COLUMN priority VARCHAR(20);
ALTER TABLE employees ADD COLUMN nationality VARCHAR(50);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE employee_details ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE task_comments ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN phase_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN home_phone VARCHAR(20);
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN documentation_url VARCHAR(500);
ALTER TABLE employee_details ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN completion_percentage INTEGER;
ALTER TABLE task_comments ADD COLUMN read_receipt BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN approval_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN bank_account_number VARCHAR(50);
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE projects ADD COLUMN template_id INTEGER;
ALTER TABLE employee_details ADD COLUMN highest_degree VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE task_comments ADD COLUMN attachment_path VARCHAR(500);
ALTER TABLE project_assignments ADD COLUMN reviewer_id INTEGER;
ALTER TABLE employees ADD COLUMN gender VARCHAR(10);
ALTER TABLE departments ADD COLUMN cost_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN audit_log_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE employee_details ADD COLUMN university_name VARCHAR(200);
ALTER TABLE project_tasks ADD COLUMN quality_gate_status VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN urgency_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN completion_date DATE;