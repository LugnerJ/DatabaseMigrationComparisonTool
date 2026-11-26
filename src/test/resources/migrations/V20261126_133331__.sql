DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    salary INTEGER,
    hire_date DATE,
    department_id INTEGER REFERENCES departments(department_id),
    is_active BOOLEAN DEFAULT TRUE,
    performance_rating INTEGER,
    office_phone VARCHAR(50),
    emergency_contact VARCHAR(255)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    department_id INTEGER REFERENCES departments(department_id),
    lead_employee_id INTEGER REFERENCES employees(employee_id),
    priority_level INTEGER,
    budget_allocation INTEGER
);

CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_name VARCHAR(100),
    joined_date DATE,
    hours_per_week INTEGER,
    UNIQUE(project_id, employee_id)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(employee_id),
    title VARCHAR(255),
    details TEXT,
    deadline TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE,
    severity_level VARCHAR(20),
    estimated_effort_hours INTEGER,
    actual_effort_hours INTEGER,
    phase_name VARCHAR(50)
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_tasks TO project_manager;

GRANT SELECT ON TABLE departments TO data_analyst;
GRANT SELECT ON TABLE employees TO data_analyst;
GRANT SELECT ON TABLE projects TO data_analyst;
GRANT SELECT ON TABLE project_tasks TO data_analyst;

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'New York', 500000);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'Chicago', 250000);
INSERT INTO departments (name, location, budget) VALUES ('Human Resources', 'Austin', 150000);

INSERT INTO employees (first_name, last_name, email, salary, hire_date, department_id) VALUES ('Alice', 'Smith', 'alice@company.com', 85000, '2020-01-15', 1);
INSERT INTO employees (first_name, last_name, email, salary, hire_date, department_id) VALUES ('Bob', 'Jones', 'bob@company.com', 75000, '2021-03-22', 1);
INSERT INTO employees (first_name, last_name, email, salary, hire_date, department_id) VALUES ('Charlie', 'Brown', 'charlie@company.com', 60000, '2022-07-10', 2);

INSERT INTO projects (title, description, start_date, status, department_id, lead_employee_id) VALUES ('Cloud Migration', 'Migrating data to cloud', '2023-01-01', 'In Progress', 1, 1);
INSERT INTO projects (title, description, start_date, status, department_id, lead_employee_id) VALUES ('Brand Refresh', 'Update marketing assets', '2023-06-01', 'Planning', 2, 3);

INSERT INTO project_tasks (project_id, assigned_to, title, phase_name, severity_level) VALUES (1, 2, 'Setup Infrastructure', 'Dev', 'High');
INSERT INTO project_tasks (project_id, assigned_to, title, phase_name, severity_level) VALUES (1, 2, 'Test API Endpoints', 'QA', 'Medium');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN home_address VARCHAR(500);
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN priority_order INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN skill_set TEXT;
ALTER TABLE projects ADD COLUMN project_manager_email VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN audit_log_summary TEXT;
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER;
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(50);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN security_clearance_level INTEGER DEFAULT 1;
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN personal_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN objective_description TEXT;
ALTER TABLE project_tasks ADD COLUMN documentation_url VARCHAR(1000);
ALTER TABLE departments ADD COLUMN manager_employee_id INTEGER;
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE projects ADD COLUMN total_forecast_cost NUMERIC(15,2);
ALTER TABLE project_tasks ADD COLUMN resource_dependency_ids INTEGER[];