DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_performance_logs;
DROP TABLE IF EXISTS department_resources;
DROP TABLE IF EXISTS company_projects;
DROP TABLE IF EXISTS department_staff;
DROP TABLE IF EXISTS company_departments;
DROP USER IF EXISTS hr_manager;
DROP USER IF EXISTS data_analyst;
CREATE TABLE company_departments (
    department_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    office_location VARCHAR(150),
    budget_allocation NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE company_projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER DEFAULT 1,
    department_id INTEGER REFERENCES company_departments(department_id)
);
CREATE TABLE department_staff (
    staff_id INTEGER PRIMARY KEY,
    full_name VARCHAR(255) NOT NULL,
    email_address VARCHAR(255) UNIQUE,
    hire_date DATE,
    department_id INTEGER REFERENCES company_departments(department_id)
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES company_projects(project_id),
    staff_id INTEGER REFERENCES department_staff(staff_id),
    role_description TEXT,
    allocated_hours INTEGER
);
CREATE TABLE employee_performance_logs (
    log_id INTEGER PRIMARY KEY,
    staff_id INTEGER REFERENCES department_staff(staff_id),
    evaluation_date DATE,
    score INTEGER,
    comments TEXT
);
CREATE TABLE department_resources (
    resource_id INTEGER PRIMARY KEY,
    department_id INTEGER REFERENCES company_departments(department_id),
    resource_name VARCHAR(100),
    quantity_available INTEGER,
    last_inventory_check TIMESTAMP
);
CREATE USER hr_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON company_departments TO hr_manager;
GRANT SELECT, INSERT, UPDATE ON company_projects TO hr_manager;
GRANT SELECT, INSERT, UPDATE ON department_staff TO hr_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO hr_manager;
GRANT SELECT, INSERT ON employee_performance_logs TO hr_manager;
GRANT SELECT ON company_departments TO data_analyst;
GRANT SELECT ON company_projects TO data_analyst;
GRANT SELECT ON department_staff TO data_analyst;
GRANT SELECT ON project_assignments TO data_analyst;
GRANT SELECT ON employee_performance_logs TO data_analyst;
GRANT SELECT ON department_resources TO data_analyst;
INSERT INTO company_departments (department_id, dept_name, office_location, budget_allocation) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO company_departments (department_id, dept_name, office_location, budget_allocation) VALUES (2, 'Human Resources', 'Building B', 150000.00);
INSERT INTO company_projects (project_id, project_name, start_date, end_date, priority_level, department_id) VALUES (101, 'Cloud Migration', '2023-01-01', '2024-01-01', 5, 1);
INSERT INTO company_projects (project_id, project_name, start_date, end_date, priority_level, department_id) VALUES (102, 'Onboarding Automation', '2023-06-01', '2023-12-31', 3, 2);
INSERT INTO department_staff (staff_id, full_name, email_address, hire_date, department_id) VALUES (1001, 'John Doe', 'john.doe@corp.com', '2020-05-15', 1);
INSERT INTO department_staff (staff_id, full_name, email_address, hire_date, department_id) VALUES (1002, 'Jane Smith', 'jane.smith@corp.com', '2021-03-10', 2);
INSERT INTO project_assignments (assignment_id, project_id, staff_id, role_description, allocated_hours) VALUES (5001, 101, 1001, 'Lead Engineer', 160);
INSERT INTO project_assignments (assignment_id, project_id, staff_id, role_description, allocated_hours) VALUES (5002, 102, 1002, 'HR Lead', 80);
INSERT INTO employee_performance_logs (log_id, staff_id, evaluation_date, score, comments) VALUES (9001, 1001, '2023-12-01', 95, 'Excellent performance');
INSERT INTO employee_performance_logs (log_id, staff_id, evaluation_date, score, comments) VALUES (9002, 1002, '2023-12-01', 88, 'Great progress');
INSERT INTO department_resources (resource_id, department_id, resource_name, quantity_available, last_inventory_check) VALUES (7001, 1, 'Server Rack', 10, CURRENT_TIMESTAMP);
INSERT INTO department_resources (resource_id, department_id, resource_name, quantity_available, last_inventory_check) VALUES (7002, 2, 'Printer', 5, CURRENT_TIMESTAMP);
ALTER TABLE company_departments ADD COLUMN region VARCHAR(50);
ALTER TABLE company_projects ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE department_staff ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE employee_performance_logs ADD COLUMN reviewer_id INTEGER;
ALTER TABLE department_resources ADD COLUMN asset_tag VARCHAR(50);
INSERT INTO company_departments (department_id, dept_name, office_location, budget_allocation, region) VALUES (3, 'Sales', 'Building C', 300000.00, 'North');
INSERT INTO company_projects (project_id, project_name, start_date, end_date, priority_level, department_id, is_active) VALUES (103, 'Global Expansion', '2024-02-01', '2025-02-01', 4, 3, TRUE);
INSERT INTO department_staff (staff_id, full_name, email_address, hire_date, department_id, phone_number) VALUES (1003, 'Alice Brown', 'alice.brown@corp.com', '2022-01-20', 3, '555-0101');
INSERT INTO project_assignments (assignment_id, project_id, staff_id, role_description, allocated_hours, is_billable) VALUES (5003, 103, 1003, 'Regional Lead', 200, TRUE);
INSERT INTO employee_performance_logs (log_id, staff_id, evaluation_date, score, comments, reviewer_id) VALUES (9003, 1003, '2023-12-01', 92, 'Steady growth', 999);
INSERT INTO department_resources (resource_id, department_id, resource_name, quantity_available, last_inventory_check, asset_tag) VALUES (7003, 3, 'Laptop', 50, CURRENT_TIMESTAMP, 'ASSET-999');
ALTER TABLE company_departments ALTER COLUMN dept_name SET NOT NULL;
ALTER TABLE company_projects ALTER COLUMN project_name SET NOT NULL;
ALTER TABLE department_staff ALTER COLUMN full_name SET NOT NULL;
ALTER TABLE department_staff ALTER COLUMN email_address SET NOT NULL;
ALTER TABLE employee_performance_logs ALTER COLUMN score SET NOT NULL;
ALTER TABLE department_resources ALTER COLUMN resource_name SET NOT NULL;
ALTER TABLE company_departments ADD COLUMN external_code VARCHAR(10);
ALTER TABLE company_projects ADD COLUMN project_type VARCHAR(50);
ALTER TABLE department_staff ADD COLUMN office_floor INTEGER;
ALTER TABLE project_assignments ADD COLUMN status_code VARCHAR(10);
ALTER TABLE employee_performance_logs ADD COLUMN completion_status VARCHAR(20);
ALTER TABLE department_resources ADD COLUMN maintenance_status VARCHAR(20);