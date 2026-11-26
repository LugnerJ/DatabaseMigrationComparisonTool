DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS intern_user;

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    established_date DATE,
    internal_code CHAR(10),
    is_active BOOLEAN DEFAULT TRUE,
    manager_name VARCHAR(100),
    office_floor INTEGER,
    department_head_email VARCHAR(255)
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary INTEGER,
    job_title VARCHAR(100),
    dept_id INTEGER REFERENCES departments(dept_id),
    ssn_last_four CHAR(4),
    phone_number VARCHAR(20),
    years_of_experience INTEGER,
    is_full_time BOOLEAN
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER,
    description TEXT,
    is_confidential BOOLEAN DEFAULT FALSE,
    project_lead_id INTEGER REFERENCES employees(emp_id),
    budget_allocated INTEGER,
    status VARCHAR(50)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    assigned_to_emp_id INTEGER REFERENCES employees(emp_id),
    deadline DATE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    is_completed BOOLEAN DEFAULT FALSE,
    task_complexity VARCHAR(20),
    notes TEXT
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_description VARCHAR(100),
    added_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_primary_contact BOOLEAN
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER intern_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO project_manager;

GRANT SELECT ON departments TO intern_user;
GRANT SELECT ON employees TO intern_user;
GRANT SELECT ON projects TO intern_user;
GRANT SELECT ON project_tasks TO intern_user;
GRANT SELECT ON project_members TO intern_user;

INSERT INTO departments (dept_name, location, budget, established_date, internal_code, is_active, manager_name, office_floor, department_head_email) VALUES ('Research', 'Building A', 500000.00, '2020-01-01', 'RES01', TRUE, 'Alice Smith', 1, 'alice@company.com');
INSERT INTO departments (dept_name, location, budget, established_date, internal_code, is_active, manager_name, office_floor, department_head_email) VALUES ('Development', 'Building B', 750000.00, '2019-05-15', 'DEV02', TRUE, 'Bob Jones', 2, 'bob@company.com');
INSERT INTO departments (dept_name, location, budget, established_date, internal_code, is_active, manager_name, office_floor, department_head_email) VALUES ('Marketing', 'Building C', 300000.00, '2021-03-10', 'MKT03', TRUE, 'Charlie Brown', 1, 'charlie@company.com');
INSERT INTO departments (dept_name, location, budget, established_date, internal_code, is_active, manager_name, office_floor, department_head_email) VALUES ('Finance', 'Building A', 900000.00, '2018-11-20', 'FIN04', TRUE, 'Diana Prince', 3, 'diana@company.com');
INSERT INTO departments (dept_name, location, budget, established_date, internal_code, is_active, manager_name, office_floor, department_head_email) VALUES ('Human Resources', 'Building C', 150000.00, '2022-02-28', 'HR05', TRUE, 'Edward Norton', 1, 'edward@company.com');

INSERT INTO employees (first_name, last_name, email, hire_date, salary, job_title, dept_id, ssn_last_four, phone_number, years_of_experience, is_full_time) VALUES ('John', 'Doe', 'john.doe@email.com', '2023-01-10', 85000, 'Lead Developer', 2, '1234', '555-0101', 5, TRUE);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, job_title, dept_id, ssn_last_four, phone_number, years_of_experience, is_full_time) VALUES ('Jane', 'Smith', 'jane.smith@email.com', '2022-06-15', 90000, 'Senior Researcher', 1, '5678', '555-0102', 7, TRUE);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, job_title, dept_id, ssn_last_four, phone_number, years_of_experience, is_full_time) VALUES ('Mike', 'Johnson', 'mike.j@email.com', '2023-08-01', 65000, 'Marketing Specialist', 3, '9012', '555-0103', 2, TRUE);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, job_title, dept_id, ssn_last_four, phone_number, years_of_experience, is_full_time) VALUES ('Sara', 'Connor', 'sara.c@email.com', '2021-02-14', 75000, 'Financial Analyst', 4, '3456', '555-0104', 4, TRUE);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, job_title, dept_id, ssn_last_four, phone_number, years_of_experience, is_full_time) VALUES ('Tom', 'Hanks', 'tom.h@email.com', '2020-09-30', 60000, 'HR Coordinator', 5, '7890', '555-0105', 3, TRUE);

INSERT INTO projects (project_name, start_date, end_date, priority_level, description, is_confidential, project_lead_id, budget_allocated, status) VALUES ('Project Alpha', '2024-01-01', '2024-12-31', 1, 'Main development phase', FALSE, 1, 100000, 'IN_PROGRESS');
INSERT INTO projects (project_name, start_date, end_date, priority_level, description, is_confidential, project_lead_id, budget_allocated, status) VALUES ('Project Beta', '2024-02-01', '2024-11-30', 2, 'Marketing outreach', TRUE, 3, 50000, 'PLANNED');
INSERT INTO projects (project_name, start_date, end_date, priority_level, description, is_confidential, project_lead_id, budget_allocated, status) VALUES ('Project Gamma', '2023-10-01', '2024-06-30', 3, 'Internal audit', FALSE, 4, 25000, 'COMPLETED');
INSERT INTO projects (project_name, start_date, end_date, priority_level, description, is_confidential, project_lead_id, budget_allocated, status) VALUES ('Project Delta', '2024-03-01', '2025-03-01', 1, 'Infrastructure update', TRUE, 2, 200000, 'IN_PROGRESS');
INSERT INTO projects (project_name, start_date, end_date, priority_level, description, is_confidential, project_lead_id, budget_allocated, status) VALUES ('Project Epsilon', '2024-04-01', '2024-08-01', 4, 'Compliance check', FALSE, 5, 15000, 'PLANNED');

INSERT INTO project_tasks (project_id, task_name, assigned_to_emp_id, deadline, estimated_hours, actual_hours, is_completed, task_complexity, notes) VALUES (1, 'Setup DB', 1, '2024-02-01', 40, 35, TRUE, 'High', 'Migration successful');
INSERT INTO project_tasks (project_id, task_name, assigned_to_emp_id, deadline, estimated_hours, actual_hours, is_completed, task_complexity, notes) VALUES (1, 'Design UI', 1, '2024-03-01', 80, 0, FALSE, 'Medium', 'Pending feedback');
INSERT INTO project_tasks (project_id, task_name, assigned_to_emp_id, deadline, estimated_hours, actual_hours, is_completed, task_complexity, notes) VALUES (2, 'Draft Content', 3, '2024-04-01', 20, 10, FALSE, 'Low', 'Ongoing');
INSERT INTO project_tasks (project_id, task_name, assigned_to_emp_id, deadline, estimated_hours, actual_hours, is_completed, task_complexity, notes) VALUES (3, 'Analyze logs', 4, '2024-05-01', 30, 30, TRUE, 'Medium', 'All clear');
INSERT INTO project_tasks (project_id, task_name, assigned_to_emp_id, deadline, estimated_hours, actual_hours, is_completed, task_complexity, notes) VALUES (4, 'Purchase Hardware', 2, '2024-06-01', 100, 20, FALSE, 'High', 'Waiting for shipping');

INSERT INTO project_members (project_id, emp_id, role_description, is_primary_contact) VALUES (1, 1, 'Developer', TRUE);
INSERT INTO project_members (project_id, emp_id, role_description, is_primary_contact) VALUES (1, 2, 'Consultant', FALSE);
INSERT INTO project_members (project_id, emp_id, role_description, is_primary_contact) VALUES (2, 3, 'Lead', TRUE);
INSERT INTO project_members (project_id, emp_id, role_description, is_primary_contact) VALUES (3, 4, 'Auditor', TRUE);
INSERT INTO project_members (project_id, emp_id, role_description, is_primary_contact) VALUES (4, 5, 'Support', FALSE);

ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 0;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'PLANNED';
ALTER TABLE project_tasks ALTER COLUMN is_completed SET DEFAULT FALSE;
ALTER TABLE departments ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE project_members ALTER COLUMN is_primary_contact SET DEFAULT FALSE;

CREATE INDEX idx_emp_dept ON employees(dept_id);
CREATE INDEX idx_task_emp ON project_tasks(assigned_to_emp_id);
CREATE INDEX idx_proj_lead ON projects(project_lead_id);
CREATE INDEX idx_member_proj ON project_members(project_id);
CREATE INDEX idx_member_emp ON project_members(emp_id);
CREATE INDEX idx_dept_name ON departments(dept_name);
CREATE INDEX idx_proj_name ON projects(project_name);
CREATE INDEX idx_task_proj ON project_tasks(project_id);
CREATE INDEX idx_emp_email ON employees(email);
CREATE INDEX idx_proj_status ON projects(status);