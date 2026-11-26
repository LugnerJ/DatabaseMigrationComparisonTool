DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS audit_logs;
DROP USER IF EXISTS application_user;
DROP USER IF EXISTS read_only_user;

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    dept_code VARCHAR(10) UNIQUE NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    manager_id INTEGER,
    office_location VARCHAR(200),
    department_head VARCHAR(100),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary NUMERIC(12, 2),
    dept_id INTEGER REFERENCES departments(dept_id),
    job_title VARCHAR(100),
    phone_number VARCHAR(20),
    address_line_1 VARCHAR(255),
    city VARCHAR(100),
    postal_code VARCHAR(20),
    date_of_birth DATE,
    emergency_contact_name VARCHAR(100),
    emergency_contact_phone VARCHAR(20)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(150) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority_level INTEGER,
    assigned_dept_id INTEGER REFERENCES departments(dept_id),
    project_manager_id INTEGER REFERENCES employees(emp_id),
    description TEXT,
    budget_allocated NUMERIC(15, 2),
    is_internal BOOLEAN DEFAULT FALSE,
    completion_percentage INTEGER
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(200) NOT NULL,
    assigned_to_emp_id INTEGER REFERENCES employees(emp_id),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    task_priority VARCHAR(20),
    complexity_score INTEGER,
    notes TEXT,
    created_by VARCHAR(50)
);

CREATE TABLE project_milestones (
    milestone_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    milestone_name VARCHAR(150) NOT NULL,
    target_date DATE,
    is_achieved BOOLEAN DEFAULT FALSE,
    achievement_date DATE,
    phase_description TEXT,
    approver_id INTEGER REFERENCES employees(emp_id)
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_name VARCHAR(100),
    assigned_on DATE DEFAULT CURRENT_DATE,
    end_date DATE,
    is_primary_assignment BOOLEAN DEFAULT TRUE
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    log_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    user_name VARCHAR(100),
    action_type VARCHAR(50),
    table_name VARCHAR(100),
    record_id INTEGER,
    old_value TEXT,
    new_value TEXT,
    ip_address VARCHAR(45),
    application_name VARCHAR(100)
);

CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER read_only_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO application_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO read_only_user;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE employees ADD COLUMN bank_account_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP WITH TIME ZONE;
ALTER TABLE employees ADD COLUMN login_attempts INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN is_account_locked BOOLEAN DEFAULT FALSE;

ALTER TABLE projects ADD COLUMN version_tag VARCHAR(20);
ALTER TABLE projects ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE projects ADD COLUMN documentation_url VARCHAR(500);

ALTER TABLE departments ADD COLUMN regional_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(100);
ALTER TABLE departments ADD COLUMN operating_hours VARCHAR(100);

INSERT INTO departments (dept_name, dept_code, budget) VALUES ('Engineering', 'ENG', 1000000.00);
INSERT INTO departments (dept_name, dept_code, budget) VALUES ('Human Resources', 'HR', 500000.00);
INSERT INTO departments (dept_name, dept_code, budget) VALUES ('Marketing', 'MKT', 750000.00);
INSERT INTO departments (dept_name, dept_code, budget) VALUES ('Finance', 'FIN', 600000.00);
INSERT INTO departments (dept_name, dept_code, budget) VALUES ('Sales', 'SAL', 1200000.00);

INSERT INTO employees (first_name, last_name, email, hire_date, dept_id, job_title) VALUES ('John', 'Doe', 'jdoe@company.com', '2020-01-15', 1, 'Senior Engineer');
INSERT INTO employees (first_name, last_name, email, hire_date, dept_id, job_title) VALUES ('Jane', 'Smith', 'jsmith@company.com', '2019-05-20', 2, 'HR Manager');
INSERT INTO employees (first_name, last_name, email, hire_date, dept_id, job_title) VALUES ('Bob', 'Johnson', 'bjohnson@company.com', '2021-03-10', 1, 'Junior Developer');
INSERT INTO employees (first_name, last_name, email, hire_date, dept_id, job_title) VALUES ('Alice', 'Williams', 'awilliams@company.com', '2018-11-02', 3, 'Marketing Director');
INSERT INTO employees (first_name, last_name, email, hire_date, dept_id, job_title) VALUES ('Charlie', 'Brown', 'cbrown@company.com', '2022-07-22', 4, 'Financial Analyst');

INSERT INTO projects (project_name, status, budget_allocated) VALUES ('Cloud Migration', 'IN_PROGRESS', 250000.00);
INSERT INTO projects (project_name, status, budget_allocated) VALUES ('Employee Portal', 'PLANNED', 100000.00);
INSERT INTO projects (project_name, status, budget_allocated) VALUES ('Global Marketing Campaign', 'ACTIVE', 500000.00);

INSERT INTO project_tasks (project_id, task_name, assigned_to_emp_id, estimated_hours) VALUES (1, 'AWS Environment Setup', 1, 40);
INSERT INTO project_tasks (project_id, task_name, assigned_to_emp_id, estimated_hours) VALUES (1, 'Database Migration', 3, 80);
INSERT INTO project_tasks (project_id, task_name, assigned_to_emp_id, estimated_hours) VALUES (2, 'Design UX Prototypes', 4, 120);

INSERT INTO audit_logs (user_name, action_type, table_name) VALUES ('admin', 'INSERT', 'departments');
INSERT INTO audit_logs (user_name, action_type, table_name) VALUES ('admin', 'INSERT', 'employees');
INSERT INTO audit_logs (user_name, action_type, table_name) VALUES ('admin', 'INSERT', 'projects');
INSERT INTO audit_logs (user_name, action_type, table_name) VALUES ('admin', 'INSERT', 'project_tasks');
INSERT INTO audit_logs (user_name, action_type, table_name) VALUES ('admin', 'INSERT', 'project_milestones');
INSERT INTO audit_logs (user_name, action_type, table_name) VALUES ('admin', 'INSERT', 'project_assignments');