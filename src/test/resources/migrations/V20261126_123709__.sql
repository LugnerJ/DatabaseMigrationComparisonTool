DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS admin_user;
DROP ROLE IF EXISTS dev_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    manager_name VARCHAR(255)
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    job_title VARCHAR(100),
    is_full_time BOOLEAN DEFAULT TRUE,
    emergency_contact VARCHAR(255)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    estimated_cost INTEGER,
    priority_level SMALLINT DEFAULT 1,
    description TEXT,
    is_confidential BOOLEAN DEFAULT FALSE
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    due_date TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    complexity_score SMALLINT
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    role_in_project VARCHAR(100),
    hours_allocated INTEGER
);

CREATE USER admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER dev_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT ALL PRIVILEGES ON TABLE departments TO admin_user;
GRANT ALL PRIVILEGES ON TABLE employees TO admin_user;
GRANT ALL PRIVILEGES ON TABLE projects TO admin_user;
GRANT ALL PRIVILEGES ON TABLE tasks TO admin_user;
GRANT ALL PRIVILEGES ON TABLE project_assignments TO admin_user;

GRANT SELECT ON TABLE departments TO dev_user;
GRANT SELECT ON TABLE employees TO dev_user;
GRANT SELECT ON TABLE projects TO dev_user;
GRANT SELECT ON TABLE tasks TO dev_user;
GRANT SELECT ON TABLE project_assignments TO dev_user;

INSERT INTO departments (name, location, budget, manager_name) VALUES ('Engineering', 'New York', 5000000, 'Alice Smith');
INSERT INTO departments (name, location, budget, manager_name) VALUES ('Human Resources', 'London', 1000000, 'Bob Jones');

INSERT INTO employees (department_id, first_name, last_name, email, salary, job_title) VALUES (1, 'John', 'Doe', 'john.doe@example.com', 85000, 'Software Engineer');
INSERT INTO employees (department_id, first_name, last_name, email, salary, job_title) VALUES (1, 'Jane', 'Roe', 'jane.roe@example.com', 92000, 'Senior Developer');
INSERT INTO employees (department_id, first_name, last_name, email, salary, job_title) VALUES (2, 'Sam', 'Wilson', 'sam.w@example.com', 60000, 'HR Specialist');

INSERT INTO projects (department_id, project_name, status, estimated_cost, priority_level) VALUES (1, 'Cloud Migration', 'In Progress', 250000, 3);
INSERT INTO projects (department_id, project_name, status, estimated_cost, priority_level) VALUES (1, 'Data Warehouse', 'Planned', 150000, 2);

INSERT INTO tasks (project_id, title, due_date, estimated_hours, complexity_score) VALUES (1, 'Setup AWS environment', '2024-12-01 09:00:00', 40, 5);
INSERT INTO tasks (project_id, title, due_date, estimated_hours, complexity_score) VALUES (1, 'Database Schema', '2024-12-15 17:00:00', 20, 8);

INSERT INTO project_assignments (project_id, employee_id, role_in_project, hours_allocated) VALUES (1, 1, 'Backend Lead', 120);
INSERT INTO project_assignments (project_id, employee_id, role_in_project, hours_allocated) VALUES (1, 2, 'Architect', 80);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN office_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN sponsor_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN audit_log_active BOOLEAN DEFAULT TRUE;
ALTER TABLE tasks ADD COLUMN assigned_by_employee_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE departments ADD COLUMN phone_extension VARCHAR(10);
ALTER TABLE departments ADD COLUMN annual_review_month INTEGER;
ALTER TABLE projects ADD COLUMN tags VARCHAR(255)[];
ALTER TABLE employees ADD COLUMN personal_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN access_level SMALLINT DEFAULT 1;
ALTER TABLE tasks ADD COLUMN category VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN mission_statement TEXT;
ALTER TABLE projects ADD COLUMN risk_rating SMALLINT;
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE projects ADD COLUMN legacy_system_id INTEGER;
ALTER TABLE tasks ADD COLUMN retry_count SMALLINT DEFAULT 0;
ALTER TABLE departments ADD COLUMN region_code CHAR(3);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE projects ADD COLUMN phase_number INTEGER;