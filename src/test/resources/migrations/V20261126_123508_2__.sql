DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_performance_logs;
DROP TABLE IF EXISTS office_inventory;
DROP TABLE IF EXISTS company_projects;
DROP TABLE IF EXISTS company_employees;
DROP TABLE IF EXISTS company_departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE company_departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    dept_location VARCHAR(100),
    budget_allocation NUMERIC(15, 2),
    established_date DATE,
    department_head VARCHAR(100)
);

CREATE TABLE company_employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    dept_id INTEGER REFERENCES company_departments(dept_id)
);

CREATE TABLE company_projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(150) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER,
    assigned_manager_id INTEGER REFERENCES company_employees(emp_id)
);

CREATE TABLE office_inventory (
    item_id SERIAL PRIMARY KEY,
    item_name VARCHAR(100),
    quantity_available INTEGER,
    last_restock_date DATE,
    category VARCHAR(50)
);

CREATE TABLE employee_performance_logs (
    log_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES company_employees(emp_id),
    review_date DATE,
    performance_score INTEGER,
    supervisor_notes TEXT,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES company_projects(project_id),
    emp_id INTEGER REFERENCES company_employees(emp_id),
    role_description VARCHAR(200),
    hours_allocated INTEGER
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON company_projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;
GRANT SELECT ON company_employees TO project_manager;
GRANT SELECT ON company_departments TO project_manager;

GRANT SELECT ON company_employees TO data_analyst;
GRANT SELECT ON company_departments TO data_analyst;
GRANT SELECT ON employee_performance_logs TO data_analyst;
GRANT SELECT ON project_assignments TO data_analyst;

INSERT INTO company_departments (dept_name, dept_location, budget_allocation, established_date, department_head) VALUES ('Engineering', 'Building A', 500000.00, '2020-01-15', 'Alice Smith');
INSERT INTO company_departments (dept_name, dept_location, budget_allocation, established_date, department_head) VALUES ('Human Resources', 'Building B', 150000.00, '2021-03-22', 'Bob Jones');
INSERT INTO company_employees (first_name, last_name, email, hire_date, salary, dept_id) VALUES ('John', 'Doe', 'jdoe@company.com', '2022-05-10', 85000, 1);
INSERT INTO company_employees (first_name, last_name, email, hire_date, salary, dept_id) VALUES ('Jane', 'Roe', 'jroe@company.com', '2022-06-15', 92000, 1);
INSERT INTO company_projects (project_name, start_date, end_date, priority_level, assigned_manager_id) VALUES ('Migration Alpha', '2023-01-01', '2023-12-31', 1, 1);
INSERT INTO company_projects (project_name, start_date, end_date, priority_level, assigned_manager_id) VALUES ('System Beta', '2023-06-01', '2024-06-01', 2, 1);
INSERT INTO project_assignments (project_id, emp_id, role_description, hours_allocated) VALUES (1, 1, 'Lead Developer', 40);
INSERT INTO project_assignments (project_id, emp_id, role_description, hours_allocated) VALUES (1, 2, 'Senior Tester', 30);
INSERT INTO project_assignments (project_id, emp_id, role_description, hours_allocated) VALUES (2, 2, 'System Architect', 20);
INSERT INTO office_inventory (item_name, quantity_available, last_restock_date, category) VALUES ('Laptop', 50, '2023-08-01', 'Hardware');
INSERT INTO office_inventory (item_name, quantity_available, last_restock_date, category) VALUES ('Monitor', 100, '2023-07-15', 'Hardware');
INSERT INTO office_inventory (item_name, quantity_available, last_restock_date, category) VALUES ('Desk Chair', 75, '2023-05-20', 'Furniture');
INSERT INTO employee_performance_logs (emp_id, review_date, performance_score, supervisor_notes, is_active) VALUES (1, '2023-09-01', 95, 'Exceeded expectations.', TRUE);
INSERT INTO employee_performance_logs (emp_id, review_date, performance_score, supervisor_notes, is_active) VALUES (2, '2023-09-01', 88, 'Strong performance.', TRUE);

ALTER TABLE company_employees ADD COLUMN department_contact_info VARCHAR(100);
ALTER TABLE company_employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE company_projects ADD COLUMN project_budget_cap NUMERIC(12, 2);
ALTER TABLE project_assignments ADD COLUMN milestone_due_date DATE;
ALTER TABLE office_inventory ADD COLUMN warehouse_aisle_number INTEGER;
ALTER TABLE company_departments ADD COLUMN floor_level INTEGER;
ALTER TABLE employee_performance_logs ADD COLUMN reviewer_id INTEGER;
ALTER TABLE company_employees ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE company_projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN is_priority_task BOOLEAN DEFAULT FALSE;
ALTER TABLE office_inventory ADD COLUMN purchase_price NUMERIC(10, 2);
ALTER TABLE company_departments ADD COLUMN region_code VARCHAR(10);
ALTER TABLE company_employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE company_projects ADD COLUMN project_status VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN status_update_note TEXT;
ALTER TABLE office_inventory ADD COLUMN storage_room_number VARCHAR(10);
ALTER TABLE company_departments ADD COLUMN manager_email VARCHAR(100);
ALTER TABLE company_employees ADD COLUMN job_title VARCHAR(50);
ALTER TABLE company_projects ADD COLUMN stakeholder_group VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN subtask_count INTEGER DEFAULT 0;
ALTER TABLE office_inventory ADD COLUMN manufacturer_name VARCHAR(100);
ALTER TABLE company_departments ADD COLUMN building_code VARCHAR(5);
ALTER TABLE company_employees ADD COLUMN internal_phone_ext VARCHAR(10);
ALTER TABLE company_projects ADD COLUMN risk_assessment_score INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN complexity_rating INTEGER DEFAULT 1;
ALTER TABLE office_inventory ADD COLUMN warranty_months INTEGER;
ALTER TABLE company_departments ADD COLUMN regional_manager_id INTEGER;
ALTER TABLE company_employees ADD COLUMN last_login_time TIMESTAMP;
ALTER TABLE company_projects ADD COLUMN deployment_environment VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN completion_percentage INTEGER;
ALTER TABLE office_inventory ADD COLUMN item_status VARCHAR(20);
ALTER TABLE company_departments ADD COLUMN operation_hours VARCHAR(50);
ALTER TABLE company_employees ADD COLUMN office_seat_number VARCHAR(10);
ALTER TABLE company_projects ADD COLUMN project_tags TEXT;
ALTER TABLE project_assignments ADD COLUMN assigner_user_id INTEGER;
ALTER TABLE office_inventory ADD COLUMN supplier_id INTEGER;
ALTER TABLE company_departments ADD COLUMN dept_website_url VARCHAR(255);
ALTER TABLE company_employees ADD COLUMN primary_skillset VARCHAR(100);
ALTER TABLE company_projects ADD COLUMN project_lead_email VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN deadline_extension_date DATE;