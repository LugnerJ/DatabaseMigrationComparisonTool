DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS analyst_user;
CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(20),
    priority INTEGER,
    description TEXT
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role VARCHAR(50)
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(200),
    estimated_hours INTEGER,
    actual_hours INTEGER,
    is_completed BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_user;
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;
INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'New York', 500000.00);
INSERT INTO departments (name, location, budget) VALUES ('HR', 'San Francisco', 150000.00);
INSERT INTO employees (first_name, last_name, email, dept_id, hire_date, salary) VALUES ('John', 'Doe', 'john.doe@corp.com', 1, '2020-01-15', 85000.00);
INSERT INTO employees (first_name, last_name, email, dept_id, hire_date, salary) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 1, '2021-03-22', 92000.00);
INSERT INTO projects (project_name, start_date, status, priority) VALUES ('Cloud Migration', '2023-05-01', 'Active', 1);
INSERT INTO projects (project_name, start_date, status, priority) VALUES ('Data Warehouse', '2023-06-01', 'Pending', 2);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Server Setup', 40);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Database Config', 20);
INSERT INTO project_members (project_id, emp_id, role) VALUES (1, 1, 'Lead Engineer');
INSERT INTO project_members (project_id, emp_id, role) VALUES (1, 2, 'DevOps Engineer');
INSERT INTO project_assignments (task_id, emp_id) VALUES (1, 1);
INSERT INTO project_assignments (task_id, emp_id) VALUES (2, 2);
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE project_assignments ADD COLUMN notes TEXT;
ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 0.00;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'Not Started';
ALTER TABLE project_tasks ALTER COLUMN title SET NOT NULL;
ALTER TABLE departments ALTER COLUMN name SET NOT NULL;
ALTER TABLE project_members ALTER COLUMN role SET DEFAULT 'Contributor';
ALTER TABLE employees ADD COLUMN performance_rating INTEGER;
ALTER TABLE projects ADD COLUMN budget_limit NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN severity_level VARCHAR(10);
ALTER TABLE departments ADD COLUMN phone_extension VARCHAR(10);
ALTER TABLE employees ADD COLUMN remote_work_eligibility BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN owner_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN hours_spent NUMERIC(5, 2);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE projects ADD COLUMN audit_trail_ref VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN status_update VARCHAR(255);
ALTER TABLE employees ADD COLUMN department_head_id INTEGER;
ALTER TABLE projects ADD COLUMN stakeholder_email VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN dependencies_list TEXT;
ALTER TABLE departments ADD COLUMN physical_address TEXT;
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(100);
ALTER TABLE projects ADD COLUMN legal_clearance_date DATE;
ALTER TABLE project_tasks ADD COLUMN milestone_marker BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN approval_required BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN employment_type VARCHAR(20);
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN quality_assurance_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN organizational_level INTEGER;
ALTER TABLE employees ADD COLUMN office_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN vendor_ref_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN verification_step_required BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN task_completion_percentage INTEGER;
ALTER TABLE employees ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE projects ADD COLUMN deployment_environment VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE departments ADD COLUMN building_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN linkedin_profile_url TEXT;
ALTER TABLE projects ADD COLUMN documentation_link TEXT;
ALTER TABLE project_tasks ADD COLUMN jira_ticket_id VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN feedback_score INTEGER;
ALTER TABLE employees ADD COLUMN yearly_bonus_target NUMERIC(10, 2);
ALTER TABLE projects ADD COLUMN project_type VARCHAR(30);
ALTER TABLE project_tasks ADD COLUMN rework_count INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(20);
ALTER TABLE projects ADD COLUMN project_manager_emp_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN peer_review_required BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN time_zone_offset VARCHAR(10)