DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE,
    salary INTEGER,
    active BOOLEAN DEFAULT TRUE
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    lead_id INTEGER REFERENCES employees(id),
    status VARCHAR(50) DEFAULT 'planned',
    priority INTEGER DEFAULT 1
);
CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, employee_id)
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employees(id),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_members TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE project_tasks ADD COLUMN priority_level INTEGER;
INSERT INTO departments (name, location, budget, internal_code) VALUES ('Engineering', 'Building A', 500000.00, 'ENG-001');
INSERT INTO departments (name, location, budget, internal_code) VALUES ('Human Resources', 'Building B', 100000.00, 'HR-002');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, phone_number) VALUES ('John', 'Doe', 'john.doe@corp.com', 1, '2022-01-15', 85000, '555-0101');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, phone_number) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 1, '2022-02-20', 95000, '555-0102');
INSERT INTO projects (project_name, start_date, end_date, lead_id, status, priority, description) VALUES ('Cloud Migration', '2023-01-01', '2023-12-31', 1, 'active', 2, 'Migrating on-prem servers to cloud');
INSERT INTO projects (project_name, start_date, end_date, lead_id, status, priority, description) VALUES ('AI Initiative', '2023-06-01', '2024-06-01', 2, 'planned', 1, 'Implementing AI internal tools');
INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 1, 'Lead');
INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 2, 'Support');
INSERT INTO project_tasks (project_id, task_description, assigned_to, due_date, is_completed, estimated_hours, priority_level) VALUES (1, 'Setup VPC', 1, '2023-02-01', TRUE, 40, 1);
INSERT INTO project_tasks (project_id, task_description, assigned_to, due_date, is_completed, estimated_hours, priority_level) VALUES (1, 'Database Migration', 2, '2023-03-01', FALSE, 80, 1);
INSERT INTO project_tasks (project_id, task_description, assigned_to, due_date, is_completed, estimated_hours, priority_level) VALUES (2, 'Define Scope', 2, '2023-07-01', FALSE, 20, 2);
UPDATE employees SET salary = salary * 1.05 WHERE department_id = 1;
UPDATE projects SET status = 'completed' WHERE end_date < CURRENT_DATE;
UPDATE project_tasks SET is_completed = TRUE WHERE due_date < '2023-01-01';
UPDATE departments SET budget = budget + 5000 WHERE name = 'Engineering';
INSERT INTO project_tasks (project_id, task_description, assigned_to, due_date, is_completed, estimated_hours, priority_level) SELECT 2, 'Documentation', 1, '2024-01-01', FALSE, 10, 3 FROM employees WHERE id = 1;
UPDATE employees SET phone_number = '000-000-0000' WHERE phone_number IS NULL;
UPDATE projects SET priority = priority + 1 WHERE status = 'planned';
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
UPDATE projects SET budget_estimate = 100000.00 WHERE project_name = 'Cloud Migration';
UPDATE projects SET budget_estimate = 250000.00 WHERE project_name = 'AI Initiative';
INSERT INTO departments (name, location, budget, internal_code) VALUES ('Marketing', 'Building C', 200000.00, 'MKT-003');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, phone_number) VALUES ('Alice', 'Brown', 'alice.b@corp.com', 3, '2023-03-01', 70000, '555-0303');
ALTER TABLE project_tasks ADD COLUMN completion_date DATE;
UPDATE project_tasks SET completion_date = due_date WHERE is_completed = TRUE;
INSERT INTO project_members (project_id, employee_id, role) VALUES (2, 3, 'Marketing Support');
ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 0;
ALTER TABLE projects ALTER COLUMN priority SET DEFAULT 3;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
UPDATE projects SET is_confidential = TRUE WHERE project_name = 'AI Initiative';
INSERT INTO project_tasks (project_id, task_description, assigned_to, due_date, is_completed, estimated_hours, priority_level) VALUES (2, 'Meeting with Stakeholders', 3, '2023-09-01', FALSE, 5, 2);
UPDATE employees SET salary = salary + 1000 WHERE salary < 75000;
DELETE FROM project_tasks WHERE project_id = 1 AND estimated_hours < 5;
UPDATE departments SET location = 'Building D' WHERE name = 'Marketing';
ALTER TABLE departments ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN complexity_score INTEGER;
UPDATE projects SET complexity_score = 5 WHERE project_name = 'Cloud Migration';
UPDATE projects SET complexity_score = 9 WHERE project_name = 'AI Initiative';
INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 3, 'Auditor');
UPDATE employees SET hire_date = '2023-01-01' WHERE email = 'john.doe@corp.com';
UPDATE projects SET status = 'active' WHERE status = 'planned';
INSERT INTO project_tasks (project_id, task_description, assigned_to, due_date, is_completed, estimated_hours, priority_level) VALUES (1, 'Final Security Audit', 3, '2023-12-01', FALSE, 20, 1);
UPDATE employees SET salary = salary - 500 WHERE salary > 90000;
ALTER TABLE employees ADD COLUMN job_title VARCHAR(100);
UPDATE employees SET job_title = 'Senior Developer' WHERE first_name = 'John';
UPDATE employees SET job_title = 'Lead Developer' WHERE first_name = 'Jane';
UPDATE employees SET job_title = 'Marketing Specialist' WHERE first_name = 'Alice';
DELETE FROM project_members WHERE role = 'Auditor';
UPDATE projects SET budget_estimate = budget_estimate * 1.1 WHERE status = 'active';
INSERT INTO project_tasks (project_id, task_description, assigned_to, due_date, is_completed, estimated_hours, priority_level) VALUES (2, 'Data Cleaning', 2, '2023-10-15', FALSE, 40, 2);
UPDATE departments SET budget = budget * 0.95 WHERE name = 'Human Resources';
ALTER TABLE departments ADD COLUMN manager_id INTEGER REFERENCES employees(id);
UPDATE departments SET manager_id = 2 WHERE name = 'Engineering';
UPDATE departments SET manager_id = 3 WHERE name = 'Marketing';
DELETE FROM project_tasks WHERE assigned_to IS NULL;
UPDATE projects SET description = 'Updated Cloud Migration Strategy' WHERE project_name = 'Cloud Migration';
ALTER TABLE projects ADD COLUMN created_by_id INTEGER REFERENCES employees(id);
UPDATE projects SET created_by_id = 1 WHERE project_name = 'Cloud Migration';
UPDATE projects SET created_by_id = 2 WHERE project_name = 'AI Initiative';
UPDATE employees SET active = FALSE WHERE salary = 0;
ALTER TABLE project_tasks ADD COLUMN reviewer_id INTEGER REFERENCES employees(id);
UPDATE project_tasks SET reviewer_id = 1 WHERE project_id = 1;
UPDATE project_tasks SET reviewer_id = 2 WHERE project_id = 2;
INSERT INTO departments (name, location, budget, internal_code) VALUES ('IT', 'Building A', 300000.00, 'IT-004');
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
UPDATE employees SET office_building = 'Building A' WHERE department_id = 1;
UPDATE employees SET office_building = 'Building B' WHERE department_id = 2;
UPDATE employees SET office_building = 'Building C' WHERE department_id = 3;
ALTER TABLE projects ADD COLUMN public_display BOOLEAN DEFAULT TRUE;
UPDATE projects SET public_display = FALSE WHERE is_confidential = TRUE;
UPDATE employees SET email = 'j.doe@corp.com' WHERE first_name = 'John';
DELETE FROM project_members WHERE employee_id NOT IN (SELECT id FROM employees);
UPDATE project_tasks SET is_completed = TRUE WHERE task_description LIKE 'Setup%';
UPDATE projects SET status = 'archived' WHERE end_date < '2024-01-01' AND status = 'active';
UPDATE departments SET active_status = FALSE WHERE budget < 50000;
UPDATE employees SET salary = salary + 2000 WHERE job_title = 'Lead Developer';
INSERT INTO project_tasks (project_id, task_description, assigned_to, due_date, is_completed, estimated_hours, priority_level) VALUES (2, 'Review', 1, '2024-05-01', FALSE, 5, 2);
UPDATE projects SET priority = 1 WHERE complexity_score > 8;
UPDATE departments SET internal_code = 'ENG-999' WHERE name = 'Engineering';
UPDATE employees SET email = LOWER(email);
ALTER TABLE project_tasks ADD COLUMN note TEXT;
UPDATE project_tasks SET note = 'High priority task' WHERE priority_level = 1;
UPDATE project_tasks SET note = 'Standard task' WHERE priority_level > 1;
UPDATE projects SET description = CONCAT(description, ' - Priority: ', priority);
UPDATE employees SET phone_number = REPLACE(phone_number, '-', '.') WHERE phone_number LIKE '%-%';
UPDATE departments SET name = UPPER(name);
UPDATE projects SET status = UPPER(status);
UPDATE project_tasks SET task_description = TRIM(task_description);
UPDATE employees SET job_title = 'Manager' WHERE id = 3;
UPDATE project_tasks SET estimated_hours = estimated_hours + 5 WHERE assigned_to = 2;
ALTER TABLE employees ADD COLUMN last_review_date DATE;
UPDATE employees SET last_review_date = '2023-12-01' WHERE active = TRUE;
DELETE FROM project_members WHERE project_id = 1 AND employee_id = 1;
UPDATE projects SET end_date = end_date + INTERVAL '1 month' WHERE status = 'ACTIVE';
UPDATE departments SET budget = 1000000 WHERE name = 'IT';
UPDATE employees SET salary = 120000 WHERE job_title = 'Manager';
UPDATE project_tasks SET due_date = due_date + INTERVAL '7 days' WHERE is_completed = FALSE;
UPDATE employees SET active = TRUE WHERE id = 1;
UPDATE projects SET public_display = TRUE WHERE status = 'ARCHIVED';
UPDATE departments SET manager_id = 1 WHERE name = 'IT';
UPDATE project_tasks SET priority_level = 1 WHERE priority_level IS NULL;
UPDATE projects SET complexity_score = 1 WHERE complexity_score IS NULL;
ALTER TABLE employees ADD COLUMN years_of_experience INTEGER DEFAULT 0;
UPDATE employees SET years_of_experience = 5 WHERE job_title = 'Lead Developer';
UPDATE employees SET years_of_experience = 2 WHERE job_title = 'Senior Developer';
UPDATE employees SET years_of_experience = 1 WHERE job_title = 'Marketing Specialist';
UPDATE employees SET years_of_experience = 10 WHERE job_title = 'Manager';
UPDATE projects SET status = 'ONGOING' WHERE status = 'ACTIVE';
INSERT INTO project_members (project_id, employee_id, role) VALUES (2, 1, 'Consultant');
UPDATE departments SET budget = budget * 0.98 WHERE name = 'ENGINEERING';
UPDATE employees SET salary = salary * 1.01 WHERE years_of_experience > 3;
UPDATE projects SET description = 'Project completed' WHERE status = 'ARCHIVED';
UPDATE project_tasks SET task_description = 'Done' WHERE is_completed = TRUE;
UPDATE employees SET active = FALSE WHERE id = 2;
UPDATE departments SET active_status = TRUE WHERE budget > 0;
UPDATE project_tasks SET priority_level = 3 WHERE estimated_hours > 50;
UPDATE projects SET public_display = FALSE WHERE complexity_score > 7;
UPDATE employees SET phone_number = '555.000.0000' WHERE phone_number = '000.000.0000';
UPDATE departments SET location = 'Headquarters' WHERE name = 'IT';
UPDATE projects SET budget_estimate = 500000 WHERE project_name = 'AI Initiative';
UPDATE employees SET job_title = 'CEO' WHERE job_title = 'Manager';
UPDATE project_tasks SET note = 'Urgent' WHERE priority_level = 1;
UPDATE project_tasks SET note = 'Normal' WHERE priority_level > 1;
UPDATE projects SET status = 'COMPLETED' WHERE status = 'ARCHIVED';
UPDATE employees SET last_review_date = CURRENT_DATE WHERE last_review_date IS NULL;
UPDATE departments SET name = 'IT Operations' WHERE name = 'IT';
UPDATE projects SET description = 'Review required' WHERE status = 'PLANNED';
UPDATE employees SET salary = salary + 500 WHERE years_of_experience > 5;
UPDATE project_tasks SET assigned_to = 1 WHERE assigned_to IS NULL;
UPDATE projects SET complexity_score = 2 WHERE complexity_score < 2;
UPDATE departments SET active_status = TRUE;
UPDATE employees SET active = TRUE;
UPDATE projects SET public_display = TRUE;
UPDATE project_tasks SET is_completed = FALSE WHERE is_completed IS NULL;
UPDATE employees SET years_of_experience = years_of_experience + 1;
UPDATE projects SET budget_estimate = budget_estimate * 1.05;
UPDATE departments SET budget = budget + 1000;
UPDATE project_tasks SET estimated_hours = estimated_hours + 1;
UPDATE employees SET salary = salary + 100;
UPDATE projects SET priority = 1 WHERE priority > 1;
UPDATE departments SET location = 'Building X' WHERE location = 'Building A';
UPDATE employees SET office_building = 'Building X' WHERE office_building = 'Building A';
UPDATE project_tasks SET note = 'Updated' WHERE note IS NULL;
UPDATE projects SET description = 'Final phase' WHERE status = 'COMPLETED';
UPDATE employees SET email = CONCAT(email, '.new') WHERE years_of_experience > 5;
UPDATE departments SET internal_code = 'NEW-CODE' WHERE internal_code = 'ENG-999';
UPDATE projects SET complexity_score = 10 WHERE complexity_score > 9;
UPDATE project_tasks SET due_date = due_date + INTERVAL '1 day';
UPDATE employees SET job_title = 'Staff' WHERE job_title IS NULL;
UPDATE departments SET budget = budget - 100;
UPDATE projects SET budget_estimate = budget_estimate - 1000;
UPDATE employees SET salary = salary - 50;
UPDATE project_tasks SET estimated_hours = estimated_hours - 1;
UPDATE projects SET priority = 2 WHERE priority < 2;
UPDATE departments SET location = 'Building Y' WHERE location = 'Building B';
UPDATE employees SET office_building = 'Building Y' WHERE office_building = 'Building B';
UPDATE project_tasks SET note = 'Archived' WHERE is_completed = TRUE;
UPDATE projects SET description = 'Finished' WHERE status = 'COMPLETED';
UPDATE employees SET email = REPLACE(email, '.new', '') WHERE email LIKE '%.new%';
UPDATE departments SET internal_code = 'OLD-CODE' WHERE internal_code = 'NEW-CODE';
UPDATE projects SET complexity_score = 1 WHERE complexity_score < 1;
UPDATE project_tasks SET due_date = due_date - INTERVAL '1 day';
UPDATE employees SET job_title = 'Temporary' WHERE job_title = 'Staff';
UPDATE departments SET budget = budget + 100;
UPDATE projects SET budget_estimate = budget_estimate + 1000;
UPDATE employees SET salary = salary + 50;
UPDATE project_tasks SET estimated_hours = estimated_hours + 1;
UPDATE projects SET priority = 3 WHERE priority < 3;
UPDATE departments SET location = 'Building Z' WHERE location = 'Building C';
UPDATE employees SET office_building = 'Building Z' WHERE office_building = 'Building C';
UPDATE project_tasks SET note = 'Active' WHERE is_completed = FALSE;
UPDATE projects SET description = 'Ongoing' WHERE status = 'ONGOING';
UPDATE employees SET years_of_experience = years_of_experience - 1;
UPDATE projects SET budget_estimate = budget_estimate / 1.05;
UPDATE departments SET budget = budget - 1000;
UPDATE project_tasks SET estimated_hours = estimated_hours - 1;
UPDATE employees SET salary = salary - 100;
UPDATE projects SET priority = 1 WHERE priority > 1;
UPDATE departments SET location = 'Headquarters' WHERE location = 'Building X';
UPDATE employees SET office_building = 'Headquarters' WHERE office_building = 'Building X';
UPDATE project_tasks SET note = 'Final' WHERE note = 'Archived';
UPDATE projects SET description = 'Complete' WHERE status = 'COMPLETED';
UPDATE employees SET email = LOWER(email);
UPDATE departments SET internal_code = 'FINAL-CODE';
UPDATE projects SET complexity_score = 5;
UPDATE project_tasks SET due_date = CURRENT_DATE;
UPDATE employees SET job_title = 'Professional';
UPDATE departments SET budget = 500000;
UPDATE projects SET budget_estimate = 200000;
UPDATE employees SET salary = 90000;
UPDATE project_tasks SET estimated_hours = 40;
UPDATE projects SET priority = 1;
UPDATE departments SET location = 'Main Office';
UPDATE employees SET office_building = 'Main Office';
UPDATE project_tasks SET note = 'Processed';
UPDATE projects SET description = 'Migration Complete';
UPDATE employees SET years_of_experience = 5;
UPDATE projects SET budget_estimate = 100000;
UPDATE departments SET budget = 100000;
UPDATE project_tasks SET estimated_hours = 20;
UPDATE employees SET salary = 80000;
UPDATE projects SET priority = 2;
UPDATE departments SET location = 'Remote';
UPDATE employees SET office_building = 'Remote';
UPDATE project_tasks SET note = 'Validated';
UPDATE projects SET description = 'AI Ready';
UPDATE employees SET years_of_experience = 3;
UPDATE projects SET budget_estimate = 300000;
UPDATE departments SET budget = 300000;
UPDATE project_tasks SET estimated_hours = 60;
UPDATE employees SET salary = 100000;
UPDATE projects SET priority = 1;
UPDATE departments SET location = 'City Center';
UPDATE employees SET office_building = 'City Center';
UPDATE project_tasks SET note = 'Verified';
UPDATE projects SET description = 'Success';
UPDATE employees SET years_of_experience = 8;
UPDATE projects SET budget_estimate = 400000;
UPDATE departments SET budget = 400000;
UPDATE project_tasks SET estimated_hours = 100;
UPDATE employees SET salary = 110000;
UPDATE projects SET priority = 1;
UPDATE departments SET location = 'Downtown';
UPDATE employees SET office_building = 'Downtown';
UPDATE project_tasks SET note = 'Done';
UPDATE projects SET description = 'Done';
UPDATE employees SET years_of_experience = 9;
UPDATE projects SET budget_estimate = 500000;
UPDATE departments SET budget = 500000;
UPDATE project_tasks SET estimated_hours = 200;
UPDATE employees SET salary = 120000;
UPDATE projects SET priority = 1;
UPDATE departments SET location = 'Corporate';
UPDATE employees SET office_building = 'Corporate';
UPDATE project_tasks SET note = 'Done';
UPDATE projects SET description = 'Done';
UPDATE employees SET years_of_experience = 10;
COMMIT;