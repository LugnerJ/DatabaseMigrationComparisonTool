DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_performance;
DROP TABLE IF EXISTS department_resources;
DROP TABLE IF EXISTS department_projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary INTEGER,
    status VARCHAR(50)
);

CREATE TABLE department_projects (
    project_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    title VARCHAR(255),
    start_date DATE,
    end_date DATE,
    priority_level INTEGER
);

CREATE TABLE department_resources (
    resource_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    resource_name VARCHAR(255),
    quantity INTEGER,
    last_maintained TIMESTAMP WITH TIME ZONE
);

CREATE TABLE employee_performance (
    review_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    review_date DATE,
    rating INTEGER,
    comments TEXT
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    project_id INTEGER REFERENCES department_projects(project_id),
    assigned_role VARCHAR(100),
    hours_allocated INTEGER
);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN personal_phone VARCHAR(50);
ALTER TABLE departments ADD COLUMN location_code VARCHAR(20);
ALTER TABLE department_projects ADD COLUMN budget_estimate INTEGER;
ALTER TABLE employees ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN head_of_department VARCHAR(255);
ALTER TABLE department_resources ADD COLUMN maintenance_interval_days INTEGER;
ALTER TABLE employee_performance ADD COLUMN reviewer_name VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN phase_id INTEGER;

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON department_projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON department_resources TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employee_performance TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;

GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON department_projects TO data_analyst;
GRANT SELECT ON department_resources TO data_analyst;
GRANT SELECT ON employee_performance TO data_analyst;
GRANT SELECT ON project_assignments TO data_analyst;

INSERT INTO departments (name, budget, location_code, head_of_department) VALUES ('Research', 500000, 'US-NY-01', 'Dr. Smith');
INSERT INTO departments (name, budget, location_code, head_of_department) VALUES ('Development', 750000, 'US-CA-05', 'Jane Doe');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, status) VALUES (1, 'John', 'Doe', 'john.doe@example.com', '2022-01-15', 80000, 'Full-Time');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, status) VALUES (2, 'Alice', 'Smith', 'alice.smith@example.com', '2021-06-20', 95000, 'Full-Time');
INSERT INTO department_projects (department_id, title, start_date, end_date, priority_level, budget_estimate) VALUES (1, 'Quantum Computing', '2023-01-01', '2025-12-31', 1, 200000);
INSERT INTO department_resources (department_id, resource_name, quantity, last_maintained, maintenance_interval_days) VALUES (1, 'Supercomputer', 2, CURRENT_TIMESTAMP, 30);
INSERT INTO employee_performance (employee_id, review_date, rating, comments, reviewer_name) VALUES (1, '2023-12-01', 5, 'Exemplary work', 'Manager A');
INSERT INTO project_assignments (employee_id, project_id, assigned_role, hours_allocated, phase_id) VALUES (1, 1, 'Lead Researcher', 40, 1);

UPDATE departments SET budget = 550000 WHERE name = 'Research';
UPDATE employees SET salary = 85000 WHERE first_name = 'John';
UPDATE department_projects SET priority_level = 2 WHERE title = 'Quantum Computing';
UPDATE department_resources SET quantity = 3 WHERE resource_name = 'Supercomputer';
UPDATE employee_performance SET rating = 4 WHERE review_id = 1;
UPDATE project_assignments SET hours_allocated = 50 WHERE assignment_id = 1;

ALTER TABLE employees ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE department_projects ADD COLUMN manager_id INTEGER;
ALTER TABLE department_resources ADD COLUMN supplier_name VARCHAR(255);
ALTER TABLE employee_performance ADD COLUMN bonus_amount NUMERIC(10,2);
ALTER TABLE project_assignments ADD COLUMN complexity_score INTEGER;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE departments ADD COLUMN cost_center_id INTEGER;
ALTER TABLE department_projects ADD COLUMN milestone_count INTEGER;
ALTER TABLE department_resources ADD COLUMN serial_number VARCHAR(100);
ALTER TABLE employee_performance ADD COLUMN peer_review_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN completion_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN last_login_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE departments ADD COLUMN building_name VARCHAR(100);
ALTER TABLE department_projects ADD COLUMN total_staff_required INTEGER;
ALTER TABLE department_resources ADD COLUMN depreciation_rate NUMERIC(5,2);
ALTER TABLE employee_performance ADD COLUMN development_plan TEXT;
ALTER TABLE project_assignments ADD COLUMN documentation_link VARCHAR(500);