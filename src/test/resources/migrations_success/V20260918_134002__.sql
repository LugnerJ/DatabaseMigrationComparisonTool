DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS task_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS project_manager;
CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    budget NUMERIC(15, 2),
    head_of_department VARCHAR(255),
    is_active BOOLEAN DEFAULT TRUE,
    office_location VARCHAR(255),
    description TEXT
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    job_title VARCHAR(100),
    department_id INTEGER REFERENCES departments(id),
    salary INTEGER,
    phone_number VARCHAR(20),
    address VARCHAR(500),
    is_manager BOOLEAN DEFAULT FALSE,
    termination_date DATE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    owner_id INTEGER REFERENCES employees(id),
    start_date DATE,
    end_date DATE,
    priority INTEGER,
    status VARCHAR(50),
    budget_limit INTEGER,
    department_id INTEGER REFERENCES departments(id),
    notes TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    name VARCHAR(255) NOT NULL,
    description TEXT,
    due_date TIMESTAMP WITH TIME ZONE,
    status VARCHAR(50),
    assigned_to INTEGER REFERENCES employees(id),
    estimated_hours INTEGER,
    completed_at TIMESTAMP WITH TIME ZONE,
    priority INTEGER,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE task_assignments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    employee_id INTEGER REFERENCES employees(id),
    role_description VARCHAR(255),
    assigned_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_lead BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    access_level VARCHAR(50),
    joined_date DATE DEFAULT CURRENT_DATE
);
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN skype_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN linkedin_url VARCHAR(255);
ALTER TABLE employees ADD COLUMN employee_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN shift_pattern VARCHAR(50);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN classification VARCHAR(50);
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE projects ADD COLUMN currency_code VARCHAR(3);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
GRANT ALL PRIVILEGES ON TABLE departments TO migration_admin;
GRANT ALL PRIVILEGES ON TABLE employees TO migration_admin;
GRANT ALL PRIVILEGES ON TABLE projects TO migration_admin;
GRANT ALL PRIVILEGES ON TABLE tasks TO migration_admin;
GRANT ALL PRIVILEGES ON TABLE task_assignments TO migration_admin;
GRANT ALL PRIVILEGES ON TABLE project_members TO migration_admin;
GRANT SELECT, INSERT, UPDATE ON TABLE projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON TABLE tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON TABLE task_assignments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON TABLE project_members TO project_manager;
GRANT SELECT ON TABLE employees TO project_manager;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO project_manager;
INSERT INTO departments (name, code, budget, office_location) VALUES ('Engineering', 'ENG', 500000, 'Building A');
INSERT INTO departments (name, code, budget, office_location) VALUES ('Marketing', 'MKT', 250000, 'Building B');
INSERT INTO employees (first_name, last_name, email, hire_date, department_id) VALUES ('John', 'Doe', 'john.doe@example.com', '2023-01-15', 1);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id) VALUES ('Jane', 'Smith', 'jane.smith@example.com', '2023-02-01', 2);
INSERT INTO projects (title, owner_id, status, department_id) VALUES ('Database Migration', 1, 'In Progress', 1);
INSERT INTO tasks (project_id, name, status, priority) VALUES (1, 'Schema Design', 'Completed', 1);
INSERT INTO tasks (project_id, name, status, priority) VALUES (1, 'Data Migration', 'Pending', 2);
INSERT INTO project_members (project_id, employee_id, access_level) VALUES (1, 1, 'Admin');
INSERT INTO project_members (project_id, employee_id, access_level) VALUES (1, 2, 'Editor');
INSERT INTO task_assignments (task_id, employee_id, role_description) VALUES (1, 1, 'Lead Architect');
INSERT INTO task_assignments (task_id, employee_id, role_description) VALUES (2, 2, 'Data Specialist');