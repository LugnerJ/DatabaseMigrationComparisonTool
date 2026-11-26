DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS employee_projects;
DROP TABLE IF EXISTS company_projects;
DROP TABLE IF EXISTS company_employees;
DROP TABLE IF EXISTS company_departments;
DROP TABLE IF EXISTS company_offices;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS team_lead;
CREATE TABLE company_offices (
    office_id INTEGER PRIMARY KEY,
    office_name VARCHAR(255),
    office_location VARCHAR(255),
    max_capacity INTEGER,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE company_departments (
    department_id INTEGER PRIMARY KEY,
    office_id INTEGER REFERENCES company_offices(office_id),
    department_name VARCHAR(255),
    budget NUMERIC(15, 2),
    is_active BOOLEAN
);
CREATE TABLE company_employees (
    employee_id INTEGER PRIMARY KEY,
    department_id INTEGER REFERENCES company_departments(department_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    salary INTEGER,
    hire_date DATE
);
CREATE TABLE company_projects (
    project_id INTEGER PRIMARY KEY,
    department_id INTEGER REFERENCES company_departments(department_id),
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    priority_level INTEGER
);
CREATE TABLE employee_projects (
    assignment_id INTEGER PRIMARY KEY,
    employee_id INTEGER REFERENCES company_employees(employee_id),
    project_id INTEGER REFERENCES company_projects(project_id),
    role_description VARCHAR(500),
    hours_allocated INTEGER
);
CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES company_projects(project_id),
    task_name VARCHAR(255),
    status VARCHAR(50),
    due_date DATE
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER team_lead WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON company_offices TO project_manager;
GRANT SELECT, INSERT, UPDATE ON company_departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON company_employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON company_projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employee_projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT ON company_offices TO team_lead;
GRANT SELECT ON company_departments TO team_lead;
GRANT SELECT, INSERT, UPDATE ON company_projects TO team_lead;
GRANT SELECT, INSERT, UPDATE ON employee_projects TO team_lead;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO team_lead;
ALTER TABLE company_employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE company_employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE company_employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE company_employees ADD COLUMN years_of_experience INTEGER;
ALTER TABLE company_employees ADD COLUMN primary_skill VARCHAR(100);
ALTER TABLE company_projects ADD COLUMN project_description TEXT;
ALTER TABLE company_projects ADD COLUMN project_manager_id INTEGER;
ALTER TABLE company_projects ADD COLUMN is_confidential BOOLEAN;
ALTER TABLE company_projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE company_projects ADD COLUMN billing_rate NUMERIC(10, 2);
ALTER TABLE project_tasks ADD COLUMN priority_score FLOAT;
ALTER TABLE project_tasks ADD COLUMN estimated_hours FLOAT;
ALTER TABLE project_tasks ADD COLUMN actual_hours FLOAT;
ALTER TABLE project_tasks ADD COLUMN complexity_rating INTEGER;
ALTER TABLE project_tasks ADD COLUMN assigned_manager_id INTEGER;
ALTER TABLE company_departments ADD COLUMN manager_name VARCHAR(255);
ALTER TABLE company_departments ADD COLUMN floor_number INTEGER;
ALTER TABLE company_departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE company_departments ADD COLUMN is_remote_enabled BOOLEAN;
ALTER TABLE company_departments ADD COLUMN annual_bonus_pool NUMERIC(15, 2);
INSERT INTO company_offices (office_id, office_name, office_location, max_capacity) VALUES (1, 'Headquarters', 'New York', 500);
INSERT INTO company_departments (department_id, office_id, department_name, budget, is_active) VALUES (1, 1, 'Engineering', 1000000.00, TRUE);
INSERT INTO company_employees (employee_id, department_id, first_name, last_name, email, salary, hire_date) VALUES (1, 1, 'John', 'Doe', 'john.doe@corp.com', 85000, '2023-01-01');
INSERT INTO company_projects (project_id, department_id, project_name, start_date, end_date, priority_level) VALUES (1, 1, 'Migration V1', '2024-01-01', '2024-12-31', 1);
INSERT INTO employee_projects (assignment_id, employee_id, project_id, role_description, hours_allocated) VALUES (1, 1, 1, 'Lead Architect', 40);
INSERT INTO project_tasks (task_id, project_id, task_name, status, due_date) VALUES (1, 1, 'Schema Design', 'IN_PROGRESS', '2024-03-01');
ALTER TABLE company_employees ALTER COLUMN email SET NOT NULL;
ALTER TABLE company_employees ALTER COLUMN first_name SET NOT NULL;
ALTER TABLE company_employees ALTER COLUMN last_name SET NOT NULL;
ALTER TABLE company_departments ALTER COLUMN department_name SET NOT NULL;
ALTER TABLE company_offices ALTER COLUMN office_name SET NOT NULL;
ALTER TABLE company_projects ALTER COLUMN project_name SET NOT NULL;
ALTER TABLE employee_projects ALTER COLUMN employee_id SET NOT NULL;
ALTER TABLE employee_projects ALTER COLUMN project_id SET NOT NULL;
ALTER TABLE project_tasks ALTER COLUMN task_name SET NOT NULL;
ALTER TABLE project_tasks ALTER COLUMN status SET NOT NULL;
ALTER TABLE company_employees ALTER COLUMN salary SET DEFAULT 0;
ALTER TABLE company_departments ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE company_projects ALTER COLUMN priority_level SET DEFAULT 3;
ALTER TABLE project_tasks ALTER COLUMN estimated_hours SET DEFAULT 0.0;
ALTER TABLE project_tasks ALTER COLUMN actual_hours SET DEFAULT 0.0;
ALTER TABLE company_offices ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE company_offices ADD COLUMN maintenance_day VARCHAR(20);
ALTER TABLE company_offices ADD COLUMN ventilation_code VARCHAR(10);
ALTER TABLE company_offices ADD COLUMN network_bandwidth_gbps INTEGER;
ALTER TABLE company_offices ADD COLUMN wifi_ssid VARCHAR(50);
ALTER TABLE company_employees ADD COLUMN preferred_language VARCHAR(50);
ALTER TABLE company_employees ADD COLUMN is_contractor BOOLEAN DEFAULT FALSE;
ALTER TABLE company_employees ADD COLUMN badge_number INTEGER;
ALTER TABLE company_employees ADD COLUMN parking_spot_id VARCHAR(20);
ALTER TABLE company_employees ADD COLUMN workstation_id VARCHAR(20);
ALTER TABLE company_projects ADD COLUMN budget_currency VARCHAR(3) DEFAULT 'USD';
ALTER TABLE company_projects ADD COLUMN project_lead_email VARCHAR(255);
ALTER TABLE company_projects ADD COLUMN sprint_length_weeks INTEGER;
ALTER TABLE company_projects ADD COLUMN repository_url VARCHAR(500);
ALTER TABLE company_projects ADD COLUMN deployment_environment VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN parent_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN blockers_count INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_recurring BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN created_by_user_id INTEGER;
ALTER TABLE company_departments ADD COLUMN email_alias VARCHAR(255);
ALTER TABLE company_departments ADD COLUMN cost_center_code VARCHAR(20);
ALTER TABLE company_departments ADD COLUMN parent_department_id INTEGER;
ALTER TABLE company_departments ADD COLUMN head_of_department_id INTEGER;
ALTER TABLE company_departments ADD COLUMN site_region VARCHAR(50)