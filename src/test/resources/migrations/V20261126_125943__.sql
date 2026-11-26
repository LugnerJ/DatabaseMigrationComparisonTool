DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    department_id INTEGER REFERENCES departments(department_id),
    status VARCHAR(50) DEFAULT 'planned',
    priority INTEGER
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role VARCHAR(50),
    assigned_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(employee_id),
    task_description TEXT,
    due_date DATE,
    completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    priority_level VARCHAR(20)
);

GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;

INSERT INTO departments (department_name, location, budget) VALUES ('Engineering', 'New York', 500000.00);
INSERT INTO departments (department_name, location, budget) VALUES ('Marketing', 'San Francisco', 250000.00);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('John', 'Doe', 'john.doe@example.com', 85000.00);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Jane', 'Smith', 'jane.smith@example.com', 92000.00);
INSERT INTO projects (project_name, start_date, department_id, priority) VALUES ('Cloud Migration', '2024-01-01', 1, 1);
INSERT INTO projects (project_name, start_date, department_id, priority) VALUES ('Brand Refresh', '2024-02-01', 2, 2);
INSERT INTO project_tasks (project_id, task_description, estimated_hours, priority_level) VALUES (1, 'Database setup', 40, 'High');
INSERT INTO project_tasks (project_id, task_description, estimated_hours, priority_level) VALUES (1, 'API documentation', 20, 'Medium');
INSERT INTO project_tasks (project_id, task_description, estimated_hours, priority_level) VALUES (2, 'Logo design', 30, 'High');
INSERT INTO project_tasks (project_id, task_description, estimated_hours, priority_level) VALUES (2, 'Social media assets', 50, 'Low');
INSERT INTO project_tasks (project_id, task_description, estimated_hours, priority_level) VALUES (1, 'Server provisioning', 15, 'High');
INSERT INTO project_tasks (project_id, task_description, estimated_hours, priority_level) VALUES (2, 'Market research', 40, 'Medium');
INSERT INTO project_tasks (project_id, task_description, estimated_hours, priority_level) VALUES (1, 'Security hardening', 25, 'High');
INSERT INTO project_tasks (project_id, task_description, estimated_hours, priority_level) VALUES (2, 'Campaign planning', 35, 'Medium');
INSERT INTO project_tasks (project_id, task_description, estimated_hours, priority_level) VALUES (1, 'Load testing', 20, 'Low');
INSERT INTO project_tasks (project_id, task_description, estimated_hours, priority_level) VALUES (2, 'Influencer outreach', 45, 'Medium');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE employees ADD COLUMN bio TEXT;
ALTER TABLE projects ADD COLUMN budget_override NUMERIC(15, 2);
ALTER TABLE departments ADD COLUMN head_of_department INTEGER;
ALTER TABLE project_tasks ADD COLUMN tags TEXT;
ALTER TABLE employees ADD COLUMN skill_level INTEGER;
ALTER TABLE projects ADD COLUMN security_level INTEGER DEFAULT 1;
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE projects ADD COLUMN repository_url VARCHAR(500);
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN archive_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN environment_type VARCHAR(20);
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN reviewer_id INTEGER;
ALTER TABLE employees ADD COLUMN clearance_level INTEGER;
ALTER TABLE projects ADD COLUMN deployment_schedule_id INTEGER;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE employees ADD COLUMN birthday DATE;
ALTER TABLE projects ADD COLUMN maintenance_window_start TIME;
ALTER TABLE departments ADD COLUMN cost_center_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN documentation_link TEXT;
ALTER TABLE employees ADD COLUMN social_handle VARCHAR(100);
ALTER TABLE projects ADD COLUMN billing_code VARCHAR(50);
ALTER TABLE departments ADD COLUMN business_unit VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN error_count INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(20);
ALTER TABLE projects ADD COLUMN launch_date DATE;
ALTER TABLE departments ADD COLUMN hr_representative_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN audit_log_ref VARCHAR(100);
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE projects ADD COLUMN regulatory_compliance_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN building_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN batch_id INTEGER;
ALTER TABLE employees ADD COLUMN job_title VARCHAR(100);
ALTER TABLE projects ADD COLUMN vendor_contact_id INTEGER;
ALTER TABLE departments ADD COLUMN facility_manager_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN retry_count INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN status_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN public_facing BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN room_number VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN validation_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN contract_type VARCHAR(20);
ALTER TABLE projects ADD COLUMN lifecycle_stage VARCHAR(30);
ALTER TABLE departments ADD COLUMN timezone VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN sequence_number INTEGER;