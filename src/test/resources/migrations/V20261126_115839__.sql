DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS office_locations;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;
CREATE TABLE office_locations (
    location_id SERIAL PRIMARY KEY,
    city VARCHAR(100) NOT NULL,
    country VARCHAR(100) NOT NULL,
    zip_code VARCHAR(20),
    latitude NUMERIC(9,6),
    longitude NUMERIC(9,6),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location_id INTEGER REFERENCES office_locations(location_id),
    budget NUMERIC(15,2),
    is_active BOOLEAN DEFAULT TRUE,
    dept_head VARCHAR(100)
);
CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(12,2),
    role_title VARCHAR(50),
    performance_score INTEGER,
    status VARCHAR(20)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    budget_allocated NUMERIC(15,2),
    department_id INTEGER REFERENCES departments(dept_id),
    priority_level INTEGER
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    task_status VARCHAR(20),
    assigned_lead INTEGER REFERENCES employees(emp_id)
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(emp_id),
    project_id INTEGER REFERENCES projects(project_id),
    role_assigned VARCHAR(50),
    hours_per_week INTEGER,
    start_date DATE,
    end_date DATE
);
CREATE ROLE manager_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_user;
GRANT SELECT, INSERT, UPDATE ON projects, project_tasks, project_assignments TO manager_role;
GRANT manager_role TO analyst_user;
INSERT INTO office_locations (city, country, zip_code, latitude, longitude) VALUES ('New York', 'USA', '10001', 40.7128, -74.0060);
INSERT INTO office_locations (city, country, zip_code, latitude, longitude) VALUES ('London', 'UK', 'EC1A', 51.5074, -0.1278);
INSERT INTO departments (dept_name, location_id, budget, dept_head) VALUES ('Engineering', 1, 5000000.00, 'Alice Smith');
INSERT INTO departments (dept_name, location_id, budget, dept_head) VALUES ('Marketing', 2, 2500000.00, 'Bob Jones');
INSERT INTO employees (first_name, last_name, email, dept_id, salary, role_title) VALUES ('John', 'Doe', 'john.doe@corp.com', 1, 85000.00, 'Senior Dev');
INSERT INTO employees (first_name, last_name, email, dept_id, salary, role_title) VALUES ('Jane', 'Roe', 'jane.roe@corp.com', 2, 75000.00, 'Manager');
INSERT INTO projects (project_name, start_date, end_date, budget_allocated, department_id, priority_level) VALUES ('Alpha System', '2023-01-01', '2023-12-31', 100000.00, 1, 1);
INSERT INTO project_tasks (project_id, task_description, estimated_hours, actual_hours, task_status) VALUES (1, 'Database Design', 40, 35, 'COMPLETED');
INSERT INTO project_tasks (project_id, task_description, estimated_hours, actual_hours, task_status) VALUES (1, 'API Integration', 80, 70, 'IN_PROGRESS');
INSERT INTO project_assignments (employee_id, project_id, role_assigned, hours_per_week) VALUES (1, 1, 'Lead Architect', 40);
INSERT INTO project_assignments (employee_id, project_id, role_assigned, hours_per_week) VALUES (2, 1, 'Coordinator', 20);
UPDATE employees SET salary = salary * 1.05 WHERE role_title = 'Senior Dev';
UPDATE projects SET budget_allocated = budget_allocated * 1.1 WHERE priority_level = 1;
UPDATE departments SET budget = budget - 50000 WHERE dept_name = 'Engineering';
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN priority VARCHAR(10);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE office_locations ADD COLUMN region VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
INSERT INTO office_locations (city, country, zip_code, latitude, longitude, region) VALUES ('Berlin', 'Germany', '10115', 52.5200, 13.4050, 'EMEA');
INSERT INTO departments (dept_name, location_id, budget, dept_head, internal_code) VALUES ('Sales', 3, 1000000.00, 'Hans Weber', 'SLS-01');
INSERT INTO employees (first_name, last_name, email, dept_id, salary, role_title, middle_name) VALUES ('Charlie', 'Brown', 'c.brown@corp.com', 3, 60000.00, 'Sales Rep', 'J');
INSERT INTO projects (project_name, start_date, end_date, budget_allocated, department_id, priority_level, version_number) VALUES ('Market Expansion', '2024-01-01', '2024-06-30', 50000.00, 3, 2, 1);
INSERT INTO project_tasks (project_id, task_description, estimated_hours, actual_hours, task_status, priority) VALUES (2, 'Regional Analysis', 100, 0, 'PENDING', 'HIGH');
INSERT INTO project_assignments (employee_id, project_id, role_assigned, hours_per_week, is_active) VALUES (3, 2, 'Regional Lead', 30, TRUE);
UPDATE departments SET budget = budget + 10000 WHERE internal_code = 'SLS-01';
UPDATE employees SET status = 'ACTIVE' WHERE hire_date < '2024-01-01';
UPDATE project_tasks SET task_status = 'COMPLETED' WHERE actual_hours >= estimated_hours AND task_status != 'COMPLETED';
INSERT INTO office_locations (city, country, zip_code, latitude, longitude, region) VALUES ('Tokyo', 'Japan', '100-0001', 35.6762, 139.6503, 'APAC');
INSERT INTO departments (dept_name, location_id, budget, dept_head, internal_code) VALUES ('Research', 4, 3000000.00, 'Yuki Tanaka', 'RES-01');
UPDATE projects SET end_date = end_date + INTERVAL '30 days' WHERE project_name = 'Alpha System';
ALTER TABLE employees ALTER COLUMN salary TYPE NUMERIC(14,2);
ALTER TABLE projects ALTER COLUMN budget_allocated TYPE NUMERIC(16,2);
UPDATE employees SET middle_name = 'N/A' WHERE middle_name IS NULL;
COMMIT;