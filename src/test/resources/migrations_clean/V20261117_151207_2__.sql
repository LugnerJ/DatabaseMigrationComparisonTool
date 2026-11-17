DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS company_departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    is_active BOOLEAN DEFAULT TRUE,
    salary NUMERIC(12, 2),
    performance_score INTEGER,
    job_title VARCHAR(100)
);

CREATE TABLE company_departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(100) UNIQUE NOT NULL,
    budget_limit NUMERIC(15, 2),
    location_code VARCHAR(10)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    department_id INTEGER REFERENCES company_departments(department_id),
    start_date DATE,
    deadline_date DATE,
    project_status VARCHAR(50) DEFAULT 'planned',
    priority_level INTEGER DEFAULT 1,
    client_name VARCHAR(255)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description VARCHAR(255),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    estimated_hours INTEGER,
    completed_hours INTEGER DEFAULT 0,
    is_completed BOOLEAN DEFAULT FALSE,
    task_priority VARCHAR(20) DEFAULT 'medium'
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON company_departments TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;

INSERT INTO company_departments (department_name, budget_limit, location_code) VALUES ('Engineering', 5000000.00, 'NYC');
INSERT INTO company_departments (department_name, budget_limit, location_code) VALUES ('Marketing', 2000000.00, 'LA');
INSERT INTO company_departments (department_name, budget_limit, location_code) VALUES ('HR', 1000000.00, 'CHI');

INSERT INTO employees (first_name, last_name, email, job_title, salary) VALUES ('Alice', 'Smith', 'alice.smith@corp.com', 'Senior Engineer', 120000.00);
INSERT INTO employees (first_name, last_name, email, job_title, salary) VALUES ('Bob', 'Jones', 'bob.jones@corp.com', 'Manager', 150000.00);
INSERT INTO employees (first_name, last_name, email, job_title, salary) VALUES ('Charlie', 'Brown', 'charlie.brown@corp.com', 'Developer', 95000.00);

INSERT INTO projects (project_name, department_id, start_date, deadline_date, priority_level) VALUES ('Cloud Migration', 1, '2024-01-01', '2024-12-31', 5);
INSERT INTO projects (project_name, department_id, start_date, deadline_date, priority_level) VALUES ('Website Redesign', 2, '2024-03-01', '2024-09-01', 3);

INSERT INTO project_tasks (project_id, task_name, estimated_hours, is_completed) VALUES (1, 'Requirement Gathering', 40, TRUE);
INSERT INTO project_tasks (project_id, task_name, estimated_hours, is_completed) VALUES (1, 'Architecture Design', 80, FALSE);
INSERT INTO project_tasks (project_id, task_name, estimated_hours, is_completed) VALUES (2, 'Brand Audit', 20, FALSE);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN home_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE project_tasks ADD COLUMN assigned_to INTEGER REFERENCES employees(employee_id);
ALTER TABLE company_departments ADD COLUMN manager_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE project_members ADD COLUMN hours_allocated INTEGER;
ALTER TABLE project_members ADD COLUMN is_lead BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN currency_code VARCHAR(3) DEFAULT 'USD';
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE company_departments ADD COLUMN floor_number INTEGER;
ALTER TABLE projects ADD COLUMN client_email VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN documentation_url VARCHAR(500);
ALTER TABLE employees ADD COLUMN skill_level INTEGER;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN project_clearance_level INTEGER DEFAULT 1;
ALTER TABLE company_departments ADD COLUMN sector_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN blocker_task_id INTEGER REFERENCES project_tasks(task_id);
ALTER TABLE employees ADD COLUMN office_number VARCHAR(10);
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN retry_count INTEGER DEFAULT 0;
ALTER TABLE company_departments ADD COLUMN is_remote_friendly BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE projects ADD COLUMN parent_project_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN audit_log_summary VARCHAR(500);
ALTER TABLE company_departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN nationality VARCHAR(50);
ALTER TABLE projects ADD COLUMN sustainability_impact INTEGER;
ALTER TABLE project_tasks ADD COLUMN category_tag VARCHAR(50);
ALTER TABLE company_departments ADD COLUMN founding_year INTEGER;
ALTER TABLE employees ADD COLUMN twitter_handle VARCHAR(100);
ALTER TABLE projects ADD COLUMN project_vision VARCHAR(1000);
ALTER TABLE project_tasks ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE company_departments ADD COLUMN region_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN primary_language VARCHAR(50);
ALTER TABLE projects ADD COLUMN launch_phase VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN milestone_marker BOOLEAN DEFAULT FALSE;
ALTER TABLE company_departments ADD COLUMN office_capacity INTEGER;
ALTER TABLE employees ADD COLUMN clearance_level INTEGER;
ALTER TABLE projects ADD COLUMN sponsor_name VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN dependency_graph_node VARCHAR(50);
ALTER TABLE company_departments ADD COLUMN regional_head_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE projects ADD COLUMN estimated_cost_usd NUMERIC(15,2);
ALTER TABLE project_tasks ADD COLUMN error_rate_percentage NUMERIC(5,2);
ALTER TABLE company_departments ADD COLUMN fiscal_year_start VARCHAR(10);
ALTER TABLE employees ADD COLUMN preferred_work_location VARCHAR(50);
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN developer_comments VARCHAR(2000)