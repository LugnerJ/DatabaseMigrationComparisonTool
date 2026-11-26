DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    dept_code VARCHAR(10) UNIQUE,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employee_profiles (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary INTEGER,
    performance_score FLOAT
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employee_profiles(emp_id),
    priority_level INTEGER,
    budget_allocated INTEGER,
    status VARCHAR(20)
);

CREATE TABLE project_members (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employee_profiles(emp_id),
    role_name VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    assigned_to INTEGER REFERENCES employee_profiles(emp_id),
    estimated_hours INTEGER,
    actual_hours INTEGER,
    complexity_rating INTEGER,
    notes TEXT
);

CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employee_profiles TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_user;

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employee_profiles TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_members TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;

INSERT INTO departments (dept_name, dept_code, budget) VALUES ('Engineering', 'ENG', 500000.00);
INSERT INTO departments (dept_name, dept_code, budget) VALUES ('HR', 'HR', 150000.00);
INSERT INTO departments (dept_name, dept_code, budget) VALUES ('Marketing', 'MKT', 250000.00);

INSERT INTO employee_profiles (first_name, last_name, email, dept_id, hire_date, salary) VALUES ('John', 'Doe', 'john.doe@company.com', 1, '2022-01-10', 85000);
INSERT INTO employee_profiles (first_name, last_name, email, dept_id, hire_date, salary) VALUES ('Jane', 'Smith', 'jane.smith@company.com', 1, '2021-05-15', 95000);

INSERT INTO projects (project_name, start_date, end_date, manager_id, priority_level, budget_allocated, status) VALUES ('Cloud Migration', '2023-01-01', '2023-12-31', 2, 1, 100000, 'IN_PROGRESS');
INSERT INTO projects (project_name, start_date, end_date, manager_id, priority_level, budget_allocated, status) VALUES ('Internal Portal', '2023-06-01', '2024-06-01', 2, 2, 50000, 'PLANNED');

INSERT INTO project_tasks (project_id, task_description, due_date, assigned_to, estimated_hours) VALUES (1, 'Define Infrastructure Architecture', '2023-02-01', 1, 40);
INSERT INTO project_tasks (project_id, task_description, due_date, assigned_to, estimated_hours) VALUES (1, 'Setup CI/CD Pipeline', '2023-03-01', 2, 60);

ALTER TABLE employee_profiles ADD COLUMN internal_rank INTEGER;
ALTER TABLE employee_profiles ADD COLUMN certification_count INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE departments ADD COLUMN office_location VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);

COMMENT ON TABLE projects IS 'Main repository for project tracking';
COMMENT ON COLUMN projects.budget_allocated IS 'Total budget in USD';
COMMENT ON TABLE employee_profiles IS 'Detailed employee records';
COMMENT ON COLUMN employee_profiles.performance_score IS 'Annual review score';

CREATE INDEX idx_emp_dept ON employee_profiles(dept_id);
CREATE INDEX idx_tasks_project ON project_tasks(project_id);
CREATE INDEX idx_projects_manager ON projects(manager_id);
CREATE INDEX idx_tasks_assigned ON project_tasks(assigned_to);
CREATE INDEX idx_dept_code ON departments(dept_code);

ALTER TABLE departments ADD COLUMN head_of_department INTEGER REFERENCES employee_profiles(emp_id);
ALTER TABLE project_tasks ADD COLUMN cost_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN client_id INTEGER;
ALTER TABLE project_members ADD COLUMN security_level INTEGER DEFAULT 1;
ALTER TABLE employee_profiles ADD COLUMN is_remote BOOLEAN DEFAULT TRUE;

UPDATE departments SET office_location = 'New York' WHERE dept_code = 'ENG';
UPDATE departments SET office_location = 'London' WHERE dept_code = 'HR';
UPDATE departments SET office_location = 'San Francisco' WHERE dept_code = 'MKT';

UPDATE employee_profiles SET internal_rank = 5 WHERE first_name = 'John';
UPDATE employee_profiles SET internal_rank = 7 WHERE first_name = 'Jane';

ALTER TABLE projects ADD COLUMN sponsor_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN is_milestone BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN fiscal_year_start DATE;
ALTER TABLE employee_profiles ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE project_members ADD COLUMN hours_allocated INTEGER DEFAULT 0;

INSERT INTO project_members (project_id, emp_id, role_name) VALUES (1, 1, 'Developer');
INSERT INTO project_members (project_id, emp_id, role_name) VALUES (1, 2, 'Lead');

UPDATE project_tasks SET priority_label = 'HIGH' WHERE estimated_hours > 50;
UPDATE project_tasks SET priority_label = 'MEDIUM' WHERE estimated_hours <= 50;

ALTER TABLE projects ADD COLUMN project_type VARCHAR(30);
ALTER TABLE departments ADD COLUMN cost_center_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE employee_profiles ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE project_members ADD COLUMN access_key UUID DEFAULT gen_random_uuid();

ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE departments ADD COLUMN manager_email VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN validation_required BOOLEAN DEFAULT TRUE;
ALTER TABLE employee_profiles ADD COLUMN date_of_birth DATE;
ALTER TABLE project_members ADD COLUMN is_primary_contact BOOLEAN DEFAULT FALSE;

ALTER TABLE projects ADD COLUMN sustainability_impact_score INTEGER;
ALTER TABLE departments ADD COLUMN active_flag BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN quality_assurance_passed BOOLEAN DEFAULT FALSE;
ALTER TABLE employee_profiles ADD COLUMN last_login TIMESTAMP;
ALTER TABLE project_members ADD COLUMN review_cycle_days INTEGER DEFAULT 90;

ALTER TABLE projects ADD COLUMN architecture_diagram_path TEXT;
ALTER TABLE departments ADD COLUMN description TEXT;
ALTER TABLE project_tasks ADD COLUMN technical_debt_points INTEGER DEFAULT 0;
ALTER TABLE employee_profiles ADD COLUMN tax_id VARCHAR(20);
ALTER TABLE project_members ADD COLUMN last_audit_date TIMESTAMP;

ALTER TABLE projects ADD COLUMN stakeholder_group VARCHAR(100);
ALTER TABLE departments ADD COLUMN compliance_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN verification_code VARCHAR(50);
ALTER TABLE employee_profiles ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE project_members ADD COLUMN certification_required BOOLEAN DEFAULT FALSE;

ALTER TABLE projects ADD COLUMN project_owner VARCHAR(100);
ALTER TABLE departments ADD COLUMN region_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN automated_testing_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE employee_profiles ADD COLUMN workspace_location VARCHAR(50);
ALTER TABLE project_members ADD COLUMN assigned_manager_id INTEGER REFERENCES employee_profiles(emp_id);