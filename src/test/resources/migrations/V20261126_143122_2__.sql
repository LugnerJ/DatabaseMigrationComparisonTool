DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS admin_user;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    location_city VARCHAR(100),
    budget_allocation DECIMAL(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE NOT NULL,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER,
    manager_id INTEGER REFERENCES employees(employee_id)
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    estimated_hours INTEGER,
    status VARCHAR(50),
    assigned_to INTEGER REFERENCES employees(employee_id)
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_name VARCHAR(100),
    assignment_start DATE
);

CREATE ROLE admin_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO admin_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_user;

INSERT INTO departments (department_id, department_name, location_city, budget_allocation) VALUES (1, 'Engineering', 'San Francisco', 5000000.00);
INSERT INTO departments (department_id, department_name, location_city, budget_allocation) VALUES (2, 'Marketing', 'New York', 2500000.00);
INSERT INTO departments (department_id, department_name, location_city, budget_allocation) VALUES (3, 'HR', 'Chicago', 1000000.00);
INSERT INTO departments (department_id, department_name, location_city, budget_allocation) VALUES (4, 'Sales', 'Austin', 3000000.00);
INSERT INTO departments (department_id, department_name, location_city, budget_allocation) VALUES (5, 'Operations', 'Seattle', 4000000.00);

INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, salary) VALUES (101, 'Alice', 'Smith', 'alice.smith@example.com', 1, '2020-01-15', 120000);
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, salary) VALUES (102, 'Bob', 'Jones', 'bob.jones@example.com', 1, '2021-03-22', 110000);
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, salary) VALUES (103, 'Charlie', 'Brown', 'charlie.brown@example.com', 2, '2019-11-05', 95000);
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, salary) VALUES (104, 'Diana', 'Prince', 'diana.prince@example.com', 3, '2022-07-10', 85000);
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, salary) VALUES (105, 'Eve', 'Adams', 'eve.adams@example.com', 4, '2023-02-14', 90000);

INSERT INTO projects (project_id, project_name, start_date, end_date, priority_level, manager_id) VALUES (5001, 'Cloud Migration', '2024-01-01', '2024-12-31', 1, 101);
INSERT INTO projects (project_id, project_name, start_date, end_date, priority_level, manager_id) VALUES (5002, 'App Redesign', '2024-02-01', '2024-08-01', 2, 102);
INSERT INTO projects (project_id, project_name, start_date, end_date, priority_level, manager_id) VALUES (5003, 'Global Launch', '2024-03-01', '2025-03-01', 1, 103);

INSERT INTO tasks (task_id, project_id, task_description, estimated_hours, status, assigned_to) VALUES (10001, 5001, 'Refactor Database', 40, 'In Progress', 101);
INSERT INTO tasks (task_id, project_id, task_description, estimated_hours, status, assigned_to) VALUES (10002, 5001, 'Setup Load Balancer', 20, 'Pending', 102);
INSERT INTO tasks (task_id, project_id, task_description, estimated_hours, status, assigned_to) VALUES (10003, 5002, 'Update CSS', 15, 'Completed', 103);
INSERT INTO tasks (task_id, project_id, task_description, estimated_hours, status, assigned_to) VALUES (10004, 5003, 'Prepare Press Release', 5, 'Not Started', 104);
INSERT INTO tasks (task_id, project_id, task_description, estimated_hours, status, assigned_to) VALUES (10005, 5003, 'Optimize Sales Funnel', 30, 'In Progress', 105);

INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_name, assignment_start) VALUES (1, 5001, 101, 'Lead', '2024-01-01');
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_name, assignment_start) VALUES (2, 5001, 102, 'Dev', '2024-01-01');
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_name, assignment_start) VALUES (3, 5002, 103, 'Designer', '2024-02-01');
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_name, assignment_start) VALUES (4, 5003, 104, 'HR Support', '2024-03-01');
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_name, assignment_start) VALUES (5, 5003, 105, 'Sales Lead', '2024-03-01');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN budget_total DECIMAL(15, 2);
ALTER TABLE projects ADD COLUMN kpi_goal TEXT;
ALTER TABLE tasks ADD COLUMN deadline_date DATE;
ALTER TABLE tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE departments ADD COLUMN department_head_id INTEGER;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN is_remote BOOLEAN;

INSERT INTO departments (department_id, department_name, location_city, budget_allocation, internal_code) VALUES (6, 'Research', 'Boston', 6000000.00, 'RND');
INSERT INTO departments (department_id, department_name, location_city, budget_allocation, internal_code) VALUES (7, 'Legal', 'DC', 2000000.00, 'LGL');
INSERT INTO departments (department_id, department_name, location_city, budget_allocation, internal_code) VALUES (8, 'Support', 'Austin', 1500000.00, 'SUP');
INSERT INTO departments (department_id, department_name, location_city, budget_allocation, internal_code) VALUES (9, 'Security', 'Seattle', 4500000.00, 'SEC');
INSERT INTO departments (department_id, department_name, location_city, budget_allocation, internal_code) VALUES (10, 'Finance', 'NYC', 3500000.00, 'FIN');

UPDATE employees SET phone_number = '555-0101', office_building = 'Alpha', emergency_contact = 'Jane Smith' WHERE employee_id = 101;
UPDATE employees SET phone_number = '555-0102', office_building = 'Alpha', emergency_contact = 'John Jones' WHERE employee_id = 102;
UPDATE employees SET phone_number = '555-0103', office_building = 'Beta', emergency_contact = 'Lucy Brown' WHERE employee_id = 103;
UPDATE employees SET phone_number = '555-0104', office_building = 'Gamma', emergency_contact = 'Diana Prince' WHERE employee_id = 104;
UPDATE employees SET phone_number = '555-0105', office_building = 'Delta', emergency_contact = 'Eve Adams' WHERE employee_id = 105;

UPDATE projects SET budget_total = 100000.00, kpi_goal = 'Migrate 100% data' WHERE project_id = 5001;
UPDATE projects SET budget_total = 50000.00, kpi_goal = 'Increase CTR by 10%' WHERE project_id = 5002;
UPDATE projects SET budget_total = 250000.00, kpi_goal = 'Expand to 5 markets' WHERE project_id = 5003;

UPDATE tasks SET deadline_date = '2024-12-31', priority_label = 'High' WHERE task_id = 10001;
UPDATE tasks SET deadline_date = '2024-06-01', priority_label = 'Medium' WHERE task_id = 10002;
UPDATE tasks SET deadline_date = '2024-08-01', priority_label = 'Low' WHERE task_id = 10003;
UPDATE tasks SET deadline_date = '2024-04-01', priority_label = 'High' WHERE task_id = 10004;
UPDATE tasks SET deadline_date = '2024-05-01', priority_label = 'High' WHERE task_id = 10005;

UPDATE project_assignments SET is_remote = FALSE WHERE assignment_id = 1;
UPDATE project_assignments SET is_remote = TRUE WHERE assignment_id = 2;
UPDATE project_assignments SET is_remote = FALSE WHERE assignment_id = 3;
UPDATE project_assignments SET is_remote = TRUE WHERE assignment_id = 4;
UPDATE project_assignments SET is_remote = TRUE WHERE assignment_id = 5;

UPDATE departments SET department_head_id = 101, internal_code = 'ENG' WHERE department_id = 1;
UPDATE departments SET department_head_id = 103, internal_code = 'MKT' WHERE department_id = 2;
UPDATE departments SET department_head_id = 104, internal_code = 'HRD' WHERE department_id = 3;
UPDATE departments SET department_head_id = 105, internal_code = 'SLS' WHERE department_id = 4;

ALTER TABLE employees ADD COLUMN emergency_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN cost_center_id INTEGER;
ALTER TABLE departments ADD COLUMN manager_office_location VARCHAR(100);
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN compliance_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN hours_allocated INTEGER;
ALTER TABLE project_assignments ADD COLUMN exit_interview_notes TEXT;

UPDATE employees SET emergency_phone = '555-9999', blood_type = 'O+', secondary_email = 'alice.p@private.com' WHERE employee_id = 101;
UPDATE employees SET emergency_phone = '555-8888', blood_type = 'A-', secondary_email = 'bob.j@private.com' WHERE employee_id = 102;
UPDATE employees SET emergency_phone = '555-7777', blood_type = 'B+', secondary_email = 'charlie.b@private.com' WHERE employee_id = 103;
UPDATE employees SET emergency_phone = '555-6666', blood_type = 'AB+', secondary_email = 'diana.p@private.com' WHERE employee_id = 104;
UPDATE employees SET emergency_phone = '555-5555', blood_type = 'O-', secondary_email = 'eve.a@private.com' WHERE employee_id = 105;

UPDATE projects SET risk_level = 'Low', compliance_flag = TRUE WHERE project_id = 5001;
UPDATE projects SET risk_level = 'Medium', compliance_flag = FALSE WHERE project_id = 5002;
UPDATE projects SET risk_level = 'High', compliance_flag = TRUE WHERE project_id = 5003;

UPDATE project_assignments SET hours_allocated = 160, exit_interview_notes = 'None' WHERE assignment_id = 1;
UPDATE project_assignments SET hours_allocated = 80, exit_interview_notes = 'None' WHERE assignment_id = 2;
UPDATE project_assignments SET hours_allocated = 120, exit_interview_notes = 'None' WHERE assignment_id = 3;
UPDATE project_assignments SET hours_allocated = 40, exit_interview_notes = 'None' WHERE assignment_id = 4;
UPDATE project_assignments SET hours_allocated = 200, exit_interview_notes = 'None' WHERE assignment_id = 5;

UPDATE departments SET cost_center_id = 1001, manager_office_location = 'Suite 100' WHERE department_id = 1;
UPDATE departments SET cost_center_id = 1002, manager_office_location = 'Suite 200' WHERE department_id = 2;
UPDATE departments SET cost_center_id = 1003, manager_office_location = 'Suite 300' WHERE department_id = 3;
UPDATE departments SET cost_center_id = 1004, manager_office_location = 'Suite 400' WHERE department_id = 4;
UPDATE departments SET cost_center_id = 1005, manager_office_location = 'Suite 500' WHERE department_id = 5;