DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_tasks;
DROP TABLE IF EXISTS department_resources;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS manager_user;
DROP USER IF EXISTS employee_user;

CREATE USER manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER employee_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(255),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50)
);

CREATE TABLE project_milestones (
    milestone_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE department_resources (
    resource_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    resource_name VARCHAR(255),
    quantity INTEGER
);

CREATE TABLE employee_tasks (
    task_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    title VARCHAR(255),
    description TEXT,
    priority INTEGER
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role VARCHAR(100)
);

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, location, budget) VALUES ('HR', 'Building B', 100000.00);
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary) VALUES (1, 'John', 'Doe', 'john.doe@corp.com', '2020-01-01', 75000.00);
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary) VALUES (1, 'Jane', 'Smith', 'jane.smith@corp.com', '2021-03-15', 82000.00);
INSERT INTO projects (title, start_date, end_date, status) VALUES ('Database Migration', '2023-01-01', '2023-12-31', 'In Progress');
INSERT INTO project_milestones (project_id, title, due_date, is_completed) VALUES (1, 'Schema Design', '2023-06-01', TRUE);
INSERT INTO project_milestones (project_id, title, due_date, is_completed) VALUES (1, 'Data Migration', '2023-09-01', FALSE);
INSERT INTO employee_tasks (employee_id, title, description, priority) VALUES (1, 'Refactor code', 'Clean up existing repository', 1);
INSERT INTO employee_tasks (employee_id, title, description, priority) VALUES (2, 'Write documentation', 'Prepare technical manuals', 2);
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (1, 1, 'Lead Developer');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (1, 2, 'Systems Architect');
INSERT INTO department_resources (department_id, resource_name, quantity) VALUES (1, 'Server Rack', 5);
INSERT INTO department_resources (department_id, resource_name, quantity) VALUES (1, 'Workstation', 20);

GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_milestones TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employee_tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON department_resources TO manager_user;

GRANT SELECT ON departments TO employee_user;
GRANT SELECT ON employees TO employee_user;
GRANT SELECT ON projects TO employee_user;
GRANT SELECT ON project_milestones TO employee_user;
GRANT SELECT, UPDATE ON employee_tasks TO employee_user;
GRANT SELECT ON project_assignments TO employee_user;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE employee_tasks ADD COLUMN status VARCHAR(50);
ALTER TABLE project_milestones ADD COLUMN weight FLOAT;
ALTER TABLE projects ADD COLUMN owner_id INTEGER;
ALTER TABLE employees ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN region VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE employee_tasks ADD COLUMN due_date TIMESTAMP;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE department_resources ADD COLUMN serial_number VARCHAR(100);
ALTER TABLE project_milestones ADD COLUMN created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE employees ADD COLUMN job_title VARCHAR(100);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE project_assignments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE employee_tasks ADD COLUMN category VARCHAR(50);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE department_resources ADD COLUMN purchase_date DATE;
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE departments ADD COLUMN department_head VARCHAR(255);
ALTER TABLE project_milestones ADD COLUMN description TEXT;
ALTER TABLE project_assignments ADD COLUMN comments TEXT;
ALTER TABLE employee_tasks ADD COLUMN comments TEXT;
ALTER TABLE projects ADD COLUMN manager_contact VARCHAR(255);
ALTER TABLE department_resources ADD COLUMN supplier VARCHAR(255);
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(20);
ALTER TABLE departments ADD COLUMN is_operational BOOLEAN DEFAULT TRUE;
ALTER TABLE project_milestones ADD COLUMN reviewer_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN hours_allocated INTEGER;
ALTER TABLE employee_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE projects ADD COLUMN objective TEXT;
ALTER TABLE department_resources ADD COLUMN maintenance_cycle_days INTEGER;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE project_milestones ADD COLUMN status VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN report_to_manager BOOLEAN DEFAULT TRUE;
ALTER TABLE employee_tasks ADD COLUMN completion_date TIMESTAMP;
ALTER TABLE projects ADD COLUMN security_level INTEGER;
ALTER TABLE department_resources ADD COLUMN cost_per_unit NUMERIC(12, 2);
ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE departments ADD COLUMN office_hours VARCHAR(100);
ALTER TABLE project_milestones ADD COLUMN sequence_order INTEGER;
ALTER TABLE project_assignments ADD COLUMN last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE employee_tasks ADD COLUMN last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ADD COLUMN updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE department_resources ADD COLUMN status VARCHAR(50);
ALTER TABLE employees ADD COLUMN gender VARCHAR(20);
ALTER TABLE departments ADD COLUMN parking_spaces INTEGER;
ALTER TABLE project_milestones ADD COLUMN verification_code VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN access_level VARCHAR(50);
ALTER TABLE employee_tasks ADD COLUMN reference_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN project_lead VARCHAR(255);
ALTER TABLE department_resources ADD COLUMN warranty_expiry DATE;
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(10);
ALTER TABLE departments ADD COLUMN building_code VARCHAR(50);
ALTER TABLE project_milestones ADD COLUMN risk_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN project_phase VARCHAR(50);
ALTER TABLE employee_tasks ADD COLUMN task_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN website_url VARCHAR(255);
ALTER TABLE department_resources ADD COLUMN room_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN nationality VARCHAR(100);
ALTER TABLE departments ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE project_milestones ADD COLUMN impact_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN time_zone VARCHAR(50);
ALTER TABLE employee_tasks ADD COLUMN visibility_level VARCHAR(50);
ALTER TABLE projects ADD COLUMN stakeholder_group VARCHAR(255);
ALTER TABLE department_resources ADD COLUMN tag_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN martial_status VARCHAR(50);
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(255);
ALTER TABLE project_milestones ADD COLUMN audit_log TEXT;
ALTER TABLE project_assignments ADD COLUMN task_dependency_id INTEGER;
ALTER TABLE employee_tasks ADD COLUMN sub_task_count INTEGER;
ALTER TABLE projects ADD COLUMN audit_timestamp TIMESTAMP;
ALTER TABLE department_resources ADD COLUMN insurance_provider VARCHAR(255);
ALTER TABLE employees ADD COLUMN salary_grade VARCHAR(20);
ALTER TABLE departments ADD COLUMN capacity_limit INTEGER;
ALTER TABLE project_milestones ADD COLUMN approval_date DATE;
ALTER TABLE project_assignments ADD COLUMN skill_set_required VARCHAR(255);
ALTER TABLE employee_tasks ADD COLUMN blocking_task_id INTEGER;
ALTER TABLE projects ADD COLUMN milestone_count INTEGER;
ALTER TABLE department_resources ADD COLUMN depreciation_rate FLOAT;
ALTER TABLE employees ADD COLUMN certification_level VARCHAR(100);
ALTER TABLE departments ADD COLUMN sustainability_score INTEGER;
ALTER TABLE project_milestones ADD COLUMN milestone_type VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN performance_rating INTEGER;
ALTER TABLE employee_tasks ADD COLUMN effort_estimate INTEGER;
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(100);
ALTER TABLE department_resources ADD COLUMN usage_history_log TEXT;
ALTER TABLE employees ADD COLUMN license_number VARCHAR(100)