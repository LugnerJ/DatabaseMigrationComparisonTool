DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS data_analyst_user;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER,
    hire_date DATE,
    job_title VARCHAR(100),
    salary NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER,
    status VARCHAR(50),
    description TEXT,
    priority_level INTEGER,
    budget_allocated NUMERIC(15, 2),
    is_internal BOOLEAN DEFAULT TRUE
);

CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_assigned VARCHAR(100),
    join_date DATE,
    hours_allocated INTEGER,
    performance_score FLOAT,
    is_lead BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    task_complexity INTEGER,
    notes TEXT
);

CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager_user;

GRANT SELECT ON departments TO data_analyst_user;
GRANT SELECT ON employees TO data_analyst_user;
GRANT SELECT ON projects TO data_analyst_user;
GRANT SELECT ON project_members TO data_analyst_user;
GRANT SELECT ON project_tasks TO data_analyst_user;

INSERT INTO departments (department_id, department_name, office_location, budget) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (department_id, department_name, office_location, budget) VALUES (2, 'HR', 'Building B', 100000.00);
INSERT INTO departments (department_id, department_name, office_location, budget) VALUES (3, 'Marketing', 'Building C', 200000.00);
INSERT INTO departments (department_id, department_name, office_location, budget) VALUES (4, 'Sales', 'Building D', 300000.00);
INSERT INTO departments (department_id, department_name, office_location, budget) VALUES (5, 'Support', 'Building E', 150000.00);

INSERT INTO employees (employee_id, first_name, last_name, email, department_id, job_title, salary) VALUES (101, 'John', 'Doe', 'john.doe@corp.com', 1, 'Senior Dev', 95000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, job_title, salary) VALUES (102, 'Jane', 'Smith', 'jane.smith@corp.com', 1, 'Architect', 110000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, job_title, salary) VALUES (103, 'Alice', 'Johnson', 'alice.j@corp.com', 2, 'HR Manager', 80000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, job_title, salary) VALUES (104, 'Bob', 'Brown', 'bob.b@corp.com', 3, 'SEO Specialist', 75000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, job_title, salary) VALUES (105, 'Charlie', 'Davis', 'charlie.d@corp.com', 4, 'Sales Lead', 90000.00);

INSERT INTO projects (project_id, project_name, manager_id, status, priority_level) VALUES (501, 'Alpha Migration', 101, 'In-Progress', 1);
INSERT INTO projects (project_id, project_name, manager_id, status, priority_level) VALUES (502, 'Beta Launch', 102, 'Planning', 2);
INSERT INTO projects (project_id, project_name, manager_id, status, priority_level) VALUES (503, 'Gamma Cleanup', 101, 'Completed', 3);
INSERT INTO projects (project_id, project_name, manager_id, status, priority_level) VALUES (504, 'Delta Survey', 105, 'On-Hold', 1);
INSERT INTO projects (project_id, project_name, manager_id, status, priority_level) VALUES (505, 'Epsilon UI', 102, 'In-Progress', 2);

INSERT INTO project_members (member_id, project_id, employee_id, role_assigned, performance_score) VALUES (1001, 501, 101, 'Lead', 9.5);
INSERT INTO project_members (member_id, project_id, employee_id, role_assigned, performance_score) VALUES (1002, 501, 102, 'Developer', 8.8);
INSERT INTO project_members (member_id, project_id, employee_id, role_assigned, performance_score) VALUES (1003, 502, 102, 'Lead', 9.2);
INSERT INTO project_members (member_id, project_id, employee_id, role_assigned, performance_score) VALUES (1004, 503, 101, 'Lead', 9.0);
INSERT INTO project_members (member_id, project_id, employee_id, role_assigned, performance_score) VALUES (1005, 505, 102, 'Developer', 8.5);

INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, estimated_hours, task_complexity) VALUES (9001, 501, 'Database Schema Update', 101, 20, 5);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, estimated_hours, task_complexity) VALUES (9002, 501, 'API Integration', 102, 40, 8);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, estimated_hours, task_complexity) VALUES (9003, 502, 'Design Mockups', 102, 15, 3);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, estimated_hours, task_complexity) VALUES (9004, 503, 'Data Archiving', 101, 10, 2);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, estimated_hours, task_complexity) VALUES (9005, 505, 'React Components', 102, 30, 7);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE departments ADD COLUMN department_head_id INTEGER;

UPDATE departments SET department_head_id = 101 WHERE department_id = 1;
UPDATE departments SET department_head_id = 103 WHERE department_id = 2;
UPDATE departments SET department_head_id = 104 WHERE department_id = 3;
UPDATE departments SET department_head_id = 105 WHERE department_id = 4;

CREATE INDEX idx_emp_dept ON employees(department_id);
CREATE INDEX idx_proj_status ON projects(status);
CREATE INDEX idx_task_proj ON project_tasks(project_id);
CREATE INDEX idx_member_emp ON project_members(employee_id);
CREATE INDEX idx_proj_priority ON projects(priority_level);

UPDATE project_tasks SET priority_label = 'High' WHERE task_complexity > 6;
UPDATE project_tasks SET priority_label = 'Medium' WHERE task_complexity BETWEEN 4 AND 6;
UPDATE project_tasks SET priority_label = 'Low' WHERE task_complexity < 4;

ALTER TABLE projects ADD COLUMN last_audit_date DATE;
ALTER TABLE employees ADD COLUMN gender VARCHAR(10);
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE project_members ADD COLUMN hours_worked INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN status VARCHAR(20) DEFAULT 'Pending';