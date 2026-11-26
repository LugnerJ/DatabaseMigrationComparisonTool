DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_performance;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS migration_user_a;
DROP USER IF EXISTS migration_user_b;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    is_active BOOLEAN DEFAULT TRUE,
    salary INTEGER,
    job_title VARCHAR(100)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    priority INTEGER
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    assigned_to INTEGER REFERENCES employees(employee_id),
    status VARCHAR(50),
    due_date DATE
);

CREATE TABLE employee_performance (
    performance_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    review_date DATE,
    rating INTEGER,
    comments TEXT
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    project_id INTEGER REFERENCES projects(project_id),
    role VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER migration_user_a WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER migration_user_b WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO migration_user_a;
GRANT SELECT, INSERT, UPDATE ON employees TO migration_user_a;
GRANT SELECT, INSERT, UPDATE ON projects TO migration_user_a;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO migration_user_a;
GRANT SELECT, INSERT, UPDATE ON employee_performance TO migration_user_a;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO migration_user_a;

GRANT SELECT ON departments TO migration_user_b;
GRANT SELECT ON employees TO migration_user_b;
GRANT SELECT ON projects TO migration_user_b;
GRANT SELECT ON project_tasks TO migration_user_b;
GRANT SELECT ON employee_performance TO migration_user_b;
GRANT SELECT ON project_assignments TO migration_user_b;

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE departments ADD COLUMN office_number INTEGER;
ALTER TABLE departments ADD COLUMN floor_level INTEGER;
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN;

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN address_line1 TEXT;
ALTER TABLE employees ADD COLUMN address_line2 TEXT;
ALTER TABLE employees ADD COLUMN city VARCHAR(100);
ALTER TABLE employees ADD COLUMN postal_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN country VARCHAR(100);

ALTER TABLE projects ADD COLUMN budget_allocated INTEGER;
ALTER TABLE projects ADD COLUMN sponsor_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN tech_stack TEXT;
ALTER TABLE projects ADD COLUMN repository_url TEXT;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN;

ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_blocked BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN blocker_reason TEXT;

ALTER TABLE employee_performance ADD COLUMN reviewer_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE employee_performance ADD COLUMN goal_alignment_score INTEGER;
ALTER TABLE employee_performance ADD COLUMN technical_skill_score INTEGER;
ALTER TABLE employee_performance ADD COLUMN soft_skill_score INTEGER;
ALTER TABLE employee_performance ADD COLUMN improvement_areas TEXT;

ALTER TABLE project_assignments ADD COLUMN allocation_percentage INTEGER;
ALTER TABLE project_assignments ADD COLUMN is_lead BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN start_assignment DATE;
ALTER TABLE project_assignments ADD COLUMN end_assignment DATE;
ALTER TABLE project_assignments ADD COLUMN notes TEXT;

INSERT INTO departments (name, budget, location, internal_code) VALUES ('Engineering', 500000, 'Building A', 'ENG-001');
INSERT INTO departments (name, budget, location, internal_code) VALUES ('HR', 100000, 'Building B', 'HR-001');
INSERT INTO departments (name, budget, location, internal_code) VALUES ('Sales', 300000, 'Building C', 'SAL-001');
INSERT INTO departments (name, budget, location, internal_code) VALUES ('Marketing', 200000, 'Building A', 'MKT-001');
INSERT INTO departments (name, budget, location, internal_code) VALUES ('IT Support', 150000, 'Building D', 'ITS-001');

INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary, job_title) VALUES ('John', 'Doe', 'john.doe@example.com', '2020-01-15', 1, 95000, 'Senior Engineer');
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary, job_title) VALUES ('Jane', 'Smith', 'jane.smith@example.com', '2019-05-20', 1, 105000, 'Lead Architect');
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary, job_title) VALUES ('Bob', 'Johnson', 'bob.j@example.com', '2021-03-10', 2, 70000, 'HR Manager');
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary, job_title) VALUES ('Alice', 'Williams', 'alice.w@example.com', '2022-07-01', 3, 85000, 'Sales Rep');
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary, job_title) VALUES ('Charlie', 'Brown', 'charlie.b@example.com', '2018-11-12', 4, 75000, 'Marketing Specialist');