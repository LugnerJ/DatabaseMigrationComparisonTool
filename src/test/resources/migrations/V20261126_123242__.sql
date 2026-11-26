DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    dept_code VARCHAR(10) UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    office_location VARCHAR(255),
    budget NUMERIC(15, 2),
    manager_id INTEGER
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary INTEGER,
    dept_id INTEGER REFERENCES departments(dept_id),
    job_title VARCHAR(100),
    is_full_time BOOLEAN DEFAULT TRUE,
    emergency_contact VARCHAR(255),
    home_address TEXT,
    date_of_birth DATE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned',
    priority INTEGER DEFAULT 1,
    dept_id INTEGER REFERENCES departments(dept_id),
    project_lead INTEGER REFERENCES employees(emp_id),
    description TEXT,
    estimated_cost INTEGER,
    actual_cost INTEGER,
    is_confidential BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_in_project VARCHAR(100),
    assigned_date DATE DEFAULT CURRENT_DATE,
    hourly_rate INTEGER,
    is_lead BOOLEAN DEFAULT FALSE,
    UNIQUE(project_id, emp_id)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date DATE,
    completed BOOLEAN DEFAULT FALSE,
    difficulty_level INTEGER,
    hours_estimated INTEGER,
    hours_spent INTEGER,
    notes TEXT,
    category VARCHAR(50),
    completion_percentage INTEGER
);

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

INSERT INTO departments (dept_name, dept_code, office_location, budget) VALUES ('Engineering', 'ENG', 'Building A', 500000);
INSERT INTO departments (dept_name, dept_code, office_location, budget) VALUES ('Marketing', 'MKT', 'Building B', 250000);

INSERT INTO employees (first_name, last_name, email, hire_date, salary, dept_id, job_title) 
VALUES ('Alice', 'Smith', 'alice.smith@corp.com', '2022-01-15', 95000, 1, 'Senior Engineer');
INSERT INTO employees (first_name, last_name, email, hire_date, salary, dept_id, job_title) 
VALUES ('Bob', 'Jones', 'bob.jones@corp.com', '2021-03-10', 85000, 1, 'Software Developer');

INSERT INTO projects (project_name, start_date, status, priority, dept_id, project_lead) 
VALUES ('Cloud Migration', '2023-06-01', 'active', 2, 1, 1);

INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, completed, hours_estimated) 
VALUES (1, 'Database Schema Design', 1, '2023-07-01', FALSE, 40);

INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, completed, hours_estimated) 
VALUES (1, 'API Documentation', 2, '2023-07-15', FALSE, 20);

INSERT INTO project_members (project_id, emp_id, role_in_project, hourly_rate) VALUES (1, 1, 'Architect', 100);
INSERT INTO project_members (project_id, emp_id, role_in_project, hourly_rate) VALUES (1, 2, 'Developer', 80);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN personal_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN tag_list TEXT;
ALTER TABLE projects ADD COLUMN internal_review_required BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN priority_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE departments ADD COLUMN mission_statement TEXT;
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE departments ADD COLUMN foundation_year INTEGER;
ALTER TABLE departments ADD COLUMN head_office_email VARCHAR(255);

COMMIT;