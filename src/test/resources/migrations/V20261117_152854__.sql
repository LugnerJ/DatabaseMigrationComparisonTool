DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS employee_assignments;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS office_locations;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS junior_developer;
CREATE TABLE office_locations (
    location_id INTEGER PRIMARY KEY,
    location_name VARCHAR(255) NOT NULL,
    capacity INTEGER NOT NULL,
    floor_number INTEGER NOT NULL,
    building_code VARCHAR(10) NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    last_updated TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2) NOT NULL,
    manager_id INTEGER,
    office_id INTEGER REFERENCES office_locations(location_id),
    dept_type VARCHAR(50),
    is_operational BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    salary NUMERIC(15, 2) NOT NULL,
    job_title VARCHAR(100),
    is_remote BOOLEAN DEFAULT FALSE,
    emergency_contact_number VARCHAR(20),
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    task_name VARCHAR(255) NOT NULL,
    priority_level INTEGER NOT NULL,
    deadline TIMESTAMP NOT NULL,
    task_description TEXT,
    assigned_by INTEGER REFERENCES employees(emp_id),
    estimated_hours INTEGER,
    status VARCHAR(50) DEFAULT 'pending',
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employee_assignments (
    assignment_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    task_id INTEGER REFERENCES project_tasks(task_id),
    assigned_date DATE NOT NULL,
    role_description TEXT,
    is_completed BOOLEAN DEFAULT FALSE,
    hours_logged INTEGER DEFAULT 0,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER junior_developer WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE office_locations TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE employee_assignments TO project_manager;
GRANT SELECT ON TABLE office_locations TO junior_developer;
GRANT SELECT ON TABLE departments TO junior_developer;
GRANT SELECT ON TABLE employees TO junior_developer;
GRANT SELECT, UPDATE(status) ON TABLE project_tasks TO junior_developer;
GRANT SELECT, INSERT ON TABLE employee_assignments TO junior_developer;
INSERT INTO office_locations (location_id, location_name, capacity, floor_number, building_code) VALUES (1, 'Main HQ', 500, 1, 'B1');
INSERT INTO office_locations (location_id, location_name, capacity, floor_number, building_code) VALUES (2, 'Annex B', 200, 2, 'B2');
INSERT INTO departments (dept_id, dept_name, budget, office_id) VALUES (10, 'Engineering', 500000.00, 1);
INSERT INTO departments (dept_id, dept_name, budget, office_id) VALUES (20, 'Human Resources', 150000.00, 2);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id, salary) VALUES (101, 'John', 'Doe', 'jdoe@corp.com', '2020-01-01', 10, 85000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id, salary) VALUES (102, 'Jane', 'Smith', 'jsmith@corp.com', '2021-05-15', 10, 92000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id, salary) VALUES (103, 'Alice', 'Brown', 'abrown@corp.com', '2022-03-10', 20, 60000.00);
INSERT INTO project_tasks (task_id, task_name, priority_level, deadline, assigned_by) VALUES (1, 'Database Migration', 1, '2024-12-31 23:59:59', 101);
INSERT INTO project_tasks (task_id, task_name, priority_level, deadline, assigned_by) VALUES (2, 'Refactoring', 2, '2024-11-30 17:00:00', 102);
INSERT INTO employee_assignments (assignment_id, emp_id, task_id, assigned_date) VALUES (1, 102, 1, '2023-10-01');
INSERT INTO employee_assignments (assignment_id, emp_id, task_id, assigned_date) VALUES (2, 101, 2, '2023-10-05');
ALTER TABLE office_locations ADD COLUMN region VARCHAR(50);
ALTER TABLE office_locations ADD COLUMN building_manager_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN cost_center_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN primary_contact_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE project_tasks ADD COLUMN sub_task_count INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN difficulty_score INTEGER;
ALTER TABLE employee_assignments ADD COLUMN performance_rating INTEGER;
ALTER TABLE employee_assignments ADD COLUMN feedback_notes TEXT;