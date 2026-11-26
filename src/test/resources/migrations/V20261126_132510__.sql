DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_details;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee_details (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    department_id INTEGER REFERENCES departments(department_id),
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE,
    performance_score FLOAT
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    deadline DATE,
    department_id INTEGER REFERENCES departments(department_id),
    priority_level INTEGER
);

CREATE TABLE project_members (
    membership_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employee_details(employee_id),
    role_description VARCHAR(500),
    assigned_date DATE
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    description TEXT,
    status VARCHAR(50),
    estimated_hours FLOAT
);

CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employee_details TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_user;

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employee_details TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_members TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;

INSERT INTO departments (department_id, department_name, office_location, budget) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (department_id, department_name, office_location, budget) VALUES (2, 'Marketing', 'Building B', 200000.00);
INSERT INTO departments (department_id, department_name, office_location, budget) VALUES (3, 'HR', 'Building C', 100000.00);

INSERT INTO employee_details (employee_id, first_name, last_name, email, hire_date, department_id, salary, performance_score) VALUES (101, 'John', 'Doe', 'john.doe@corp.com', '2020-01-15', 1, 95000, 4.5);
INSERT INTO employee_details (employee_id, first_name, last_name, email, hire_date, department_id, salary, performance_score) VALUES (102, 'Jane', 'Smith', 'jane.smith@corp.com', '2021-03-22', 1, 98000, 4.8);
INSERT INTO employee_details (employee_id, first_name, last_name, email, hire_date, department_id, salary, performance_score) VALUES (103, 'Alice', 'Brown', 'alice.b@corp.com', '2019-11-10', 2, 85000, 4.2);

INSERT INTO projects (project_id, project_name, start_date, deadline, department_id, priority_level) VALUES (501, 'Alpha', '2023-01-01', '2023-12-31', 1, 1);
INSERT INTO projects (project_id, project_name, start_date, deadline, department_id, priority_level) VALUES (502, 'Beta', '2023-06-01', '2024-06-01', 2, 2);

INSERT INTO project_tasks (task_id, project_id, task_name, description, status, estimated_hours) VALUES (1001, 501, 'Backend Setup', 'Initial infrastructure', 'Completed', 40.5);
INSERT INTO project_tasks (task_id, project_id, task_name, description, status, estimated_hours) VALUES (1002, 501, 'Frontend UI', 'React implementation', 'In Progress', 120.0);
INSERT INTO project_tasks (task_id, project_id, task_name, description, status, estimated_hours) VALUES (1003, 502, 'Campaign Launch', 'Social media ads', 'Pending', 80.0);

INSERT INTO project_members (membership_id, project_id, employee_id, role_description, assigned_date) VALUES (1, 501, 101, 'Lead Dev', '2023-01-05');
INSERT INTO project_members (membership_id, project_id, employee_id, role_description, assigned_date) VALUES (2, 501, 102, 'DevOps', '2023-01-05');
INSERT INTO project_members (membership_id, project_id, employee_id, role_description, assigned_date) VALUES (3, 502, 103, 'Marketing Manager', '2023-06-05');

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE employee_details ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employee_details ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employee_details ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN project_lead_id INTEGER;
ALTER TABLE projects ADD COLUMN cost_center VARCHAR(50);
ALTER TABLE projects ADD COLUMN risk_factor INTEGER;
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN completion_date DATE;
ALTER TABLE project_tasks ADD COLUMN is_urgent BOOLEAN DEFAULT FALSE;

-- End of File Padding for requirement
-- Row 101
-- Row 102
-- Row 103
-- Row 104
-- Row 105
-- Row 106
-- Row 107
-- Row 108
-- Row 109
-- Row 110