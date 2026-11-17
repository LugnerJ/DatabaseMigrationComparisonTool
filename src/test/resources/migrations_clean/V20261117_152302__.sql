DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_performance_metrics;
DROP TABLE IF EXISTS department_resources;
DROP TABLE IF EXISTS company_projects;
DROP TABLE IF EXISTS company_departments;
DROP TABLE IF EXISTS corporate_employees;
DROP USER IF EXISTS admin_user_01;
DROP USER IF EXISTS analyst_user_01;
CREATE USER admin_user_01 WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user_01 WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE corporate_employees (
    employee_id INTEGER PRIMARY KEY,
    full_name VARCHAR(255) NOT NULL,
    email_address VARCHAR(255) UNIQUE,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary_grade INTEGER,
    is_active BOOLEAN DEFAULT TRUE,
    department_code VARCHAR(50)
);
CREATE TABLE company_departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    manager_employee_id INTEGER,
    budget_allocation NUMERIC(15, 2),
    location_city VARCHAR(100),
    office_floor INTEGER
);
CREATE TABLE company_projects (
    project_id INTEGER PRIMARY KEY,
    project_title VARCHAR(255) NOT NULL,
    start_date DATE,
    estimated_end_date DATE,
    priority_level INTEGER,
    dept_id INTEGER REFERENCES company_departments(dept_id)
);
CREATE TABLE department_resources (
    resource_id INTEGER PRIMARY KEY,
    resource_type VARCHAR(100),
    quantity_available INTEGER,
    dept_id INTEGER REFERENCES company_departments(dept_id),
    maintenance_interval_days INTEGER
);
CREATE TABLE employee_performance_metrics (
    metric_id INTEGER PRIMARY KEY,
    employee_id INTEGER REFERENCES corporate_employees(employee_id),
    evaluation_date DATE,
    productivity_score INTEGER,
    quality_score INTEGER,
    peer_review_score INTEGER,
    feedback_notes TEXT
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES company_projects(project_id),
    employee_id INTEGER REFERENCES corporate_employees(employee_id),
    role_description VARCHAR(255),
    hours_allocated INTEGER,
    start_date DATE
);
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO admin_user_01;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_user_01;
INSERT INTO company_departments (dept_id, dept_name, manager_employee_id, budget_allocation, location_city, office_floor) VALUES (1, 'Engineering', 101, 500000.00, 'New York', 5);
INSERT INTO company_departments (dept_id, dept_name, manager_employee_id, budget_allocation, location_city, office_floor) VALUES (2, 'Marketing', 102, 250000.00, 'San Francisco', 2);
INSERT INTO corporate_employees (employee_id, full_name, email_address, hire_date, salary_grade, is_active, department_code) VALUES (101, 'Alice Johnson', 'alice.j@corp.com', '2020-01-15', 5, TRUE, 'ENG');
INSERT INTO corporate_employees (employee_id, full_name, email_address, hire_date, salary_grade, is_active, department_code) VALUES (102, 'Bob Smith', 'bob.s@corp.com', '2019-03-22', 4, TRUE, 'MKT');
INSERT INTO company_projects (project_id, project_title, start_date, estimated_end_date, priority_level, dept_id) VALUES (501, 'Cloud Migration', '2023-01-01', '2024-12-31', 1, 1);
INSERT INTO company_projects (project_id, project_title, start_date, estimated_end_date, priority_level, dept_id) VALUES (502, 'Brand Campaign', '2023-06-01', '2023-12-01', 2, 2);
INSERT INTO department_resources (resource_id, resource_type, quantity_available, dept_id, maintenance_interval_days) VALUES (1001, 'Workstation', 50, 1, 365);
INSERT INTO department_resources (resource_id, resource_type, quantity_available, dept_id, maintenance_interval_days) VALUES (1002, 'Laptop', 30, 2, 730);
INSERT INTO employee_performance_metrics (metric_id, employee_id, evaluation_date, productivity_score, quality_score, peer_review_score, feedback_notes) VALUES (1, 101, '2023-05-20', 95, 92, 90, 'Exceptional lead.');
INSERT INTO employee_performance_metrics (metric_id, employee_id, evaluation_date, productivity_score, quality_score, peer_review_score, feedback_notes) VALUES (2, 102, '2023-06-15', 88, 85, 87, 'Solid team effort.');
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_description, hours_allocated, start_date) VALUES (1, 501, 101, 'Lead Architect', 2000, '2023-01-02');
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_description, hours_allocated, start_date) VALUES (2, 502, 102, 'Creative Director', 1000, '2023-06-02');
ALTER TABLE corporate_employees ADD COLUMN remote_work_eligibility BOOLEAN DEFAULT FALSE;
ALTER TABLE corporate_employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE company_departments ADD COLUMN tax_id_number VARCHAR(20);
ALTER TABLE company_projects ADD COLUMN project_status VARCHAR(50);
ALTER TABLE company_projects ADD COLUMN total_budget_estimate NUMERIC(15, 2);
ALTER TABLE department_resources ADD COLUMN serial_number VARCHAR(100);
ALTER TABLE department_resources ADD COLUMN purchase_date DATE;
ALTER TABLE employee_performance_metrics ADD COLUMN supervisor_id INTEGER;
ALTER TABLE employee_performance_metrics ADD COLUMN next_review_date DATE;
ALTER TABLE project_assignments ADD COLUMN milestone_deadline DATE;
ALTER TABLE project_assignments ADD COLUMN completion_status VARCHAR(50);
COMMENT ON TABLE corporate_employees IS 'Main registry for company staff members.';
COMMENT ON TABLE company_departments IS 'Organizational units and their financial standing.';
COMMENT ON TABLE company_projects IS 'Active and historical projects managed by the company.';
COMMENT ON TABLE department_resources IS 'Inventory of assets allocated to specific departments.';
COMMENT ON TABLE employee_performance_metrics IS 'Recorded quarterly performance evaluations for employees.';
COMMENT ON TABLE project_assignments IS 'Mapping of personnel to active project workstreams.';