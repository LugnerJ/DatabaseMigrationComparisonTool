DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_details;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget_allocation NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee_details (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    salary_grade INTEGER,
    hire_date DATE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_title VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    department_id INTEGER REFERENCES departments(dept_id)
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    priority_level INTEGER,
    estimated_hours NUMERIC(10, 2),
    actual_hours NUMERIC(10, 2)
);

CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employee_details(emp_id),
    role_title VARCHAR(100),
    assignment_date DATE
);

CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employee_details TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO manager_user;

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employee_details TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;
GRANT SELECT ON project_members TO analyst_user;

INSERT INTO departments (dept_id, dept_name, office_location, budget_allocation) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_id, dept_name, office_location, budget_allocation) VALUES (2, 'Marketing', 'Building B', 250000.00);
INSERT INTO departments (dept_id, dept_name, office_location, budget_allocation) VALUES (3, 'HR', 'Building C', 100000.00);

INSERT INTO employee_details (emp_id, first_name, last_name, email, dept_id, salary_grade, hire_date) VALUES (101, 'Alice', 'Smith', 'alice@company.com', 1, 5, '2020-01-15');
INSERT INTO employee_details (emp_id, first_name, last_name, email, dept_id, salary_grade, hire_date) VALUES (102, 'Bob', 'Jones', 'bob@company.com', 1, 4, '2021-03-22');
INSERT INTO employee_details (emp_id, first_name, last_name, email, dept_id, salary_grade, hire_date) VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', 2, 3, '2019-11-05');

INSERT INTO projects (project_id, project_title, start_date, end_date, status, department_id) VALUES (5001, 'Cloud Migration', '2023-01-01', '2023-12-31', 'Active', 1);
INSERT INTO projects (project_id, project_title, start_date, end_date, status, department_id) VALUES (5002, 'Q4 Campaign', '2023-09-01', '2023-12-01', 'Planning', 2);

INSERT INTO project_tasks (task_id, project_id, task_description, priority_level, estimated_hours, actual_hours) VALUES (9001, 5001, 'Database setup', 1, 40.00, 35.50);
INSERT INTO project_tasks (task_id, project_id, task_description, priority_level, estimated_hours, actual_hours) VALUES (9002, 5001, 'API Development', 2, 120.00, 110.00);
INSERT INTO project_tasks (task_id, project_id, task_description, priority_level, estimated_hours, actual_hours) VALUES (9003, 5002, 'Ad Creative Design', 3, 20.00, 22.00);

INSERT INTO project_members (member_id, project_id, employee_id, role_title, assignment_date) VALUES (1, 5001, 101, 'Lead Architect', '2023-01-05');
INSERT INTO project_members (member_id, project_id, employee_id, role_title, assignment_date) VALUES (2, 5001, 102, 'Backend Developer', '2023-01-10');
INSERT INTO project_members (member_id, project_id, employee_id, role_title, assignment_date) VALUES (3, 5002, 103, 'Marketing Lead', '2023-09-02');

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE employee_details ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN project_manager_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_completed BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN hours_allocated NUMERIC(10, 2);

COMMENT ON TABLE departments IS 'Organizational divisions';
COMMENT ON TABLE employee_details IS 'Detailed staff records';
COMMENT ON TABLE projects IS 'Active and historical projects';
COMMENT ON TABLE project_tasks IS 'Granular tasks per project';
COMMENT ON TABLE project_members IS 'Staff assignment log';

UPDATE departments SET internal_code = 'ENG-01' WHERE dept_id = 1;
UPDATE departments SET internal_code = 'MKT-02' WHERE dept_id = 2;
UPDATE departments SET internal_code = 'HR-03' WHERE dept_id = 3;

UPDATE employee_details SET phone_number = '555-0101' WHERE emp_id = 101;
UPDATE employee_details SET phone_number = '555-0102' WHERE emp_id = 102;
UPDATE employee_details SET phone_number = '555-0103' WHERE emp_id = 103;

UPDATE projects SET project_manager_id = 101 WHERE project_id = 5001;
UPDATE projects SET project_manager_id = 103 WHERE project_id = 5002;

UPDATE project_tasks SET is_completed = TRUE WHERE actual_hours IS NOT NULL AND task_id < 9003;

UPDATE project_members SET hours_allocated = 500.00 WHERE role_title = 'Lead Architect';
UPDATE project_members SET hours_allocated = 400.00 WHERE role_title = 'Backend Developer';
UPDATE project_members SET hours_allocated = 100.00 WHERE role_title = 'Marketing Lead';

CREATE TABLE audit_log (
    log_id SERIAL PRIMARY KEY,
    entity_name VARCHAR(50),
    action_type VARCHAR(20),
    timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO audit_log (entity_name, action_type) VALUES ('departments', 'CREATE');
INSERT INTO audit_log (entity_name, action_type) VALUES ('employee_details', 'CREATE');
INSERT INTO audit_log (entity_name, action_type) VALUES ('projects', 'CREATE');
INSERT INTO audit_log (entity_name, action_type) VALUES ('project_tasks', 'CREATE');
INSERT INTO audit_log (entity_name, action_type) VALUES ('project_members', 'CREATE');
INSERT INTO audit_log (entity_name, action_type) VALUES ('audit_log', 'CREATE');

CREATE TABLE system_config (
    config_key VARCHAR(50) PRIMARY KEY,
    config_value VARCHAR(255)
);

INSERT INTO system_config VALUES ('version', '1.0.0');
INSERT INTO system_config VALUES ('environment', 'production');
INSERT INTO system_config VALUES ('maintenance_mode', 'false');