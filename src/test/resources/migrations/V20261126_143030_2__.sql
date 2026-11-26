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
    location_code VARCHAR(10),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE,
    salary INTEGER,
    job_title VARCHAR(100)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER,
    manager_id INTEGER REFERENCES employees(employee_id)
);

CREATE TABLE project_members (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_name VARCHAR(100),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255),
    details TEXT,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    status VARCHAR(50)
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

INSERT INTO departments (department_id, department_name, location_code, budget) VALUES (1, 'Engineering', 'NYC', 500000);
INSERT INTO departments (department_id, department_name, location_code, budget) VALUES (2, 'Design', 'SF', 250000);
INSERT INTO departments (department_id, department_name, location_code, budget) VALUES (3, 'Marketing', 'LON', 300000);
INSERT INTO departments (department_id, department_name, location_code, budget) VALUES (4, 'Human Resources', 'NYC', 100000);
INSERT INTO departments (department_id, department_name, location_code, budget) VALUES (5, 'Operations', 'BER', 400000);

INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, salary, job_title) VALUES (101, 'Alice', 'Smith', 'alice@company.com', 1, '2020-01-15', 95000, 'Senior Developer');
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, salary, job_title) VALUES (102, 'Bob', 'Jones', 'bob@company.com', 2, '2021-03-22', 85000, 'Lead Designer');
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, salary, job_title) VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', 3, '2019-11-10', 75000, 'Marketing Specialist');
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, salary, job_title) VALUES (104, 'Diana', 'Prince', 'diana@company.com', 1, '2022-05-05', 105000, 'Engineering Manager');

INSERT INTO projects (project_id, project_name, description, start_date, end_date, priority_level, manager_id) VALUES (501, 'Apollo', 'Migration to cloud', '2023-01-01', '2023-12-31', 1, 104);
INSERT INTO projects (project_id, project_name, description, start_date, end_date, priority_level, manager_id) VALUES (502, 'Bermuda', 'Frontend overhaul', '2023-06-01', '2024-06-01', 2, 102);

INSERT INTO project_members (assignment_id, project_id, employee_id, role_name) VALUES (1001, 501, 101, 'Backend Lead');
INSERT INTO project_members (assignment_id, project_id, employee_id, role_name) VALUES (1002, 501, 104, 'Product Owner');
INSERT INTO project_members (assignment_id, project_id, employee_id, role_name) VALUES (1003, 502, 102, 'UX Designer');

INSERT INTO project_tasks (task_id, project_id, title, details, estimated_hours, actual_hours, status) VALUES (2001, 501, 'Setup DB', 'Initialize Postgres', 40, 35, 'COMPLETED');
INSERT INTO project_tasks (task_id, project_id, title, details, estimated_hours, actual_hours, status) VALUES (2002, 501, 'API Design', 'Design REST endpoints', 80, 70, 'IN_PROGRESS');
INSERT INTO project_tasks (task_id, project_id, title, details, estimated_hours, actual_hours, status) VALUES (2003, 502, 'Wireframes', 'Create UI components', 60, 0, 'PENDING');

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN priority_value INTEGER DEFAULT 3;
ALTER TABLE project_members ADD COLUMN availability_percentage INTEGER DEFAULT 100;

UPDATE departments SET internal_code = 'DPT-001' WHERE department_id = 1;
UPDATE departments SET internal_code = 'DPT-002' WHERE department_id = 2;
UPDATE departments SET internal_code = 'DPT-003' WHERE department_id = 3;
UPDATE departments SET internal_code = 'DPT-004' WHERE department_id = 4;
UPDATE departments SET internal_code = 'DPT-005' WHERE department_id = 5;

UPDATE employees SET phone_number = '555-0101' WHERE employee_id = 101;
UPDATE employees SET phone_number = '555-0102' WHERE employee_id = 102;
UPDATE employees SET phone_number = '555-0103' WHERE employee_id = 103;
UPDATE employees SET phone_number = '555-0104' WHERE employee_id = 104;

UPDATE projects SET is_confidential = TRUE WHERE project_id = 501;
UPDATE projects SET is_confidential = FALSE WHERE project_id = 502;

UPDATE project_tasks SET priority_value = 1 WHERE task_id = 2001;
UPDATE project_tasks SET priority_value = 2 WHERE task_id = 2002;
UPDATE project_tasks SET priority_value = 3 WHERE task_id = 2003;

UPDATE project_members SET availability_percentage = 80 WHERE assignment_id = 1001;
UPDATE project_members SET availability_percentage = 100 WHERE assignment_id = 1002;
UPDATE project_members SET availability_percentage = 50 WHERE assignment_id = 1003;

COMMENT ON TABLE departments IS 'Organizational structure data';
COMMENT ON TABLE employees IS 'Corporate personnel records';
COMMENT ON TABLE projects IS 'Active business initiatives';
COMMENT ON TABLE project_tasks IS 'Granular task tracking';
COMMENT ON TABLE project_members IS 'Staffing assignments';

CREATE INDEX idx_emp_dept ON employees(department_id);
CREATE INDEX idx_proj_mgr ON projects(manager_id);
CREATE INDEX idx_task_proj ON project_tasks(project_id);
CREATE INDEX idx_member_emp ON project_members(employee_id);
CREATE INDEX idx_member_proj ON project_members(project_id);

ALTER TABLE departments ADD COLUMN updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE employees ADD COLUMN updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ADD COLUMN updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_members ADD COLUMN updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;

UPDATE departments SET updated_at = CURRENT_TIMESTAMP;
UPDATE employees SET updated_at = CURRENT_TIMESTAMP;
UPDATE projects SET updated_at = CURRENT_TIMESTAMP;
UPDATE project_tasks SET updated_at = CURRENT_TIMESTAMP;
UPDATE project_members SET updated_at = CURRENT_TIMESTAMP;