DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_performance;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS projects;
DROP USER IF EXISTS junior_dev;
DROP USER IF EXISTS senior_manager;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    manager_name VARCHAR(255),
    cost_center VARCHAR(50),
    headcount_limit INTEGER
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER,
    status VARCHAR(50),
    lead_engineer VARCHAR(255),
    budget_allocated NUMERIC(15, 2),
    description TEXT,
    client_name VARCHAR(255),
    region_code VARCHAR(10),
    is_internal BOOLEAN DEFAULT FALSE
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    job_title VARCHAR(100),
    employment_type VARCHAR(50),
    reports_to INTEGER,
    office_room VARCHAR(20),
    phone_number VARCHAR(30),
    is_remote BOOLEAN,
    skills TEXT[]
);

CREATE TABLE employee_performance (
    performance_id INTEGER PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    review_date DATE,
    score INTEGER,
    reviewer_id INTEGER,
    comments TEXT,
    development_plan TEXT,
    bonus_eligible BOOLEAN,
    peer_review_score NUMERIC(3, 2),
    manager_review_score NUMERIC(3, 2),
    final_rating VARCHAR(10)
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_assigned VARCHAR(100),
    hours_per_week INTEGER,
    start_date DATE,
    end_date DATE,
    is_lead BOOLEAN DEFAULT FALSE,
    efficiency_ratio NUMERIC(5, 4),
    notes TEXT
);

CREATE USER junior_dev WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER senior_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON departments TO junior_dev;
GRANT SELECT ON projects TO junior_dev;
GRANT SELECT ON employees TO junior_dev;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO junior_dev;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO senior_manager;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN personal_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN entry_level VARCHAR(50);
ALTER TABLE employees ADD COLUMN office_address VARCHAR(255);
ALTER TABLE projects ADD COLUMN project_manager_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE projects ADD COLUMN technical_stack TEXT;
ALTER TABLE projects ADD COLUMN version_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;

INSERT INTO departments (department_id, name, location, budget, headcount_limit) VALUES (1, 'Engineering', 'Building A', 5000000.00, 50);
INSERT INTO departments (department_id, name, location, budget, headcount_limit) VALUES (2, 'Marketing', 'Building B', 2000000.00, 20);
INSERT INTO departments (department_id, name, location, budget, headcount_limit) VALUES (3, 'HR', 'Building C', 1000000.00, 10);

INSERT INTO projects (project_id, project_name, status, budget_allocated) VALUES (101, 'Alpha', 'Active', 100000.00);
INSERT INTO projects (project_id, project_name, status, budget_allocated) VALUES (102, 'Beta', 'Planning', 250000.00);
INSERT INTO projects (project_id, project_name, status, budget_allocated) VALUES (103, 'Gamma', 'Completed', 50000.00);

INSERT INTO employees (employee_id, department_id, first_name, last_name, email, salary) VALUES (1, 1, 'John', 'Doe', 'john.doe@corp.com', 95000.00);
INSERT INTO employees (employee_id, department_id, first_name, last_name, email, salary) VALUES (2, 1, 'Jane', 'Smith', 'jane.smith@corp.com', 105000.00);
INSERT INTO employees (employee_id, department_id, first_name, last_name, email, salary) VALUES (3, 2, 'Alice', 'Brown', 'alice.brown@corp.com', 85000.00);

INSERT INTO employee_performance (performance_id, employee_id, review_date, score, final_rating) VALUES (1, 1, '2023-01-15', 90, 'A');
INSERT INTO employee_performance (performance_id, employee_id, review_date, score, final_rating) VALUES (2, 2, '2023-01-15', 95, 'A+');
INSERT INTO employee_performance (performance_id, employee_id, review_date, score, final_rating) VALUES (3, 3, '2023-02-01', 85, 'B');

INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_assigned, hours_per_week) VALUES (1, 101, 1, 'Lead', 40);
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_assigned, hours_per_week) VALUES (2, 101, 2, 'Dev', 30);
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_assigned, hours_per_week) VALUES (3, 102, 3, 'Analyst', 20);

ALTER TABLE employees ALTER COLUMN office_room TYPE VARCHAR(50);
ALTER TABLE employees ALTER COLUMN job_title TYPE VARCHAR(255);
ALTER TABLE departments ALTER COLUMN manager_name TYPE VARCHAR(500);
ALTER TABLE projects ALTER COLUMN project_name TYPE VARCHAR(500);
ALTER TABLE employee_performance ALTER COLUMN final_rating TYPE VARCHAR(20);
ALTER TABLE project_assignments ALTER COLUMN role_assigned TYPE VARCHAR(255);
ALTER TABLE projects ALTER COLUMN status TYPE VARCHAR(100);
ALTER TABLE employees ALTER COLUMN employment_type TYPE VARCHAR(100);
ALTER TABLE departments ALTER COLUMN location TYPE VARCHAR(500);
ALTER TABLE projects ALTER COLUMN client_name TYPE VARCHAR(500);