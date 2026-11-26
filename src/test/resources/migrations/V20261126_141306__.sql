DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS job_roles;
DROP USER IF EXISTS application_user;
DROP USER IF EXISTS reporting_user;

CREATE TABLE job_roles (
    role_id INTEGER PRIMARY KEY,
    role_name VARCHAR(100) NOT NULL,
    base_salary NUMERIC(15, 2),
    min_years_experience INTEGER DEFAULT 0,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location_code VARCHAR(10),
    budget NUMERIC(20, 2),
    is_active BOOLEAN DEFAULT TRUE,
    last_audit_date DATE
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(255) UNIQUE,
    role_id INTEGER REFERENCES job_roles(role_id),
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    is_manager BOOLEAN DEFAULT FALSE,
    salary_multiplier NUMERIC(5, 2)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER,
    dept_id INTEGER REFERENCES departments(dept_id)
);

CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    assignment_role VARCHAR(50),
    hours_allocated INTEGER
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    assigned_emp_id INTEGER REFERENCES employees(emp_id)
);

CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE job_roles TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE departments TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE employees TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_members TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_tasks TO application_user;

GRANT SELECT ON TABLE job_roles TO reporting_user;
GRANT SELECT ON TABLE departments TO reporting_user;
GRANT SELECT ON TABLE employees TO reporting_user;
GRANT SELECT ON TABLE projects TO reporting_user;
GRANT SELECT ON TABLE project_members TO reporting_user;
GRANT SELECT ON TABLE project_tasks TO reporting_user;

INSERT INTO job_roles (role_id, role_name, base_salary) VALUES (1, 'Engineer', 80000.00);
INSERT INTO job_roles (role_id, role_name, base_salary) VALUES (2, 'Manager', 120000.00);
INSERT INTO job_roles (role_id, role_name, base_salary) VALUES (3, 'Analyst', 70000.00);

INSERT INTO departments (dept_id, dept_name, location_code, budget) VALUES (10, 'Engineering', 'NY', 5000000.00);
INSERT INTO departments (dept_id, dept_name, location_code, budget) VALUES (20, 'Operations', 'CA', 3000000.00);

INSERT INTO employees (emp_id, first_name, last_name, email, role_id, dept_id, hire_date, salary_multiplier) VALUES (101, 'John', 'Doe', 'john.doe@company.com', 1, 10, '2023-01-15', 1.1);
INSERT INTO employees (emp_id, first_name, last_name, email, role_id, dept_id, hire_date, salary_multiplier) VALUES (102, 'Jane', 'Smith', 'jane.smith@company.com', 2, 10, '2022-06-01', 1.2);

INSERT INTO projects (project_id, project_name, start_date, priority_level, dept_id) VALUES (500, 'Cloud Migration', '2024-01-01', 1, 10);

INSERT INTO project_members (member_id, project_id, emp_id, assignment_role, hours_allocated) VALUES (1001, 500, 101, 'Lead Dev', 40);

INSERT INTO project_tasks (task_id, project_id, task_description, due_date, assigned_emp_id) VALUES (9001, 500, 'Setup infrastructure', '2024-02-01', 101);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN status_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN priority_weight INTEGER;
ALTER TABLE departments ADD COLUMN internal_code CHAR(5);
ALTER TABLE job_roles ADD COLUMN benefits_package_id INTEGER;
ALTER TABLE job_roles ADD COLUMN remote_allowed BOOLEAN;
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN sponsor_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN estimated_hours NUMERIC(10, 2);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE job_roles ADD COLUMN is_exempt BOOLEAN;
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE project_members ADD COLUMN joined_date DATE;
ALTER TABLE projects ADD COLUMN confidentiality_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN notes TEXT;
ALTER TABLE departments ADD COLUMN tax_id VARCHAR(20);
ALTER TABLE job_roles ADD COLUMN training_required BOOLEAN;
ALTER TABLE employees ADD COLUMN supervisor_id INTEGER;
ALTER TABLE projects ADD COLUMN project_type VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN tags VARCHAR(255);
ALTER TABLE departments ADD COLUMN cost_center VARCHAR(20);
ALTER TABLE job_roles ADD COLUMN promotion_track BOOLEAN;
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE project_members ADD COLUMN exit_date DATE;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN milestone_marker BOOLEAN;
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(100);
ALTER TABLE job_roles ADD COLUMN overtime_eligible BOOLEAN;
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE project_members ADD COLUMN performance_rating INTEGER;
ALTER TABLE projects ADD COLUMN technical_stack VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE departments ADD COLUMN region_id INTEGER;
ALTER TABLE job_roles ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE project_members ADD COLUMN hourly_bill_rate NUMERIC(10, 2);
ALTER TABLE projects ADD COLUMN risk_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN reviewer_id INTEGER;
ALTER TABLE departments ADD COLUMN is_shared_service BOOLEAN;
ALTER TABLE job_roles ADD COLUMN career_path_id INTEGER;
ALTER TABLE employees ADD COLUMN access_key VARCHAR(100);
ALTER TABLE project_members ADD COLUMN team_name VARCHAR(50);
ALTER TABLE projects ADD COLUMN stakeholder_email VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN verification_status VARCHAR(20);
ALTER TABLE departments ADD COLUMN building_code VARCHAR(10);
ALTER TABLE job_roles ADD COLUMN hierarchy_level INTEGER;
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(10);