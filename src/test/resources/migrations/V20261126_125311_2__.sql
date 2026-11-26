DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location_code VARCHAR(10)
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE DEFAULT CURRENT_DATE,
    is_active BOOLEAN DEFAULT TRUE,
    salary_grade INTEGER
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    department_id INTEGER REFERENCES departments(department_id)
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255),
    description TEXT,
    priority_level INTEGER,
    assigned_to INTEGER REFERENCES employees(employee_id)
);

CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    comment_body TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    project_id INTEGER REFERENCES projects(project_id),
    role_name VARCHAR(50)
);

CREATE ROLE manager_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON task_comments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;
GRANT SELECT ON departments, employees, projects, tasks TO analyst_user;

INSERT INTO departments (department_id, department_name, budget, location_code) VALUES (1, 'Engineering', 500000.00, 'NYC');
INSERT INTO departments (department_id, department_name, budget, location_code) VALUES (2, 'Marketing', 250000.00, 'SF');
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, is_active, salary_grade) VALUES (101, 'Alice', 'Smith', 'alice@company.com', 1, '2020-01-15', TRUE, 5);
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, is_active, salary_grade) VALUES (102, 'Bob', 'Jones', 'bob@company.com', 2, '2021-03-22', TRUE, 4);
INSERT INTO projects (project_id, project_name, start_date, end_date, department_id) VALUES (5001, 'Cloud Migration', '2023-01-01', '2023-12-31', 1);
INSERT INTO tasks (task_id, project_id, title, description, priority_level, assigned_to) VALUES (9001, 5001, 'Setup AWS', 'Configure environment', 1, 101);
INSERT INTO task_comments (comment_id, task_id, comment_body) VALUES (1, 9001, 'Started setup');
INSERT INTO project_assignments (assignment_id, employee_id, project_id, role_name) VALUES (1, 101, 5001, 'Lead');

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN estimated_hours INTEGER;
ALTER TABLE tasks ADD COLUMN created_by INTEGER;
ALTER TABLE task_comments ADD COLUMN author_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN hours_allocated INTEGER;
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE departments ADD COLUMN is_centralized BOOLEAN;
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER;
ALTER TABLE tasks ADD COLUMN due_date DATE;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN status_code VARCHAR(10);
ALTER TABLE tasks ADD COLUMN difficulty_score INTEGER;
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE projects ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE tasks ADD COLUMN is_blocked BOOLEAN;
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE departments ADD COLUMN region_id INTEGER;
ALTER TABLE projects ADD COLUMN phase_name VARCHAR(50);
ALTER TABLE tasks ADD COLUMN tags VARCHAR(100);
ALTER TABLE employees ADD COLUMN preferred_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER;
ALTER TABLE projects ADD COLUMN owner_id INTEGER;
ALTER TABLE tasks ADD COLUMN resolution_notes TEXT;
ALTER TABLE employees ADD COLUMN retirement_date DATE;
ALTER TABLE departments ADD COLUMN cost_center_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN budget_override NUMERIC(15,2);
ALTER TABLE tasks ADD COLUMN feedback_score INTEGER;
ALTER TABLE employees ADD COLUMN manager_id INTEGER;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE projects ADD COLUMN client_reference_id VARCHAR(50);
ALTER TABLE tasks ADD COLUMN reference_url VARCHAR(255);
ALTER TABLE employees ADD COLUMN parking_spot_number VARCHAR(10);
ALTER TABLE departments ADD COLUMN division_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN template_id INTEGER;
ALTER TABLE tasks ADD COLUMN subtask_count INTEGER;
ALTER TABLE employees ADD COLUMN tax_id_masked VARCHAR(20);
ALTER TABLE departments ADD COLUMN site_manager_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN;
ALTER TABLE tasks ADD COLUMN category_id INTEGER;
ALTER TABLE employees ADD COLUMN bank_account_last_four VARCHAR(4);
ALTER TABLE departments ADD COLUMN operating_hours_start TIME;
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE tasks ADD COLUMN automation_script_path VARCHAR(255);
ALTER TABLE employees ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE departments ADD COLUMN environmental_rating INTEGER;
ALTER TABLE projects ADD COLUMN risk_factor_score INTEGER;
ALTER TABLE tasks ADD COLUMN version_number VARCHAR(10);
ALTER TABLE employees ADD COLUMN language_spoken VARCHAR(50);
ALTER TABLE departments ADD COLUMN capacity_limit INTEGER;
ALTER TABLE projects ADD COLUMN public_display_name VARCHAR(100);
ALTER TABLE tasks ADD COLUMN archive_status BOOLEAN;
ALTER TABLE employees ADD COLUMN health_insurance_plan VARCHAR(50);
ALTER TABLE departments ADD COLUMN utility_subscription_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN documentation_url VARCHAR(255);
ALTER TABLE tasks ADD COLUMN dependencies_list TEXT;
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE departments ADD COLUMN maintenance_schedule_id INTEGER;
ALTER TABLE projects ADD COLUMN impact_summary TEXT;
ALTER TABLE tasks ADD COLUMN verification_status VARCHAR(20)