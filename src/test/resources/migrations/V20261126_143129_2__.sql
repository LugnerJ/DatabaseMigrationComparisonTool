DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS project_logs;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS audit_trails;
DROP USER IF EXISTS report_user;
DROP USER IF EXISTS data_manager;

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE,
    salary INTEGER,
    status VARCHAR(20)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(150) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority INTEGER,
    manager_id INTEGER REFERENCES employees(emp_id)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(200),
    description TEXT,
    due_date TIMESTAMP,
    assigned_to INTEGER REFERENCES employees(emp_id),
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_milestones (
    milestone_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(150),
    target_date DATE,
    is_achieved BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_logs (
    log_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    entry_text TEXT,
    log_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role VARCHAR(50)
);

CREATE TABLE audit_trails (
    audit_id SERIAL PRIMARY KEY,
    table_name VARCHAR(50),
    action_type VARCHAR(10),
    performed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    user_name VARCHAR(50)
);

CREATE USER report_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON ALL TABLES IN SCHEMA public TO report_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO data_manager;

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'Building B', 250000.00);
INSERT INTO departments (name, location, budget) VALUES ('Human Resources', 'Building C', 150000.00);
INSERT INTO departments (name, location, budget) VALUES ('Sales', 'Building D', 300000.00);
INSERT INTO departments (name, location, budget) VALUES ('Support', 'Building E', 200000.00);

INSERT INTO employees (dept_id, first_name, last_name, email, hire_date, salary, status) VALUES (1, 'Alice', 'Smith', 'alice@company.com', '2020-01-15', 85000, 'Active');
INSERT INTO employees (dept_id, first_name, last_name, email, hire_date, salary, status) VALUES (1, 'Bob', 'Jones', 'bob@company.com', '2021-03-22', 78000, 'Active');
INSERT INTO employees (dept_id, first_name, last_name, email, hire_date, salary, status) VALUES (2, 'Charlie', 'Brown', 'charlie@company.com', '2019-11-05', 72000, 'Active');
INSERT INTO employees (dept_id, first_name, last_name, email, hire_date, salary, status) VALUES (3, 'Diana', 'Prince', 'diana@company.com', '2022-06-10', 65000, 'Active');

INSERT INTO projects (name, start_date, end_date, priority, manager_id) VALUES ('Cloud Migration', '2023-01-01', '2023-12-31', 1, 1);
INSERT INTO projects (name, start_date, end_date, priority, manager_id) VALUES ('Web Redesign', '2023-02-15', '2023-08-30', 2, 2);

INSERT INTO project_tasks (project_id, title, description, due_date, assigned_to, is_completed) VALUES (1, 'Setup AWS', 'Configure environment', '2023-03-01', 1, TRUE);
INSERT INTO project_tasks (project_id, title, description, due_date, assigned_to, is_completed) VALUES (1, 'Data Import', 'Transfer legacy data', '2023-04-01', 2, FALSE);

INSERT INTO project_milestones (project_id, title, target_date, is_achieved) VALUES (1, 'Phase 1 Complete', '2023-04-01', TRUE);
INSERT INTO project_milestones (project_id, title, target_date, is_achieved) VALUES (1, 'Phase 2 Complete', '2023-07-01', FALSE);

INSERT INTO project_assignments (project_id, emp_id, role) VALUES (1, 1, 'Project Lead');
INSERT INTO project_assignments (project_id, emp_id, role) VALUES (1, 2, 'Engineer');

INSERT INTO audit_trails (table_name, action_type, user_name) VALUES ('employees', 'INSERT', 'admin');
INSERT INTO audit_trails (table_name, action_type, user_name) VALUES ('projects', 'INSERT', 'admin');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN status VARCHAR(20);
ALTER TABLE departments ADD COLUMN description TEXT;
ALTER TABLE project_tasks ADD COLUMN priority_level INTEGER;
ALTER TABLE project_milestones ADD COLUMN note TEXT;
ALTER TABLE project_logs ADD COLUMN severity INTEGER;
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE audit_trails ADD COLUMN old_value TEXT;
ALTER TABLE employees ADD COLUMN office_room VARCHAR(10);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE departments ADD COLUMN manager_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_milestones ADD COLUMN status VARCHAR(15);
ALTER TABLE project_logs ADD COLUMN author_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE project_assignments ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE audit_trails ADD COLUMN new_value TEXT;
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN category VARCHAR(50);
ALTER TABLE project_milestones ADD COLUMN completion_percentage INTEGER;
ALTER TABLE project_logs ADD COLUMN category VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN hours_allocated INTEGER;
ALTER TABLE audit_trails ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE employees ADD COLUMN shift_type VARCHAR(20);
ALTER TABLE projects ADD COLUMN department_id INTEGER REFERENCES departments(dept_id);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_milestones ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_logs ADD COLUMN tags TEXT;
ALTER TABLE project_assignments ADD COLUMN access_level INTEGER;
ALTER TABLE audit_trails ADD COLUMN session_id VARCHAR(50)