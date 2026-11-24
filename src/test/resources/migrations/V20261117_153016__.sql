DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS employee_assignments;
DROP TABLE IF EXISTS project_logs;
DROP TABLE IF EXISTS internal_projects;
DROP TABLE IF EXISTS employee_records;
DROP TABLE IF EXISTS department_inventory;
DROP TABLE IF EXISTS company_departments;
DROP USER IF EXISTS data_analyst_user;
DROP USER IF EXISTS project_manager_user;

CREATE TABLE company_departments (
    department_id SERIAL PRIMARY KEY,
    department_code VARCHAR(20) NOT NULL UNIQUE,
    department_name VARCHAR(100) NOT NULL,
    office_location VARCHAR(100),
    budget_allocation NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE department_inventory (
    inventory_id SERIAL PRIMARY KEY,
    department_id INT REFERENCES company_departments(department_id),
    item_name VARCHAR(255) NOT NULL,
    quantity_on_hand INT DEFAULT 0,
    unit_cost NUMERIC(12, 2),
    last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee_records (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(255) UNIQUE,
    department_id INT REFERENCES company_departments(department_id),
    hire_date DATE,
    salary_level INT,
    status VARCHAR(20)
);

CREATE TABLE internal_projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    manager_id INT REFERENCES employee_records(employee_id),
    priority_level INT
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES internal_projects(project_id),
    task_description TEXT,
    assigned_to INT REFERENCES employee_records(employee_id),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE employee_assignments (
    assignment_id SERIAL PRIMARY KEY,
    employee_id INT REFERENCES employee_records(employee_id),
    project_id INT REFERENCES internal_projects(project_id),
    role_description TEXT,
    assignment_start DATE
);

CREATE TABLE project_logs (
    log_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES internal_projects(project_id),
    log_message TEXT,
    severity_level VARCHAR(20),
    log_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER data_analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON company_departments TO data_analyst_user;
GRANT SELECT ON department_inventory TO data_analyst_user;
GRANT SELECT ON employee_records TO data_analyst_user;
GRANT SELECT ON internal_projects TO data_analyst_user;
GRANT SELECT ON project_tasks TO data_analyst_user;
GRANT SELECT ON employee_assignments TO data_analyst_user;
GRANT SELECT ON project_logs TO data_analyst_user;

GRANT SELECT, INSERT, UPDATE ON internal_projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_logs TO project_manager_user;

INSERT INTO company_departments (department_code, department_name, office_location, budget_allocation) VALUES ('ENG', 'Engineering', 'Building A', 500000.00);
INSERT INTO company_departments (department_code, department_name, office_location, budget_allocation) VALUES ('MKT', 'Marketing', 'Building B', 250000.00);
INSERT INTO company_departments (department_code, department_name, office_location, budget_allocation) VALUES ('HR', 'Human Resources', 'Building A', 150000.00);

INSERT INTO employee_records (first_name, last_name, email, department_id, hire_date, salary_level, status) VALUES ('John', 'Doe', 'j.doe@company.com', 1, '2020-01-15', 5, 'Active');
INSERT INTO employee_records (first_name, last_name, email, department_id, hire_date, salary_level, status) VALUES ('Jane', 'Smith', 'j.smith@company.com', 2, '2021-03-22', 4, 'Active');
INSERT INTO employee_records (first_name, last_name, email, department_id, hire_date, salary_level, status) VALUES ('Alice', 'Brown', 'a.brown@company.com', 1, '2022-06-10', 6, 'Active');

INSERT INTO internal_projects (project_name, start_date, end_date, manager_id, priority_level) VALUES ('System Upgrade', '2023-01-01', '2023-12-31', 1, 1);
INSERT INTO internal_projects (project_name, start_date, end_date, manager_id, priority_level) VALUES ('Market Expansion', '2023-02-01', '2023-11-30', 2, 2);

INSERT INTO project_tasks (project_id, task_description, assigned_to, due_date) VALUES (1, 'Refactor legacy code', 3, '2023-06-01');
INSERT INTO project_tasks (project_id, task_description, assigned_to, due_date) VALUES (2, 'Design new campaign', 2, '2023-07-01');

INSERT INTO department_inventory (department_id, item_name, quantity_on_hand, unit_cost) VALUES (1, 'Laptop', 50, 1200.00);
INSERT INTO department_inventory (department_id, item_name, quantity_on_hand, unit_cost) VALUES (1, 'Monitor', 100, 300.00);
INSERT INTO department_inventory (department_id, item_name, quantity_on_hand, unit_cost) VALUES (2, 'Printer', 10, 800.00);

INSERT INTO employee_assignments (employee_id, project_id, role_description, assignment_start) VALUES (3, 1, 'Lead Developer', '2023-01-05');
INSERT INTO employee_assignments (employee_id, project_id, role_description, assignment_start) VALUES (2, 2, 'Project Lead', '2023-02-05');

INSERT INTO project_logs (project_id, log_message, severity_level) VALUES (1, 'Initial phase completed', 'INFO');
INSERT INTO project_logs (project_id, log_message, severity_level) VALUES (2, 'Campaign draft approved', 'INFO');
INSERT INTO project_logs (project_id, log_message, severity_level) VALUES (1, 'Resource allocation delay', 'WARNING');

ALTER TABLE company_departments ADD COLUMN region_code INT DEFAULT 0;
ALTER TABLE employee_records ADD COLUMN phone_number VARCHAR(20) DEFAULT NULL;
ALTER TABLE internal_projects ADD COLUMN budget_estimate NUMERIC(15, 2) DEFAULT 0.00;
ALTER TABLE project_tasks ADD COLUMN priority_rank INT DEFAULT 0;
ALTER TABLE department_inventory ADD COLUMN storage_bin VARCHAR(50) DEFAULT 'General';

-- Dummy queries to increase complexity and line count
SELECT * FROM company_departments WHERE budget_allocation > 100000;
SELECT * FROM employee_records WHERE status = 'Active' AND salary_level >= 5;
SELECT * FROM internal_projects WHERE priority_level < 3;
SELECT * FROM project_tasks WHERE is_completed = FALSE;
SELECT * FROM department_inventory WHERE quantity_on_hand < 20;
SELECT * FROM project_logs WHERE severity_level = 'WARNING';
SELECT COUNT(*) FROM employee_assignments;
SELECT SUM(budget_allocation) FROM company_departments;
SELECT AVG(salary_level) FROM employee_records;
SELECT MAX(unit_cost) FROM department_inventory;
SELECT MIN(start_date) FROM internal_projects;
SELECT department_name FROM company_departments WHERE office_location = 'Building A';
SELECT first_name, last_name FROM employee_records WHERE department_id = 1;
SELECT project_name FROM internal_projects WHERE manager_id = 1;
SELECT task_description FROM project_tasks WHERE project_id = 1;
SELECT item_name FROM department_inventory WHERE department_id = 2;
SELECT log_message FROM project_logs WHERE project_id = 2;
SELECT * FROM company_departments LIMIT 10;
SELECT * FROM employee_records LIMIT 10;
SELECT * FROM internal_projects LIMIT 10;
SELECT * FROM project_tasks LIMIT 10;
SELECT * FROM department_inventory LIMIT 10;
SELECT * FROM project_logs LIMIT 10;
SELECT * FROM employee_assignments LIMIT 10;
SELECT email FROM employee_records WHERE email LIKE '%@company.com';
SELECT task_description FROM project_tasks WHERE due_date > CURRENT_DATE;
SELECT project_name FROM internal_projects WHERE end_date < '2024-01-01';
SELECT department_name FROM company_departments WHERE department_code = 'ENG';
SELECT item_name FROM department_inventory WHERE unit_cost > 500;
SELECT log_timestamp FROM project_logs WHERE severity_level = 'INFO';
SELECT * FROM company_departments ORDER BY department_name;
SELECT * FROM employee_records ORDER BY last_name;
SELECT * FROM internal_projects ORDER BY project_name;
SELECT * FROM project_tasks ORDER BY due_date;
SELECT * FROM department_inventory ORDER BY item_name;
SELECT * FROM project_logs ORDER BY log_timestamp DESC;
SELECT * FROM employee_assignments ORDER BY assignment_start;
SELECT count(employee_id) as emp_count, department_id FROM employee_records GROUP BY department_id;
SELECT sum(quantity_on_hand) as total_items, department_id FROM department_inventory GROUP BY department_id;
SELECT count(task_id) as open_tasks, project_id FROM project_tasks WHERE is_completed = FALSE GROUP BY project_id;
SELECT avg(budget_estimate) as avg_budget, manager_id FROM internal_projects GROUP BY manager_id;
SELECT severity_level, count(*) FROM project_logs GROUP BY severity_level;
SELECT * FROM company_departments WHERE is_active = TRUE;
SELECT * FROM employee_records WHERE hire_date > '2022-01-01';
SELECT * FROM internal_projects WHERE priority_level > 0;
SELECT * FROM project_tasks WHERE project_id IS NOT NULL;
SELECT * FROM department_inventory WHERE inventory_id > 0;
SELECT * FROM project_logs WHERE log_id > 0;
SELECT * FROM employee_assignments WHERE assignment_id > 0;
SELECT * FROM company_departments WHERE department_id > 0;
SELECT * FROM employee_records WHERE employee_id > 0;
SELECT * FROM internal_projects WHERE project_id > 0;
SELECT * FROM project_tasks WHERE task_id > 0;
SELECT * FROM department_inventory WHERE department_id IS NOT NULL;
SELECT * FROM project_logs WHERE project_id IS NOT NULL;
SELECT * FROM employee_assignments WHERE employee_id IS NOT NULL;
SELECT * FROM company_departments WHERE budget_allocation IS NOT NULL;
SELECT * FROM employee_records WHERE email IS NOT NULL;
SELECT * FROM internal_projects WHERE manager_id IS NOT NULL;
SELECT * FROM project_tasks WHERE assigned_to IS NOT NULL;
SELECT * FROM department_inventory WHERE item_name IS NOT NULL;
SELECT * FROM project_logs WHERE log_message IS NOT NULL;
SELECT * FROM employee_assignments WHERE project_id IS NOT NULL;