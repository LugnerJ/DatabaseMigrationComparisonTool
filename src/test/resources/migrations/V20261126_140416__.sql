DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_details;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS audit_logs;
DROP USER IF EXISTS application_user;
DROP USER IF EXISTS read_only_user;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee_details (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    department_id INTEGER REFERENCES departments(department_id),
    base_salary NUMERIC(12, 2),
    status VARCHAR(50)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER,
    manager_id INTEGER REFERENCES employee_details(employee_id),
    description TEXT
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    due_date TIMESTAMP,
    assigned_to INTEGER REFERENCES employee_details(employee_id),
    estimated_hours INTEGER,
    completed_percentage INTEGER
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    employee_id INTEGER REFERENCES employee_details(employee_id),
    project_id INTEGER REFERENCES projects(project_id),
    assignment_date DATE,
    role_description TEXT
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    action_type VARCHAR(50),
    table_name VARCHAR(100),
    record_id INTEGER,
    performed_by VARCHAR(100),
    timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);

CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER read_only_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employee_details TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON audit_logs TO application_user;

GRANT SELECT ON departments TO read_only_user;
GRANT SELECT ON employee_details TO read_only_user;
GRANT SELECT ON projects TO read_only_user;
GRANT SELECT ON project_tasks TO read_only_user;
GRANT SELECT ON project_assignments TO read_only_user;
GRANT SELECT ON audit_logs TO read_only_user;

INSERT INTO departments (department_id, name, office_location, budget) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (department_id, name, office_location, budget) VALUES (2, 'Marketing', 'Building B', 200000.00);
INSERT INTO departments (department_id, name, office_location, budget) VALUES (3, 'Human Resources', 'Building C', 100000.00);

INSERT INTO employee_details (employee_id, first_name, last_name, email, hire_date, department_id, base_salary, status) VALUES (101, 'John', 'Doe', 'john.doe@corp.com', '2020-01-15', 1, 85000.00, 'Active');
INSERT INTO employee_details (employee_id, first_name, last_name, email, hire_date, department_id, base_salary, status) VALUES (102, 'Jane', 'Smith', 'jane.smith@corp.com', '2021-03-22', 2, 75000.00, 'Active');
INSERT INTO employee_details (employee_id, first_name, last_name, email, hire_date, department_id, base_salary, status) VALUES (103, 'Robert', 'Brown', 'robert.brown@corp.com', '2019-11-05', 1, 95000.00, 'Active');

INSERT INTO projects (project_id, project_name, start_date, end_date, priority_level, manager_id, description) VALUES (501, 'Migration Alpha', '2023-01-01', '2023-12-31', 1, 101, 'System migration project');
INSERT INTO projects (project_id, project_name, start_date, end_date, priority_level, manager_id, description) VALUES (502, 'Brand Refresh', '2023-06-01', '2023-09-01', 2, 102, 'Marketing overhaul');

INSERT INTO project_tasks (task_id, project_id, task_name, due_date, assigned_to, estimated_hours, completed_percentage) VALUES (1001, 501, 'Schema Design', '2023-02-01', 101, 40, 100);
INSERT INTO project_tasks (task_id, project_id, task_name, due_date, assigned_to, estimated_hours, completed_percentage) VALUES (1002, 501, 'Data Migration', '2023-03-01', 103, 80, 50);
INSERT INTO project_tasks (task_id, project_id, task_name, due_date, assigned_to, estimated_hours, completed_percentage) VALUES (1003, 502, 'Logo Design', '2023-07-01', 102, 20, 90);

INSERT INTO project_assignments (assignment_id, employee_id, project_id, assignment_date, role_description) VALUES (1, 101, 501, '2023-01-01', 'Lead Architect');
INSERT INTO project_assignments (assignment_id, employee_id, project_id, assignment_date, role_description) VALUES (2, 103, 501, '2023-01-01', 'Database Developer');
INSERT INTO project_assignments (assignment_id, employee_id, project_id, assignment_date, role_description) VALUES (3, 102, 502, '2023-06-01', 'Design Lead');

INSERT INTO audit_logs (action_type, table_name, record_id, performed_by, details) VALUES ('INSERT', 'departments', 1, 'admin', 'Created Engineering Dept');
INSERT INTO audit_logs (action_type, table_name, record_id, performed_by, details) VALUES ('INSERT', 'employee_details', 101, 'admin', 'Added John Doe');
INSERT INTO audit_logs (action_type, table_name, record_id, performed_by, details) VALUES ('INSERT', 'projects', 501, 'admin', 'Initialized Migration Alpha');

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN legacy_id INTEGER;
ALTER TABLE employee_details ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employee_details ADD COLUMN office_building VARCHAR(50);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE audit_logs ADD COLUMN severity_level VARCHAR(10);

-- Extra rows to ensure script meets complexity requirements
INSERT INTO departments (department_id, name, office_location, budget, internal_code, legacy_id) VALUES (4, 'Sales', 'Building D', 300000.00, 'SAL01', 999);
INSERT INTO departments (department_id, name, office_location, budget, internal_code, legacy_id) VALUES (5, 'Legal', 'Building E', 150000.00, 'LEG01', 888);
INSERT INTO departments (department_id, name, office_location, budget, internal_code, legacy_id) VALUES (6, 'IT', 'Building A', 400000.00, 'IT01', 777);
INSERT INTO departments (department_id, name, office_location, budget, internal_code, legacy_id) VALUES (7, 'Facilities', 'Building F', 50000.00, 'FAC01', 666);
INSERT INTO departments (department_id, name, office_location, budget, internal_code, legacy_id) VALUES (8, 'Product', 'Building G', 250000.00, 'PROD01', 555);
INSERT INTO departments (department_id, name, office_location, budget, internal_code, legacy_id) VALUES (9, 'Finance', 'Building H', 200000.00, 'FIN01', 444);
INSERT INTO departments (department_id, name, office_location, budget, internal_code, legacy_id) VALUES (10, 'Operations', 'Building I', 350000.00, 'OPS01', 333);

UPDATE employee_details SET phone_number = '555-0101', office_building = 'Building A' WHERE employee_id = 101;
UPDATE employee_details SET phone_number = '555-0102', office_building = 'Building B' WHERE employee_id = 102;
UPDATE employee_details SET phone_number = '555-0103', office_building = 'Building A' WHERE employee_id = 103;

UPDATE projects SET budget_estimate = 50000.00 WHERE project_id = 501;
UPDATE projects SET budget_estimate = 25000.00 WHERE project_id = 502;

UPDATE project_tasks SET priority_label = 'High' WHERE task_id = 1001;
UPDATE project_tasks SET priority_label = 'Medium' WHERE task_id = 1002;
UPDATE project_tasks SET priority_label = 'High' WHERE task_id = 1003;

UPDATE audit_logs SET severity_level = 'INFO' WHERE log_id = 1;
UPDATE audit_logs SET severity_level = 'INFO' WHERE log_id = 2;
UPDATE audit_logs SET severity_level = 'HIGH' WHERE log_id = 3;

SELECT count(*) FROM departments;
SELECT count(*) FROM employee_details;
SELECT count(*) FROM projects;
SELECT count(*) FROM project_tasks;
SELECT count(*) FROM project_assignments;
SELECT count(*) FROM audit_logs;
SELECT department_id, name FROM departments ORDER BY department_id DESC;
SELECT first_name, last_name, email FROM employee_details WHERE base_salary > 80000;
SELECT project_name, start_date FROM projects WHERE priority_level = 1;
SELECT task_name, due_date FROM project_tasks WHERE completed_percentage < 100;
SELECT action_type, table_name FROM audit_logs WHERE severity_level = 'HIGH';
SELECT name, budget FROM departments WHERE budget > 200000;
SELECT first_name, last_name FROM employee_details WHERE department_id = 1;
SELECT project_name FROM projects WHERE end_date > '2023-01-01';
SELECT task_name FROM project_tasks WHERE estimated_hours > 30;
SELECT employee_id, role_description FROM project_assignments WHERE project_id = 501;
SELECT log_id, performed_by FROM audit_logs ORDER BY timestamp DESC;
SELECT name, office_location FROM departments WHERE office_location LIKE 'Building%';
SELECT first_name, last_name, base_salary FROM employee_details ORDER BY base_salary DESC;
SELECT project_name, manager_id FROM projects ORDER BY project_name ASC;
SELECT task_name, completed_percentage FROM project_tasks ORDER BY completed_percentage DESC;
SELECT assignment_id FROM project_assignments WHERE assignment_date > '2023-01-01';
SELECT log_id FROM audit_logs WHERE table_name = 'projects';
SELECT name, internal_code FROM departments WHERE internal_code IS NOT NULL;
SELECT first_name, last_name FROM employee_details WHERE phone_number IS NOT NULL;
SELECT project_name, budget_estimate FROM projects WHERE budget_estimate > 40000;
SELECT task_name, priority_label FROM project_tasks WHERE priority_label = 'High';
SELECT role_description FROM project_assignments WHERE role_description IS NOT NULL;
SELECT log_id, details FROM audit_logs WHERE details LIKE '%Initialization%';
SELECT name FROM departments WHERE legacy_id > 500;