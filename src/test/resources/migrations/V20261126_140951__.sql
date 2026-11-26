DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS read_only_user;
CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER read_only_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    dept_code VARCHAR(10) NOT NULL,
    dept_name VARCHAR(100) NOT NULL,
    office_location VARCHAR(200),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    budget_limit NUMERIC(15, 2)
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(150) UNIQUE NOT NULL,
    hire_date DATE,
    department_id INTEGER REFERENCES departments(id),
    salary INTEGER,
    job_title VARCHAR(100),
    is_manager BOOLEAN DEFAULT FALSE,
    years_of_service INTEGER
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    lead_employee_id INTEGER REFERENCES employees(id),
    priority_level INTEGER,
    status VARCHAR(50),
    documentation_path TEXT,
    is_internal BOOLEAN DEFAULT TRUE
);
CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(id),
    employee_id INTEGER NOT NULL REFERENCES employees(id),
    role_description VARCHAR(255),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    UNIQUE(project_id, employee_id)
);
CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(id),
    task_description TEXT NOT NULL,
    due_date DATE,
    completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    assigned_to_employee_id INTEGER REFERENCES employees(id),
    task_priority VARCHAR(20),
    notes TEXT
);
GRANT SELECT ON departments TO read_only_user;
GRANT SELECT ON employees TO read_only_user;
GRANT SELECT ON projects TO read_only_user;
GRANT SELECT ON project_members TO read_only_user;
GRANT SELECT ON project_tasks TO read_only_user;
GRANT ALL PRIVILEGES ON TABLE departments TO migration_admin;
GRANT ALL PRIVILEGES ON TABLE employees TO migration_admin;
GRANT ALL PRIVILEGES ON TABLE projects TO migration_admin;
GRANT ALL PRIVILEGES ON TABLE project_members TO migration_admin;
GRANT ALL PRIVILEGES ON TABLE project_tasks TO migration_admin;
INSERT INTO departments (dept_code, dept_name, office_location, budget_limit) VALUES ('HR', 'Human Resources', 'Building A', 50000.00);
INSERT INTO departments (dept_code, dept_name, office_location, budget_limit) VALUES ('ENG', 'Engineering', 'Building B', 250000.00);
INSERT INTO departments (dept_code, dept_name, office_location, budget_limit) VALUES ('MKT', 'Marketing', 'Building C', 100000.00);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary, job_title, years_of_service) VALUES ('John', 'Doe', 'jdoe@corp.com', '2020-01-15', 2, 95000, 'Senior Engineer', 4);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary, job_title, years_of_service) VALUES ('Jane', 'Smith', 'jsmith@corp.com', '2019-03-22', 1, 85000, 'HR Manager', 5);
INSERT INTO projects (project_name, start_date, lead_employee_id, priority_level, status) VALUES ('Cloud Migration', '2023-01-01', 1, 1, 'In Progress');
INSERT INTO project_tasks (project_id, task_description, due_date, completed, assigned_to_employee_id, task_priority) VALUES (1, 'Database Schema Redesign', '2023-12-31', FALSE, 1, 'High');
INSERT INTO project_tasks (project_id, task_description, due_date, completed, assigned_to_employee_id, task_priority) VALUES (1, 'Documentation update', '2023-12-15', TRUE, 1, 'Low');
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN project_budget NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary, job_title, years_of_service) VALUES ('Alice', 'Brown', 'abrown@corp.com', '2021-06-01', 3, 75000, 'Content Strategist', 3);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary, job_title, years_of_service) VALUES ('Bob', 'White', 'bwhite@corp.com', '2022-11-10', 2, 92000, 'DevOps Lead', 2);
INSERT INTO project_members (project_id, employee_id, role_description) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_members (project_id, employee_id, role_description) VALUES (1, 4, 'Infrastructure Support');
UPDATE employees SET salary = salary * 1.05 WHERE years_of_service > 3;
UPDATE projects SET status = 'Completed' WHERE id = 1 AND EXISTS (SELECT 1 FROM project_tasks WHERE project_id = 1 AND completed = FALSE HAVING COUNT(*) = 0);
DELETE FROM project_tasks WHERE completed = TRUE AND due_date < '2023-01-01';
ALTER TABLE departments ADD COLUMN internal_mail_stop VARCHAR(20);
ALTER TABLE departments ADD COLUMN cost_center_id INTEGER;
ALTER TABLE projects ADD COLUMN project_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE employees ADD COLUMN work_from_home_eligible BOOLEAN DEFAULT TRUE;
INSERT INTO departments (dept_code, dept_name, office_location, budget_limit) VALUES ('OPS', 'Operations', 'Building A', 75000.00);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary, job_title, years_of_service) VALUES ('Charlie', 'Green', 'cgreen@corp.com', '2023-02-15', 4, 65000, 'Operations Analyst', 1);
INSERT INTO projects (project_name, start_date, lead_employee_id, priority_level, status) VALUES ('Hardware Refresh', '2023-05-01', 4, 2, 'Planning');
INSERT INTO project_tasks (project_id, task_description, due_date, completed, assigned_to_employee_id, task_priority) VALUES (2, 'Procurement phase', '2023-08-01', FALSE, 5, 'Medium');
UPDATE projects SET project_budget = 50000.00 WHERE project_name = 'Cloud Migration';
UPDATE projects SET project_budget = 20000.00 WHERE project_name = 'Hardware Refresh';
ALTER TABLE employees ADD COLUMN supervisor_id INTEGER REFERENCES employees(id);
ALTER TABLE project_tasks ADD COLUMN blocker_task_id INTEGER REFERENCES project_tasks(id);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary, job_title, years_of_service) VALUES ('Diana', 'Prince', 'dprince@corp.com', '2015-01-01', 2, 120000, 'CTO', 9);
UPDATE employees SET supervisor_id = 6 WHERE department_id = 2 AND id != 6;
INSERT INTO project_tasks (project_id, task_description, due_date, completed, assigned_to_employee_id, task_priority, blocker_task_id) VALUES (2, 'Vendor Negotiation', '2023-09-01', FALSE, 4, 'High', 3);
ALTER TABLE departments ADD COLUMN head_employee_id INTEGER REFERENCES employees(id);
ALTER TABLE project_members ADD COLUMN hours_allocated INTEGER;
ALTER TABLE projects ADD COLUMN client_reference_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN tags VARCHAR(255);
INSERT INTO project_members (project_id, employee_id, role_description, hours_allocated) VALUES (2, 5, 'Procurement Lead', 40);
UPDATE departments SET head_employee_id = 6 WHERE dept_code = 'ENG';
UPDATE departments SET head_employee_id = 2 WHERE dept_code = 'HR';
INSERT INTO project_tasks (project_id, task_description, due_date, completed, assigned_to_employee_id, task_priority) VALUES (1, 'Security Audit', '2023-11-01', FALSE, 1, 'Critical');
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN security_clearance_level INTEGER;
UPDATE employees SET security_clearance_level = 5 WHERE job_title = 'CTO';
UPDATE employees SET security_clearance_level = 3 WHERE job_title = 'Senior Engineer';
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary, job_title, years_of_service) VALUES ('Eve', 'Black', 'eblack@corp.com', '2023-09-01', 1, 60000, 'HR Assistant', 0);
UPDATE employees SET supervisor_id = 2 WHERE id = 7;
INSERT INTO project_tasks (project_id, task_description, due_date, completed, assigned_to_employee_id, task_priority) VALUES (2, 'Site visit', '2023-10-15', FALSE, 4, 'Medium');
ALTER TABLE projects ADD COLUMN last_audit_date DATE;
ALTER TABLE project_tasks ADD COLUMN environment VARCHAR(20);
UPDATE project_tasks SET environment = 'Production' WHERE task_priority = 'Critical';
UPDATE project_tasks SET environment = 'Staging' WHERE task_priority != 'Critical';
INSERT INTO projects (project_name, start_date, lead_employee_id, priority_level, status) VALUES ('Internal Wiki', '2023-10-01', 2, 3, 'Active');
INSERT INTO project_tasks (project_id, task_description, due_date, completed, assigned_to_employee_id, task_priority, environment) VALUES (3, 'Setup content structure', '2023-11-01', FALSE, 2, 'Medium', 'Development');
INSERT INTO project_tasks (project_id, task_description, due_date, completed, assigned_to_employee_id, task_priority, environment) VALUES (3, 'Write initial docs', '2023-12-01', FALSE, 7, 'Low', 'Development');
UPDATE employees SET salary = salary * 1.02 WHERE security_clearance_level > 3;
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
UPDATE departments SET region = 'North America';
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary, job_title, years_of_service) VALUES ('Frank', 'Ocean', 'focean@corp.com', '2023-10-01', 3, 70000, 'SEO Specialist', 0);
INSERT INTO project_members (project_id, employee_id, role_description, hours_allocated) VALUES (3, 8, 'Content Contributor', 20);
UPDATE projects SET client_reference_id = 'EXT-001' WHERE id = 1;
UPDATE projects SET client_reference_id = 'EXT-002' WHERE id = 2;
INSERT INTO project_tasks (project_id, task_description, due_date, completed, assigned_to_employee_id, task_priority, environment) VALUES (1, 'Compliance Check', '2023-12-01', FALSE, 6, 'High', 'Production');
ALTER TABLE projects ADD COLUMN external_partner_email VARCHAR(150);
ALTER TABLE employees ADD COLUMN preferred_name VARCHAR(50);
UPDATE employees SET preferred_name = 'John' WHERE id = 1;
UPDATE employees SET preferred_name = 'Jane' WHERE id = 2;
UPDATE employees SET preferred_name = 'Alice' WHERE id = 3;
UPDATE employees SET preferred_name = 'Bob' WHERE id = 4;
UPDATE employees SET preferred_name = 'Charlie' WHERE id = 5;
UPDATE employees SET preferred_name = 'Diana' WHERE id = 6;
UPDATE employees SET preferred_name = 'Eve' WHERE id = 7;
UPDATE employees SET preferred_name = 'Frank' WHERE id = 8;
UPDATE projects SET external_partner_email = 'vendor@example.com' WHERE project_name = 'Hardware Refresh';
INSERT INTO project_tasks (project_id, task_description, due_date, completed, assigned_to_employee_id, task_priority, environment) VALUES (2, 'Shipping label creation', '2023-11-05', FALSE, 5, 'Low', 'Staging');
ALTER TABLE departments ADD COLUMN is_remote_enabled BOOLEAN DEFAULT FALSE;
UPDATE departments SET is_remote_enabled = TRUE WHERE dept_name IN ('Engineering', 'Marketing');
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary, job_title, years_of_service) VALUES ('Grace', 'Hopper', 'ghopper@corp.com', '2023-11-01', 2, 130000, 'Lead Architect', 0);
UPDATE employees SET supervisor_id = 6 WHERE id = 9;
ALTER TABLE project_tasks ADD COLUMN internal_tags VARCHAR(100);
UPDATE project_tasks SET internal_tags = 'infrastructure' WHERE project_id = 1;
UPDATE project_tasks SET internal_tags = 'procurement' WHERE project_id = 2;
UPDATE project_tasks SET internal_tags = 'documentation' WHERE project_id = 3;
INSERT INTO project_members (project_id, employee_id, role_description, hours_allocated) VALUES (1, 9, 'Senior Reviewer', 80);
UPDATE projects SET is_confidential = TRUE WHERE project_name = 'Cloud Migration';
UPDATE projects SET is_confidential = FALSE WHERE project_name != 'Cloud Migration';
UPDATE employees SET work_from_home_eligible = TRUE WHERE department_id = 2;
UPDATE employees SET work_from_home_eligible = FALSE WHERE department_id = 1;
INSERT INTO project_tasks (project_id, task_description, due_date, completed, assigned_to_employee_id, task_priority, environment, internal_tags) VALUES (3, 'Launch Announcement', '2024-01-01', FALSE, 8, 'Medium', 'Production', 'marketing');
ALTER TABLE departments ADD COLUMN max_headcount INTEGER;
UPDATE departments SET max_headcount = 50 WHERE dept_name = 'Engineering';
UPDATE departments SET max_headcount = 20 WHERE dept_name = 'Marketing';
UPDATE departments SET max_headcount = 15 WHERE dept_name = 'Human Resources';
UPDATE departments SET max_headcount = 30 WHERE dept_name = 'Operations';
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary, job_title, years_of_service, preferred_name) VALUES ('Hank', 'Hill', 'hhill@corp.com', '2023-11-15', 4, 55000, 'Support Tech', 0, 'Hank');
ALTER TABLE projects ADD COLUMN archival_date DATE;
UPDATE projects SET archival_date = '2024-01-01' WHERE status = 'Completed';
INSERT INTO project_tasks (project_id, task_description, due_date, completed, assigned_to_employee_id, task_priority, environment, internal_tags) VALUES (2, 'Final delivery', '2023-12-15', FALSE, 5, 'Critical', 'Production', 'procurement');
UPDATE employees SET supervisor_id = 5 WHERE id = 10;
ALTER TABLE employees ADD COLUMN performance_rating NUMERIC(3, 2);
UPDATE employees SET performance_rating = 4.5 WHERE id = 1;
UPDATE employees SET performance_rating = 4.8 WHERE id = 6;
UPDATE employees SET performance_rating = 4.0 WHERE id = 4;
UPDATE employees SET performance_rating = 3.5 WHERE id = 9;
INSERT INTO project_tasks (project_id, task_description, due_date, completed, assigned_to_employee_id, task_priority, environment, internal_tags) VALUES (1, 'Disaster recovery plan', '2024-01-15', FALSE, 9, 'Critical', 'Production', 'infrastructure');
ALTER TABLE projects ADD COLUMN owner_group VARCHAR(50);
UPDATE projects SET owner_group = 'Core Team' WHERE id = 1;
UPDATE projects SET owner_group = 'Purchasing' WHERE id = 2;
UPDATE projects SET owner_group = 'Knowledge Mgmt' WHERE id = 3;
INSERT INTO project_members (project_id, employee_id, role_description, hours_allocated) VALUES (3, 7, 'Document Editor', 10);
UPDATE employees SET performance_rating = 3.0 WHERE id = 7;
UPDATE employees SET performance_rating = 3.2 WHERE id = 8;
UPDATE employees SET performance_rating = 3.8 WHERE id = 5;
UPDATE employees SET performance_rating = 4.2 WHERE id = 2;
UPDATE employees SET performance_rating = 2.5 WHERE id = 10;
ALTER TABLE departments ADD COLUMN budget_currency VARCHAR(3);
UPDATE departments SET budget_currency = 'USD';
INSERT INTO project_tasks (project_id, task_description, due_date, completed, assigned_to_employee_id, task_priority, environment, internal_tags) VALUES (2, 'Vendor audit', '2023-12-20', FALSE, 5, 'High', 'Staging', 'procurement');