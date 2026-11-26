DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS company_departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS manager_user;
DROP USER IF EXISTS developer_user;

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    job_title VARCHAR(100)
);

CREATE TABLE company_departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(100),
    location_city VARCHAR(100),
    budget NUMERIC(20, 2),
    manager_id INTEGER REFERENCES employees(employee_id)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200),
    start_date DATE,
    end_date DATE,
    department_id INTEGER REFERENCES company_departments(department_id),
    status VARCHAR(50),
    priority_level INTEGER
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description TEXT,
    assignment_date DATE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    description TEXT,
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date DATE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE USER manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON company_departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_user;

GRANT SELECT ON employees TO developer_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT ON project_members TO developer_user;

INSERT INTO employees (first_name, last_name, email, hire_date, salary, job_title) VALUES ('Alice', 'Smith', 'alice@company.com', '2020-01-15', 85000.00, 'Senior Manager');
INSERT INTO employees (first_name, last_name, email, hire_date, salary, job_title) VALUES ('Bob', 'Jones', 'bob@company.com', '2021-03-22', 65000.00, 'Developer');
INSERT INTO company_departments (department_name, location_city, budget, manager_id) VALUES ('Engineering', 'New York', 500000.00, 1);
INSERT INTO projects (project_name, start_date, department_id, status, priority_level) VALUES ('Alpha System', '2023-01-01', 1, 'In Progress', 1);
INSERT INTO project_tasks (project_id, task_name, description, assigned_to, due_date, estimated_hours) VALUES (1, 'Database Schema', 'Design core tables', 2, '2023-06-01', 40);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_address TEXT;
ALTER TABLE projects ADD COLUMN project_manager_id INTEGER;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE company_departments ADD COLUMN floor_number INTEGER;
ALTER TABLE company_departments ADD COLUMN secret_code VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN difficulty_rating INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_high_priority BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN currency_code VARCHAR(3);
ALTER TABLE project_members ADD COLUMN hours_allocated INTEGER;
ALTER TABLE project_members ADD COLUMN internal_note TEXT;
ALTER TABLE company_departments ADD COLUMN creation_reason TEXT;
ALTER TABLE company_departments ADD COLUMN internal_routing_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependencies_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN review_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN last_review_date DATE;
ALTER TABLE employees ADD COLUMN performance_score INTEGER;
ALTER TABLE projects ADD COLUMN archive_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN last_updated_by INTEGER;
ALTER TABLE company_departments ADD COLUMN building_name VARCHAR(100);
ALTER TABLE company_departments ADD COLUMN contact_extension VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN complexity_factor FLOAT;
ALTER TABLE project_tasks ADD COLUMN verification_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN skill_set_summary TEXT;
ALTER TABLE employees ADD COLUMN remote_status_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN technical_notes TEXT;
ALTER TABLE projects ADD COLUMN documentation_url VARCHAR(500);
ALTER TABLE company_departments ADD COLUMN region_code VARCHAR(10);
ALTER TABLE company_departments ADD COLUMN supervisor_override_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN feedback_comment TEXT;
ALTER TABLE project_tasks ADD COLUMN attachment_reference VARCHAR(255);
ALTER TABLE employees ADD COLUMN previous_employer VARCHAR(255);
ALTER TABLE employees ADD COLUMN years_of_experience INTEGER;
ALTER TABLE projects ADD COLUMN kpi_goal_value INTEGER;
ALTER TABLE projects ADD COLUMN stakeholders_list TEXT;
ALTER TABLE company_departments ADD COLUMN head_count_target INTEGER;
ALTER TABLE company_departments ADD COLUMN audit_required BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN escalation_path VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN milestone_marker BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN tax_id_masked VARCHAR(20);
ALTER TABLE employees ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE projects ADD COLUMN security_classification VARCHAR(50);
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(50);
ALTER TABLE company_departments ADD COLUMN public_facing BOOLEAN DEFAULT TRUE;
ALTER TABLE company_departments ADD COLUMN parent_department_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN legacy_system_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN alternative_contact_id INTEGER;