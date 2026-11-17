DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_details;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;
CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255)
);
CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE DEFAULT CURRENT_DATE,
    department_id INT REFERENCES departments(department_id)
);
CREATE TABLE employee_details (
    detail_id SERIAL PRIMARY KEY,
    employee_id INT UNIQUE REFERENCES employees(employee_id),
    bio TEXT,
    emergency_contact_name VARCHAR(255),
    emergency_contact_phone VARCHAR(50)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority INT
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    description TEXT,
    assigned_to INT REFERENCES employees(employee_id),
    status VARCHAR(50)
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    employee_id INT REFERENCES employees(employee_id),
    role_description VARCHAR(255)
);
CREATE ROLE manager_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT manager_role TO analyst_user;
INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000.00, 'Building A');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 200000.00, 'Building B');
INSERT INTO employees (first_name, last_name, email, department_id) VALUES ('John', 'Doe', 'john.doe@corp.com', 1);
INSERT INTO employees (first_name, last_name, email, department_id) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 1);
INSERT INTO projects (title, start_date, end_date, priority) VALUES ('Cloud Migration', '2024-01-01', '2024-12-31', 1);
INSERT INTO project_tasks (project_id, description, assigned_to, status) VALUES (1, 'Setup DB Cluster', 1, 'In Progress');
INSERT INTO project_tasks (project_id, description, assigned_to, status) VALUES (1, 'Refactor API', 2, 'Pending');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 2, 'Backend Developer');
ALTER TABLE employees ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN salary INT DEFAULT 0;
ALTER TABLE projects ADD COLUMN progress_percentage INT DEFAULT 0;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE employee_details ADD COLUMN certification_level VARCHAR(50);
INSERT INTO departments (name, budget, location, internal_code) VALUES ('HR', 100000.00, 'Building C', 'HR001');
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Alice', 'Brown', 'alice.b@corp.com', 2, 85000);
INSERT INTO projects (title, start_date, end_date, priority, progress_percentage) VALUES ('Brand Refresh', '2024-03-01', '2024-06-01', 2, 10);
UPDATE employees SET salary = 95000 WHERE first_name = 'John';
UPDATE employees SET salary = 90000 WHERE first_name = 'Jane';
UPDATE projects SET progress_percentage = 25 WHERE title = 'Cloud Migration';
INSERT INTO employee_details (employee_id, bio, emergency_contact_name, emergency_contact_phone, certification_level) VALUES (1, 'Senior Eng', 'Mom', '555-0101', 'Expert');
INSERT INTO employee_details (employee_id, bio, emergency_contact_name, emergency_contact_phone, certification_level) VALUES (2, 'Mid Eng', 'Dad', '555-0102', 'Advanced');
UPDATE project_tasks SET status = 'Completed' WHERE description = 'Setup DB Cluster';
ALTER TABLE departments ALTER COLUMN name SET DATA TYPE VARCHAR(300);
ALTER TABLE projects ALTER COLUMN title SET DATA TYPE VARCHAR(500);
INSERT INTO departments (name, budget, location, internal_code) VALUES ('Sales', 300000.00, 'Building D', 'SL001');
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Bob', 'White', 'bob.w@corp.com', 3, 75000);
INSERT INTO project_tasks (project_id, description, assigned_to, status) VALUES (1, 'Test Migration', 1, 'Planned');
UPDATE employees SET active = FALSE WHERE first_name = 'Alice';
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
UPDATE projects SET category = 'IT' WHERE title = 'Cloud Migration';
UPDATE projects SET category = 'Design' WHERE title = 'Brand Refresh';
ALTER TABLE employees ADD COLUMN office_floor INT;
UPDATE employees SET office_floor = 2 WHERE department_id = 1;
UPDATE employees SET office_floor = 1 WHERE department_id = 2;
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 3, 'Support');
DELETE FROM project_tasks WHERE description = 'Test Migration';
ALTER TABLE departments ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
UPDATE departments SET active_status = TRUE WHERE name = 'Engineering';
ALTER TABLE projects ADD COLUMN manager_id INT REFERENCES employees(employee_id);
UPDATE projects SET manager_id = 1 WHERE title = 'Cloud Migration';
ALTER TABLE employee_details ALTER COLUMN bio SET DATA TYPE VARCHAR(1000);
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
UPDATE project_tasks SET due_date = '2024-12-01' WHERE status = 'Pending';
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(20);
UPDATE employees SET passport_number = 'A1234567' WHERE first_name = 'John';
ALTER TABLE departments ADD COLUMN head_of_department INT REFERENCES employees(employee_id);
UPDATE departments SET head_of_department = 1 WHERE name = 'Engineering';
ALTER TABLE projects ADD COLUMN budget_allocated NUMERIC(15, 2);
UPDATE projects SET budget_allocated = 50000.00 WHERE title = 'Cloud Migration';
ALTER TABLE employees ADD COLUMN tax_id VARCHAR(50);
UPDATE employees SET tax_id = 'TAX-99-01' WHERE first_name = 'John';
UPDATE employees SET tax_id = 'TAX-99-02' WHERE first_name = 'Jane';
ALTER TABLE project_assignments ADD COLUMN date_added DATE DEFAULT CURRENT_DATE;
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
UPDATE departments SET region = 'North' WHERE location = 'Building A';
UPDATE departments SET region = 'South' WHERE location = 'Building B';
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(20);
UPDATE employees SET preferred_language = 'English' WHERE first_name = 'John';
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
UPDATE projects SET is_confidential = TRUE WHERE title = 'Cloud Migration';
ALTER TABLE employee_details ADD COLUMN skills VARCHAR(500);
UPDATE employee_details SET skills = 'Java, Postgres, AWS' WHERE employee_id = 1;
ALTER TABLE departments ADD COLUMN description TEXT;
UPDATE departments SET description = 'Main Engineering Hub' WHERE name = 'Engineering';
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
UPDATE employees SET blood_type = 'O+' WHERE first_name = 'John';
ALTER TABLE projects ADD COLUMN urgency_level VARCHAR(20);
UPDATE projects SET urgency_level = 'High' WHERE priority = 1;
ALTER TABLE project_tasks ADD COLUMN priority_level INT;
UPDATE project_tasks SET priority_level = 1 WHERE status = 'In Progress';
ALTER TABLE employee_details ADD COLUMN medical_notes TEXT;
UPDATE employee_details SET medical_notes = 'None' WHERE employee_id = 1;
ALTER TABLE departments ADD COLUMN floor_number INT;
UPDATE departments SET floor_number = 2 WHERE name = 'Engineering';
ALTER TABLE employees ADD COLUMN work_remote BOOLEAN DEFAULT FALSE;
UPDATE employees SET work_remote = TRUE WHERE first_name = 'John';
ALTER TABLE projects ADD COLUMN customer_name VARCHAR(255);
UPDATE projects SET customer_name = 'Internal' WHERE title = 'Cloud Migration';
ALTER TABLE project_tasks ADD COLUMN estimated_hours INT;
UPDATE project_tasks SET estimated_hours = 40 WHERE status = 'Pending';
ALTER TABLE employee_details ADD COLUMN emergency_contact_relationship VARCHAR(100);
UPDATE employee_details SET emergency_contact_relationship = 'Mother' WHERE employee_id = 1;
ALTER TABLE departments ADD COLUMN foundation_date DATE;
UPDATE departments SET foundation_date = '2020-01-01' WHERE name = 'Engineering';
ALTER TABLE employees ADD COLUMN personal_email VARCHAR(255);
UPDATE employees SET personal_email = 'john.d@gmail.com' WHERE first_name = 'John';
ALTER TABLE projects ADD COLUMN methodology VARCHAR(50);
UPDATE projects SET methodology = 'Agile' WHERE title = 'Cloud Migration';
ALTER TABLE project_tasks ADD COLUMN dependencies VARCHAR(255);
UPDATE project_tasks SET dependencies = 'None' WHERE status = 'Pending';
ALTER TABLE employee_details ADD COLUMN hobbies TEXT;
UPDATE employee_details SET hobbies = 'Cycling, Hiking' WHERE employee_id = 1;
ALTER TABLE departments ADD COLUMN public_contact_number VARCHAR(50);
UPDATE departments SET public_contact_number = '555-9999' WHERE name = 'Engineering';
ALTER TABLE employees ADD COLUMN entry_score INT;
UPDATE employees SET entry_score = 95 WHERE first_name = 'John';
ALTER TABLE projects ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
UPDATE projects SET is_active = TRUE WHERE title = 'Cloud Migration';
ALTER TABLE project_tasks ADD COLUMN time_spent INT;
UPDATE project_tasks SET time_spent = 10 WHERE status = 'In Progress';
ALTER TABLE employee_details ADD COLUMN last_updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE departments ADD COLUMN website_url VARCHAR(500);
UPDATE departments SET website_url = 'https://eng.corp.com' WHERE name = 'Engineering';
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
UPDATE employees SET last_login = CURRENT_TIMESTAMP WHERE first_name = 'John';
ALTER TABLE projects ADD COLUMN steering_committee_members VARCHAR(1000);
UPDATE projects SET steering_committee_members = 'CTO, CEO' WHERE title = 'Cloud Migration';
ALTER TABLE project_tasks ADD COLUMN comments TEXT;
UPDATE project_tasks SET comments = 'Refactoring ongoing' WHERE status = 'In Progress';
ALTER TABLE employee_details ADD COLUMN blood_donor BOOLEAN DEFAULT FALSE;
UPDATE employee_details SET blood_donor = TRUE WHERE employee_id = 1;
ALTER TABLE departments ADD COLUMN compliance_level INT;
UPDATE departments SET compliance_level = 5 WHERE name = 'Engineering';
ALTER TABLE employees ADD COLUMN is_full_time BOOLEAN DEFAULT TRUE;
UPDATE employees SET is_full_time = TRUE WHERE first_name = 'John';
ALTER TABLE projects ADD COLUMN risk_rating VARCHAR(10);
UPDATE projects SET risk_rating = 'Low' WHERE title = 'Cloud Migration';
ALTER TABLE project_tasks ADD COLUMN actual_end_date DATE;
UPDATE project_tasks SET actual_end_date = '2024-12-15' WHERE status = 'Completed' AND description = 'Setup DB Cluster';
ALTER TABLE employee_details ADD COLUMN references_available BOOLEAN DEFAULT TRUE;
UPDATE employee_details SET references_available = TRUE WHERE employee_id = 1;
ALTER TABLE departments ADD COLUMN sector VARCHAR(100);
UPDATE departments SET sector = 'Technology' WHERE name = 'Engineering'