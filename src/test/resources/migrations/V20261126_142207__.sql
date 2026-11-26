DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_role;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary NUMERIC(12, 2),
    job_title VARCHAR(50)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    start_date DATE NOT NULL,
    end_date DATE,
    status VARCHAR(20) DEFAULT 'planned',
    priority INTEGER DEFAULT 1
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role VARCHAR(50),
    assignment_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(100) NOT NULL,
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date DATE,
    completed BOOLEAN DEFAULT FALSE,
    hours_estimated INTEGER,
    description TEXT
);

CREATE ROLE manager_role;
CREATE ROLE analyst_role;

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT manager_role TO project_manager;
GRANT analyst_role TO data_analyst;

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_members TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;

GRANT SELECT ON departments TO analyst_role;
GRANT SELECT ON employees TO analyst_role;
GRANT SELECT ON projects TO analyst_role;
GRANT SELECT ON project_tasks TO analyst_role;

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, location, budget) VALUES ('HR', 'Building B', 100000.00);
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (1, 'John', 'Doe', 'john.doe@corp.com', '2020-01-15', 85000.00, 'Senior Engineer');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (1, 'Jane', 'Smith', 'jane.smith@corp.com', '2021-03-22', 92000.00, 'Lead Developer');
INSERT INTO projects (project_name, department_id, start_date, status, priority) VALUES ('Cloud Migration', 1, '2023-06-01', 'in-progress', 2);
INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, hours_estimated, description) VALUES (1, 'Database Schema Design', 1, '2023-07-01', 40, 'Design the schema for the migration');
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, hours_estimated, description) VALUES (1, 'API Documentation', 2, '2023-07-15', 20, 'Document the existing internal APIs');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE project_tasks ALTER COLUMN hours_estimated SET DEFAULT 0;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN office_phone VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN priority_level VARCHAR(10);
ALTER TABLE projects ADD COLUMN manager_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE employees ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN notes TEXT;
ALTER TABLE departments ADD COLUMN manager_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE projects ALTER COLUMN priority SET DEFAULT 3;
ALTER TABLE project_tasks ADD COLUMN updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE employees ADD COLUMN clearance_level INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE project_members ADD COLUMN hours_allocated INTEGER;
ALTER TABLE employees ADD COLUMN certification_date DATE;
ALTER TABLE project_tasks ADD COLUMN severity VARCHAR(20);
ALTER TABLE projects ADD COLUMN estimated_cost NUMERIC(15, 2);
ALTER TABLE departments ADD COLUMN department_head INTEGER REFERENCES employees(employee_id);
ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 0.00;
ALTER TABLE projects ADD COLUMN version_number VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER REFERENCES project_tasks(task_id);
ALTER TABLE employees ADD COLUMN personal_email VARCHAR(100);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN site_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_blocked BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN risk_score INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN cost_center VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN completion_date TIMESTAMP;
ALTER TABLE employees ADD COLUMN last_review_date DATE;
ALTER TABLE projects ADD COLUMN budget_currency VARCHAR(3);
ALTER TABLE project_tasks ADD COLUMN effort_actual INTEGER;
ALTER TABLE employees ADD COLUMN building_access_card_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN archival_date DATE;
ALTER TABLE departments ADD COLUMN head_office_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN audit_trail TEXT;
ALTER TABLE employees ADD COLUMN payroll_id VARCHAR(20);
ALTER TABLE projects ADD COLUMN tag_list TEXT;
ALTER TABLE project_tasks ADD COLUMN complexity_rating INTEGER;
ALTER TABLE employees ADD COLUMN manager_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE projects ADD COLUMN objective TEXT;
ALTER TABLE departments ADD COLUMN division VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN reviewer_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE employees ADD COLUMN remote_work_eligibility BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN stakeholders TEXT;
ALTER TABLE departments ADD COLUMN foundation_date DATE;
ALTER TABLE project_tasks ADD COLUMN feedback_notes TEXT;
ALTER TABLE employees ADD COLUMN vacation_days_accrued INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN milestone_count INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE project_tasks ADD COLUMN tool_requirement TEXT;
ALTER TABLE employees ADD COLUMN disciplinary_record TEXT;
ALTER TABLE projects ADD COLUMN quality_standard_ref VARCHAR(20);
ALTER TABLE departments ADD COLUMN building_security_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN reference_link TEXT;
ALTER TABLE employees ADD COLUMN training_completion_date DATE;
ALTER TABLE projects ADD COLUMN steering_committee_members TEXT;
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER REFERENCES departments(department_id);
ALTER TABLE project_tasks ADD COLUMN related_department_id INTEGER REFERENCES departments(department_id);
ALTER TABLE employees ADD COLUMN retirement_eligibility_date DATE;
ALTER TABLE projects ADD COLUMN legal_clearance_status VARCHAR(20);
ALTER TABLE departments ADD COLUMN contact_extension VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN escalation_path TEXT;
ALTER TABLE employees ADD COLUMN primary_skill VARCHAR(50);
ALTER TABLE projects ADD COLUMN funding_source VARCHAR(50);
ALTER TABLE departments ADD COLUMN printer_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN verification_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN language_proficiencies TEXT;
ALTER TABLE projects ADD COLUMN governance_compliance_ref VARCHAR(20);
ALTER TABLE departments ADD COLUMN elevator_access_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE employees ADD COLUMN previous_employer VARCHAR(100);
ALTER TABLE projects ADD COLUMN executive_sponsor_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN mail_room_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN task_type VARCHAR(20) DEFAULT 'development'