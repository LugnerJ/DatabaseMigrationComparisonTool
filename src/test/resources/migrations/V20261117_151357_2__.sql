DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS reporting_user;
DROP USER IF EXISTS project_manager;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location_code VARCHAR(10),
    budget_allocation NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    manager_email VARCHAR(255),
    is_active BOOLEAN DEFAULT TRUE,
    cost_center_id INTEGER
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE,
    salary_grade INTEGER,
    status_code VARCHAR(5) DEFAULT 'A',
    emergency_contact_name VARCHAR(255),
    emergency_contact_phone VARCHAR(50),
    years_of_service INTEGER DEFAULT 0
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    project_code VARCHAR(50) UNIQUE NOT NULL,
    title VARCHAR(500),
    description TEXT,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER DEFAULT 1,
    lead_employee_id INTEGER REFERENCES employees(id),
    is_internal BOOLEAN DEFAULT FALSE,
    estimated_hours NUMERIC(10, 2),
    actual_hours NUMERIC(10, 2) DEFAULT 0.0,
    status VARCHAR(50)
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name VARCHAR(500) NOT NULL,
    assigned_to INTEGER REFERENCES employees(id),
    due_date TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE,
    completion_percentage INTEGER DEFAULT 0,
    difficulty_rating INTEGER,
    notes TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    author_id INTEGER REFERENCES employees(id),
    comment_text TEXT,
    sentiment_score NUMERIC(3, 2),
    is_public BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_name VARCHAR(100),
    assignment_start_date DATE,
    assignment_end_date DATE,
    weekly_capacity_percentage INTEGER DEFAULT 100,
    is_primary_assignment BOOLEAN DEFAULT TRUE
);

CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON ALL TABLES IN SCHEMA public TO reporting_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO project_manager;

INSERT INTO departments (name, location_code, budget_allocation) VALUES ('Engineering', 'ENG-01', 5000000.00);
INSERT INTO departments (name, location_code, budget_allocation) VALUES ('Marketing', 'MKT-01', 2000000.00);
INSERT INTO departments (name, location_code, budget_allocation) VALUES ('Human Resources', 'HR-01', 1000000.00);
INSERT INTO departments (name, location_code, budget_allocation) VALUES ('Finance', 'FIN-01', 1500000.00);
INSERT INTO departments (name, location_code, budget_allocation) VALUES ('Operations', 'OPS-01', 3000000.00);

INSERT INTO employees (first_name, last_name, email, department_id, salary_grade) VALUES ('Alice', 'Smith', 'alice@company.com', 1, 5);
INSERT INTO employees (first_name, last_name, email, department_id, salary_grade) VALUES ('Bob', 'Jones', 'bob@company.com', 1, 4);
INSERT INTO employees (first_name, last_name, email, department_id, salary_grade) VALUES ('Charlie', 'Brown', 'charlie@company.com', 2, 3);
INSERT INTO employees (first_name, last_name, email, department_id, salary_grade) VALUES ('David', 'Wilson', 'david@company.com', 2, 4);
INSERT INTO employees (first_name, last_name, email, department_id, salary_grade) VALUES ('Eve', 'Davis', 'eve@company.com', 3, 2);

INSERT INTO projects (project_code, title, start_date, priority_level) VALUES ('P001', 'Cloud Migration', '2023-01-01', 1);
INSERT INTO projects (project_code, title, start_date, priority_level) VALUES ('P002', 'Mobile App', '2023-02-01', 2);
INSERT INTO projects (project_code, title, start_date, priority_level) VALUES ('P003', 'Database Optimization', '2023-03-01', 3);
INSERT INTO projects (project_code, title, start_date, priority_level) VALUES ('P004', 'Employee Portal', '2023-04-01', 1);
INSERT INTO projects (project_code, title, start_date, priority_level) VALUES ('P005', 'Network Upgrade', '2023-05-01', 2);

INSERT INTO tasks (project_id, task_name, assigned_to, due_date) VALUES (1, 'Schema Design', 1, '2023-06-01 12:00:00+00');
INSERT INTO tasks (project_id, task_name, assigned_to, due_date) VALUES (1, 'Data Migration', 2, '2023-07-01 12:00:00+00');
INSERT INTO tasks (project_id, task_name, assigned_to, due_date) VALUES (2, 'UI Prototyping', 3, '2023-08-01 12:00:00+00');
INSERT INTO tasks (project_id, task_name, assigned_to, due_date) VALUES (2, 'Backend Setup', 4, '2023-09-01 12:00:00+00');
INSERT INTO tasks (project_id, task_name, assigned_to, due_date) VALUES (3, 'Performance Tuning', 1, '2023-10-01 12:00:00+00');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN nickname VARCHAR(50);
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(20);
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE employees ADD COLUMN home_address VARCHAR(500);
ALTER TABLE employees ADD COLUMN city VARCHAR(100);
ALTER TABLE employees ADD COLUMN postal_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN personal_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE projects ADD COLUMN project_manager_id INTEGER;
ALTER TABLE projects ADD COLUMN business_unit VARCHAR(100);
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN complexity_score INTEGER;
ALTER TABLE projects ADD COLUMN technology_stack VARCHAR(500);
ALTER TABLE projects ADD COLUMN deployment_environment VARCHAR(50);
ALTER TABLE projects ADD COLUMN documentation_url VARCHAR(1024);
ALTER TABLE tasks ADD COLUMN blocker_task_id INTEGER;
ALTER TABLE tasks ADD COLUMN resolution_code VARCHAR(10);
ALTER TABLE tasks ADD COLUMN reviewer_id INTEGER;
ALTER TABLE tasks ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE tasks ADD COLUMN effort_estimate_days INTEGER;
ALTER TABLE tasks ADD COLUMN actual_effort_days INTEGER;
ALTER TABLE tasks ADD COLUMN phase_id INTEGER;
ALTER TABLE tasks ADD COLUMN quality_assurance_passed BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE tasks ADD COLUMN feature_flag_key VARCHAR(100);