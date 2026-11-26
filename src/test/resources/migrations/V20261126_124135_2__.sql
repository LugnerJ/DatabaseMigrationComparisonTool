DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE,
    salary INTEGER,
    active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    department_id INTEGER REFERENCES departments(id)
);

CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_name VARCHAR(50),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name VARCHAR(255),
    priority_level INTEGER,
    assigned_to INTEGER REFERENCES employees(id),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;

GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_members TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;

INSERT INTO departments (name, budget) VALUES ('Engineering', 500000.00);
INSERT INTO departments (name, budget) VALUES ('Marketing', 250000.00);
INSERT INTO departments (name, budget) VALUES ('Human Resources', 100000.00);

INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('John', 'Doe', 'john.doe@example.com', 1, 95000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Jane', 'Smith', 'jane.smith@example.com', 1, 105000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Alice', 'Johnson', 'alice.j@example.com', 2, 75000);

INSERT INTO projects (title, description, department_id) VALUES ('Database Migration', 'Migrate legacy data to PostgreSQL 16', 1);
INSERT INTO projects (title, description, department_id) VALUES ('Q4 Marketing Campaign', 'End of year social media blitz', 2);

INSERT INTO project_members (project_id, employee_id, role_name) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_members (project_id, employee_id, role_name) VALUES (1, 2, 'Senior Developer');
INSERT INTO project_members (project_id, employee_id, role_name) VALUES (2, 3, 'Campaign Manager');

INSERT INTO project_tasks (project_id, task_name, priority_level, assigned_to) VALUES (1, 'Setup Schema', 1, 1);
INSERT INTO project_tasks (project_id, task_name, priority_level, assigned_to) VALUES (1, 'Configure Roles', 2, 2);
INSERT INTO project_tasks (project_id, task_name, priority_level, assigned_to) VALUES (2, 'Design Banners', 1, 3);
INSERT INTO project_tasks (project_id, task_name, priority_level, assigned_to) VALUES (2, 'Copywriting', 3, 3);

ALTER TABLE employees ADD COLUMN manager_id INTEGER REFERENCES employees(id);
ALTER TABLE employees ADD COLUMN office_location VARCHAR(100);
ALTER TABLE projects ADD COLUMN status VARCHAR(50);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN notes TEXT;
ALTER TABLE project_members ADD COLUMN availability_percentage INTEGER;
ALTER TABLE departments ADD COLUMN manager_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER REFERENCES project_tasks(id);
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15,2);
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE project_members ADD COLUMN clearance_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN category VARCHAR(50);
ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE projects ADD COLUMN security_classification VARCHAR(50);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE projects ADD COLUMN tech_stack_primary VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN created_by_user VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN project_lead_id INTEGER REFERENCES employees(id);
ALTER TABLE departments ADD COLUMN division_head VARCHAR(100);
ALTER TABLE project_members ADD COLUMN certification_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN severity_score INTEGER;
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE projects ADD COLUMN total_milestones INTEGER;
ALTER TABLE departments ADD COLUMN office_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN driving_license_number VARCHAR(50);
ALTER TABLE projects ADD COLUMN archive_status BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN progress_percentage INTEGER;
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER REFERENCES departments(id);
ALTER TABLE employees ADD COLUMN bank_account_number VARCHAR(50);
ALTER TABLE projects ADD COLUMN vendor_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN blocker_reason TEXT;
ALTER TABLE employees ADD COLUMN job_title VARCHAR(100);
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN verification_status VARCHAR(50);
ALTER TABLE departments ADD COLUMN building_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN spouse_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN sustainability_rating INTEGER;
ALTER TABLE project_tasks ADD COLUMN task_color_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN graduation_year INTEGER;
ALTER TABLE projects ADD COLUMN complexity_index NUMERIC(5,2);
ALTER TABLE project_tasks ADD COLUMN last_updated_by VARCHAR(100);
ALTER TABLE employees ADD COLUMN fitness_profile VARCHAR(50);
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20)