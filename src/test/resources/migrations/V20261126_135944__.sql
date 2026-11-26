DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS employee_assignments;
DROP TABLE IF EXISTS project_details;
DROP TABLE IF EXISTS company_departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS hr_manager;
DROP USER IF EXISTS project_lead;
CREATE TABLE company_departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    dept_code VARCHAR(10) UNIQUE NOT NULL,
    office_location VARCHAR(255),
    budget_allocation NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES company_departments(dept_id),
    hire_date DATE NOT NULL,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE project_details (
    proj_id INTEGER PRIMARY KEY,
    proj_name VARCHAR(255) NOT NULL,
    manager_id INTEGER REFERENCES employees(emp_id),
    start_date DATE,
    end_date DATE,
    priority_level INTEGER DEFAULT 1,
    client_contact VARCHAR(255)
);
CREATE TABLE employee_assignments (
    assignment_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    proj_id INTEGER REFERENCES project_details(proj_id),
    role_description TEXT,
    hours_allocated INTEGER,
    assigned_date DATE
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    proj_id INTEGER REFERENCES project_details(proj_id),
    task_name VARCHAR(255),
    status VARCHAR(50),
    due_date DATE,
    difficulty_score INTEGER
);
CREATE USER hr_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER project_lead WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON employees TO hr_manager;
GRANT SELECT, INSERT, UPDATE ON company_departments TO hr_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_details TO project_lead;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_lead;
GRANT SELECT, INSERT, UPDATE, DELETE ON employee_assignments TO project_lead;
INSERT INTO company_departments (dept_id, dept_name, dept_code, office_location, budget_allocation) VALUES (1, 'Engineering', 'ENG', 'Building A', 500000.00);
INSERT INTO company_departments (dept_id, dept_name, dept_code, office_location, budget_allocation) VALUES (2, 'Human Resources', 'HR', 'Building B', 150000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, is_active) VALUES (101, 'Alice', 'Smith', 'alice@company.com', 1, '2020-01-15', 95000, TRUE);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, is_active) VALUES (102, 'Bob', 'Jones', 'bob@company.com', 2, '2021-03-22', 75000, TRUE);
INSERT INTO project_details (proj_id, proj_name, manager_id, start_date, end_date, priority_level, client_contact) VALUES (500, 'Cloud Migration', 101, '2023-01-01', '2024-01-01', 5, 'client1@external.com');
INSERT INTO employee_assignments (emp_id, proj_id, role_description, hours_allocated, assigned_date) VALUES (101, 500, 'Lead Architect', 40, '2023-01-05');
INSERT INTO project_tasks (proj_id, task_name, status, due_date, difficulty_score) VALUES (500, 'Database Schema Design', 'Completed', '2023-02-01', 8);
INSERT INTO project_tasks (proj_id, task_name, status, due_date, difficulty_score) VALUES (500, 'API Integration', 'In Progress', '2023-05-01', 9);
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN assigned_to_employee INTEGER REFERENCES employees(emp_id);
ALTER TABLE project_details ADD COLUMN internal_code VARCHAR(20);
INSERT INTO company_departments (dept_id, dept_name, dept_code, office_location, budget_allocation) VALUES (3, 'Marketing', 'MKT', 'Building C', 200000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, is_active) VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', 3, '2022-06-10', 60000, TRUE);
INSERT INTO project_details (proj_id, proj_name, manager_id, start_date, end_date, priority_level, client_contact) VALUES (501, 'Brand Relaunch', 103, '2023-06-01', '2023-12-01', 3, 'client2@external.com');
INSERT INTO employee_assignments (emp_id, proj_id, role_description, hours_allocated, assigned_date) VALUES (103, 501, 'Marketing Manager', 30, '2023-06-05');
INSERT INTO project_tasks (proj_id, task_name, status, due_date, difficulty_score) VALUES (501, 'Design Asset Creation', 'Not Started', '2023-07-01', 4);
INSERT INTO project_tasks (proj_id, task_name, status, due_date, difficulty_score) VALUES (501, 'Social Media Campaign', 'Not Started', '2023-08-01', 6);
UPDATE employees SET salary = salary + 5000 WHERE dept_id = 1;
UPDATE project_details SET priority_level = priority_level + 1 WHERE manager_id = 101;
ALTER TABLE employees ALTER COLUMN first_name TYPE VARCHAR(150);
ALTER TABLE employees ALTER COLUMN last_name TYPE VARCHAR(150);
ALTER TABLE project_details ALTER COLUMN proj_name TYPE VARCHAR(500);
ALTER TABLE company_departments ALTER COLUMN dept_name TYPE VARCHAR(300);
ALTER TABLE employee_assignments ALTER COLUMN role_description TYPE VARCHAR(1000);
INSERT INTO company_departments (dept_id, dept_name, dept_code, office_location, budget_allocation) VALUES (4, 'Sales', 'SLS', 'Building D', 300000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, is_active) VALUES (104, 'Diana', 'Prince', 'diana@company.com', 4, '2022-08-15', 85000, TRUE);
INSERT INTO project_details (proj_id, proj_name, manager_id, start_date, end_date, priority_level, client_contact) VALUES (502, 'Regional Expansion', 104, '2023-09-01', '2024-09-01', 4, 'client3@external.com');
INSERT INTO employee_assignments (emp_id, proj_id, role_description, hours_allocated, assigned_date) VALUES (104, 502, 'Sales Director', 50, '2023-09-05');
INSERT INTO project_tasks (proj_id, task_name, status, due_date, difficulty_score) VALUES (502, 'Market Analysis', 'In Progress', '2023-10-01', 7);
INSERT INTO project_tasks (proj_id, task_name, status, due_date, difficulty_score) VALUES (502, 'Distributor Selection', 'Not Started', '2023-11-01', 9);
UPDATE project_tasks SET difficulty_score = 10 WHERE difficulty_score > 8;
UPDATE employees SET is_active = FALSE WHERE salary < 65000;
ALTER TABLE project_details ADD COLUMN description TEXT;
ALTER TABLE company_departments ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
INSERT INTO company_departments (dept_id, dept_name, dept_code, office_location, budget_allocation) VALUES (5, 'Legal', 'LGL', 'Building E', 100000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, is_active) VALUES (105, 'Edward', 'Norton', 'edward@company.com', 5, '2023-01-20', 110000, TRUE);
INSERT INTO project_details (proj_id, proj_name, manager_id, start_date, end_date, priority_level, client_contact) VALUES (503, 'Compliance Review', 105, '2023-10-01', '2024-01-01', 2, 'legal_dept@company.com');
INSERT INTO employee_assignments (emp_id, proj_id, role_description, hours_allocated, assigned_date) VALUES (105, 503, 'Lead Counsel', 20, '2023-10-05');
INSERT INTO project_tasks (proj_id, task_name, status, due_date, difficulty_score) VALUES (503, 'Audit Documentation', 'Not Started', '2023-11-01', 5);
INSERT INTO project_tasks (proj_id, task_name, status, due_date, difficulty_score) VALUES (503, 'Policy Draft', 'Not Started', '2023-12-01', 6);
UPDATE company_departments SET active_status = TRUE WHERE dept_id IN (1, 2, 3, 4, 5);
UPDATE project_tasks SET status = 'Critical' WHERE due_date < CURRENT_DATE AND status != 'Completed';
UPDATE employees SET salary = salary * 1.05 WHERE salary < 90000;
ALTER TABLE employee_assignments ADD COLUMN project_lead_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE project_tasks ADD COLUMN priority_rank INTEGER DEFAULT 0;
ALTER TABLE project_details ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
INSERT INTO company_departments (dept_id, dept_name, dept_code, office_location, budget_allocation) VALUES (6, 'R&D', 'RD', 'Building F', 1000000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, is_active) VALUES (106, 'Fiona', 'Gallagher', 'fiona@company.com', 6, '2023-02-10', 120000, TRUE);
INSERT INTO project_details (proj_id, proj_name, manager_id, start_date, end_date, priority_level, client_contact) VALUES (504, 'Innovation Lab', 106, '2023-11-01', '2025-11-01', 1, 'innovation@company.com');
INSERT INTO employee_assignments (emp_id, proj_id, role_description, hours_allocated, assigned_date) VALUES (106, 504, 'Lab Lead', 60, '2023-11-05');
INSERT INTO project_tasks (proj_id, task_name, status, due_date, difficulty_score) VALUES (504, 'Prototype Development', 'Not Started', '2024-01-01', 10);
INSERT INTO project_tasks (proj_id, task_name, status, due_date, difficulty_score) VALUES (504, 'Patent Filing', 'Not Started', '2024-02-01', 8);
UPDATE project_tasks SET priority_rank = 1 WHERE difficulty_score >= 8;
UPDATE project_tasks SET priority_rank = 2 WHERE difficulty_score < 8 AND difficulty_score >= 5;
UPDATE project_tasks SET priority_rank = 3 WHERE difficulty_score < 5;
UPDATE employees SET emergency_contact = 'Unknown' WHERE emergency_contact IS NULL;
UPDATE project_details SET is_confidential = TRUE WHERE proj_id = 504;
UPDATE project_details SET description = 'System transition to cloud environment' WHERE proj_id = 500;
UPDATE project_details SET description = 'Marketing overhaul for new product launch' WHERE proj_id = 501;
UPDATE project_details SET description = 'Regional market penetration' WHERE proj_id = 502;
UPDATE project_details SET description = 'Standard internal compliance audit' WHERE proj_id = 503;
UPDATE project_details SET description = 'New technology R&D' WHERE proj_id = 504;
ALTER TABLE employees ALTER COLUMN email SET NOT NULL;
ALTER TABLE company_departments ALTER COLUMN dept_name SET NOT NULL;
ALTER TABLE project_details ALTER COLUMN proj_name SET NOT NULL;
ALTER TABLE project_tasks ALTER COLUMN task_name SET NOT NULL;
ALTER TABLE employees ADD COLUMN last_login_date TIMESTAMP;
ALTER TABLE project_details ADD COLUMN status_code INTEGER DEFAULT 0;
ALTER TABLE employee_assignments ADD COLUMN comments TEXT;
ALTER TABLE company_departments ADD COLUMN head_manager_id INTEGER REFERENCES employees(emp_id);
UPDATE company_departments SET head_manager_id = 101 WHERE dept_id = 1;
UPDATE company_departments SET head_manager_id = 102 WHERE dept_id = 2;
UPDATE company_departments SET head_manager_id = 103 WHERE dept_id = 3;
UPDATE company_departments SET head_manager_id = 104 WHERE dept_id = 4;
UPDATE company_departments SET head_manager_id = 105 WHERE dept_id = 5;
UPDATE company_departments SET head_manager_id = 106 WHERE dept_id = 6;
INSERT INTO project_tasks (proj_id, task_name, status, due_date, difficulty_score) VALUES (500, 'Code Review', 'Not Started', '2023-12-01', 3);
INSERT INTO project_tasks (proj_id, task_name, status, due_date, difficulty_score) VALUES (501, 'Copywriting', 'Not Started', '2023-12-15', 2);
INSERT INTO project_tasks (proj_id, task_name, status, due_date, difficulty_score) VALUES (502, 'Lead Generation', 'Not Started', '2024-01-15', 5);
INSERT INTO project_tasks (proj_id, task_name, status, due_date, difficulty_score) VALUES (503, 'Policy Review', 'Not Started', '2024-01-20', 4);
INSERT INTO project_tasks (proj_id, task_name, status, due_date, difficulty_score) VALUES (504, 'Research Phase', 'Not Started', '2024-03-01', 7);
UPDATE employee_assignments SET comments = 'Standard assignment' WHERE comments IS NULL;
UPDATE project_details SET status_code = 1 WHERE end_date > CURRENT_DATE;
UPDATE project_details SET status_code = 2 WHERE end_date <= CURRENT_DATE;
ALTER TABLE employees RENAME TO staff_directory;
ALTER TABLE staff_directory ADD COLUMN rank_level INTEGER DEFAULT 1;
ALTER TABLE project_details RENAME TO project_management;
ALTER TABLE project_management ADD COLUMN total_budget NUMERIC(15, 2) DEFAULT 0.00;
UPDATE project_management SET total_budget = 100000.00 WHERE proj_id = 500;
UPDATE project_management SET total_budget = 50000.00 WHERE proj_id = 501;
UPDATE project_management SET total_budget = 75000.00 WHERE proj_id = 502;
UPDATE project_management SET total_budget = 25000.00 WHERE proj_id = 503;
UPDATE project_management SET total_budget = 500000.00 WHERE proj_id = 504;
ALTER TABLE project_tasks RENAME TO task_queue;
ALTER TABLE task_queue ADD COLUMN created_by_user VARCHAR(50);
UPDATE task_queue SET created_by_user = 'system_admin';
ALTER TABLE company_departments ADD COLUMN parent_dept_id INTEGER REFERENCES company_departments(dept_id);
ALTER TABLE company_departments ADD COLUMN is_virtual BOOLEAN DEFAULT FALSE;
ALTER TABLE company_departments RENAME TO org_units;
UPDATE org_units SET is_virtual = FALSE WHERE dept_id IN (1, 2, 3, 4, 5, 6);
ALTER TABLE employee_assignments RENAME TO staff_workload;
ALTER TABLE staff_workload ADD COLUMN completion_status INTEGER DEFAULT 0;
ALTER TABLE staff_workload ADD COLUMN priority_override BOOLEAN DEFAULT FALSE;
UPDATE staff_workload SET completion_status = 1 WHERE assigned_date < '2023-06-01';
UPDATE staff_workload SET completion_status = 0 WHERE assigned_date >= '2023-06-01';
ALTER TABLE staff_workload RENAME COLUMN hours_allocated TO weekly_hours;
ALTER TABLE task_queue RENAME COLUMN task_name TO action_item;
ALTER TABLE task_queue RENAME COLUMN difficulty_score TO complexity_index;
ALTER TABLE staff_directory RENAME COLUMN first_name TO given_name;
ALTER TABLE staff_directory RENAME COLUMN last_name TO surname;
ALTER TABLE project_management RENAME COLUMN proj_name TO project_title;
ALTER TABLE project_management RENAME COLUMN client_contact TO account_owner;
UPDATE org_units SET parent_dept_id = 1 WHERE dept_id IN (6);
UPDATE org_units SET parent_dept_id = NULL WHERE dept_id IN (1, 2, 3, 4, 5);
INSERT INTO org_units (dept_id, dept_name, dept_code, office_location, budget_allocation) VALUES (7, 'Support', 'SPT', 'Building G', 50000.00);
INSERT INTO staff_directory (emp_id, given_name, surname, email, dept_id, hire_date, salary, is_active) VALUES (107, 'George', 'Harris', 'george@company.com', 7, '2023-09-01', 55000, TRUE);
INSERT INTO project_management (proj_id, project_title, manager_id, start_date, end_date, priority_level, account_owner) VALUES (505, 'Helpdesk Setup', 107, '2023-12-01', '2024-06-01', 2, 'support@company.com');
INSERT INTO staff_workload (emp_id, proj_id, role_description, weekly_hours, assigned_date) VALUES (107, 505, 'Helpdesk Lead', 40, '2023-12-05');
INSERT INTO task_queue (proj_id, action_item, status, due_date, complexity_index) VALUES (505, 'Ticket System Install', 'Not Started', '2024-01-01', 5);
INSERT INTO task_queue (proj_id, action_item, status, due_date, complexity_index) VALUES (505, 'FAQ Writing', 'Not Started', '2024-01-15', 3);
UPDATE staff_directory SET rank_level = 2 WHERE salary > 80000;
UPDATE staff_directory SET rank_level = 3 WHERE salary > 100000;
UPDATE staff_directory SET rank_level = 1 WHERE salary <= 80000;
UPDATE task_queue SET complexity_index = 10 WHERE complexity_index > 10;
UPDATE project_management SET total_budget = total_budget * 1.1 WHERE priority_level = 1;
UPDATE org_units SET active_status = TRUE WHERE budget_allocation > 0;
ALTER TABLE org_units ADD COLUMN region_code CHAR(3);
UPDATE org_units SET region_code = 'USA';
ALTER TABLE staff_directory ADD COLUMN social_security_number VARCHAR(20);
ALTER TABLE staff_directory ADD COLUMN pension_fund_id VARCHAR(50);
ALTER TABLE project_management ADD COLUMN quality_assurance_passed BOOLEAN DEFAULT FALSE;
ALTER TABLE task_queue ADD COLUMN resource_dependency TEXT;
ALTER TABLE staff_workload ADD COLUMN performance_rating NUMERIC(3, 2);
UPDATE staff_workload SET performance_rating = 0.00;
UPDATE project_management SET quality_assurance_passed = TRUE WHERE end_date < CURRENT_DATE;
UPDATE task_queue SET resource_dependency = 'None' WHERE resource_dependency IS NULL;
UPDATE staff_directory SET pension_fund_id = 'P-' || emp_id::TEXT;
INSERT INTO staff_directory (emp_id, given_name, surname, email, dept_id, hire_date, salary, is_active) VALUES (108, 'Hannah', 'Abbott', 'hannah@company.com', 2, '2023-10-01', 72000, TRUE);
INSERT INTO staff_workload (emp_id, proj_id, role_description, weekly_hours, assigned_date) VALUES (108, 505, 'Staff Support', 20, '2023-10-05');
ALTER TABLE staff_workload ALTER COLUMN performance_rating SET DEFAULT 0.00;
ALTER TABLE staff_workload ADD COLUMN is_audited BOOLEAN DEFAULT FALSE;
ALTER TABLE task_queue ADD COLUMN impact_factor INTEGER DEFAULT 1;
UPDATE task_queue SET impact_factor = complexity_index * 2;
ALTER TABLE project_management ADD COLUMN launch_phase VARCHAR(50) DEFAULT 'Concept';
UPDATE project_management SET launch_phase = 'Development' WHERE start_date < CURRENT_DATE;
ALTER TABLE org_units ADD COLUMN capacity_limit INTEGER DEFAULT 100;
UPDATE org_units SET capacity_limit = 500 WHERE dept_id = 1;
UPDATE org_units SET capacity_limit = 200 WHERE dept_id IN (2, 3, 4, 5, 6, 7);
ALTER TABLE staff_directory ADD COLUMN preferred_language VARCHAR(20) DEFAULT 'English';
ALTER TABLE project_management ADD COLUMN risk_rating VARCHAR(20) DEFAULT 'Low';
UPDATE project_management SET risk_rating = 'High' WHERE priority_level >= 4;
UPDATE project_management SET risk_rating = 'Medium' WHERE priority_level = 3;
UPDATE project_management SET risk_rating = 'Low' WHERE priority_level <= 2;
ALTER TABLE task_queue ADD COLUMN estimated_man_hours INTEGER;
UPDATE task_queue SET estimated_man_hours = complexity_index * 10;
ALTER TABLE staff_workload ADD COLUMN supervisor_id INTEGER REFERENCES staff_directory(emp_id);
UPDATE staff_workload SET supervisor_id = 101 WHERE emp_id IN (101, 102, 103, 104, 105, 106, 107, 108);
ALTER TABLE org_units ADD COLUMN security_clearance_level INTEGER DEFAULT 1;
UPDATE org_units SET security_clearance_level = 5 WHERE dept_name = 'Engineering';
ALTER TABLE staff_directory ADD COLUMN clearance_level INTEGER DEFAULT 1;
UPDATE staff_directory SET clearance_level = 5 WHERE dept_id = 1;
UPDATE staff_directory SET clearance_level = 2 WHERE dept_id != 1;
ALTER TABLE project_management ADD COLUMN last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE task_queue ADD COLUMN last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE staff_workload ADD COLUMN last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE org_units ADD COLUMN last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE staff_directory ADD COLUMN last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP;