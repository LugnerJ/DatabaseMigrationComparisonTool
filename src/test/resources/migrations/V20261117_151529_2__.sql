DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS app_user;

CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    is_active BOOLEAN DEFAULT TRUE,
    salary_grade SMALLINT,
    base_salary_factor FLOAT
);

CREATE TABLE employee_profiles (
    profile_id SERIAL PRIMARY KEY,
    emp_id INTEGER UNIQUE REFERENCES employees(emp_id),
    bio TEXT,
    skills TEXT[],
    linkedin_url VARCHAR(500),
    emergency_contact_name VARCHAR(255),
    emergency_contact_phone VARCHAR(50)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    total_allocated_hours INTEGER,
    priority_level INTEGER
);

CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_description VARCHAR(255),
    assigned_at DATE DEFAULT CURRENT_DATE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(emp_id),
    task_title VARCHAR(255) NOT NULL,
    description TEXT,
    deadline TIMESTAMP WITH TIME ZONE,
    estimated_hours NUMERIC(10, 2),
    is_completed BOOLEAN DEFAULT FALSE,
    complexity_score INTEGER,
    task_metadata_json JSON
);

INSERT INTO departments (dept_name, location, budget) VALUES ('Engineering', 'New York', 500000.00);
INSERT INTO departments (dept_name, location, budget) VALUES ('Human Resources', 'London', 150000.00);
INSERT INTO departments (dept_name, location, budget) VALUES ('Sales', 'Tokyo', 300000.00);

INSERT INTO employees (first_name, last_name, email, hire_date, dept_id, salary_grade, base_salary_factor) VALUES ('John', 'Doe', 'jdoe@example.com', '2022-01-15', 1, 5, 1.25);
INSERT INTO employees (first_name, last_name, email, hire_date, dept_id, salary_grade, base_salary_factor) VALUES ('Jane', 'Smith', 'jsmith@example.com', '2021-06-20', 1, 4, 1.10);
INSERT INTO employees (first_name, last_name, email, hire_date, dept_id, salary_grade, base_salary_factor) VALUES ('Robert', 'Brown', 'rbrown@example.com', '2023-03-10', 2, 3, 1.05);

INSERT INTO projects (project_name, start_date, end_date, status, total_allocated_hours, priority_level) VALUES ('Migration 2024', '2024-01-01', '2024-12-31', 'IN_PROGRESS', 2000, 1);
INSERT INTO projects (project_name, start_date, end_date, status, total_allocated_hours, priority_level) VALUES ('Cloud Infra', '2024-02-01', '2024-08-31', 'PLANNED', 1500, 2);

INSERT INTO project_tasks (project_id, assigned_to, task_title, description, deadline, estimated_hours, complexity_score) VALUES (1, 1, 'Database Schema', 'Design normalized tables', '2024-03-01 17:00:00+00', 40.0, 8);
INSERT INTO project_tasks (project_id, assigned_to, task_title, description, deadline, estimated_hours, complexity_score) VALUES (1, 2, 'Data Migration', 'Execute data transfer', '2024-04-01 17:00:00+00', 80.0, 9);

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO migration_admin;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(100);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE departments ADD COLUMN internal_code CHAR(10);
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN reviewer_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE employee_profiles ADD COLUMN years_of_experience INTEGER;
ALTER TABLE employee_profiles ADD COLUMN education_level VARCHAR(100);
ALTER TABLE departments ADD COLUMN head_of_department_id INTEGER;
ALTER TABLE projects ADD COLUMN manager_id INTEGER;

-- Ensure constraints and indexes are stable
CREATE INDEX idx_emp_email ON employees(email);
CREATE INDEX idx_project_status ON projects(status);
CREATE INDEX idx_task_deadline ON project_tasks(deadline);
CREATE INDEX idx_dept_location ON departments(location);
CREATE INDEX idx_project_members_emp ON project_members(emp_id);

-- Cleanup internal state
COMMIT;