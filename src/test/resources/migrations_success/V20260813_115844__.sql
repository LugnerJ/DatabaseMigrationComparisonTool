DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS company_departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS read_only_user;

CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER read_only_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(15, 2),
    active BOOLEAN DEFAULT TRUE
);

CREATE TABLE company_departments (
    department_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    head_employee_id INTEGER REFERENCES employees(employee_id),
    budget NUMERIC(20, 2),
    location_code CHAR(5)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    department_id INTEGER REFERENCES company_departments(department_id),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description TEXT,
    assignment_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_title VARCHAR(255),
    priority INTEGER,
    estimated_hours INTEGER,
    completed BOOLEAN DEFAULT FALSE
);

GRANT SELECT ON ALL TABLES IN SCHEMA public TO read_only_user;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO migration_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO migration_admin;

INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Alice', 'Smith', 'alice.smith@corp.com', 85000.00);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Bob', 'Jones', 'bob.jones@corp.com', 92000.00);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Charlie', 'Brown', 'charlie.brown@corp.com', 75000.00);

INSERT INTO company_departments (dept_name, head_employee_id, budget, location_code) VALUES ('Engineering', 1, 500000.00, 'NYC01');
INSERT INTO company_departments (dept_name, head_employee_id, budget, location_code) VALUES ('Marketing', 2, 250000.00, 'LA002');

INSERT INTO projects (project_name, department_id, status) VALUES ('Cloud Migration', 1, 'IN_PROGRESS');
INSERT INTO projects (project_name, department_id, status) VALUES ('Social Media Campaign', 2, 'PLANNED');

INSERT INTO project_tasks (project_id, task_title, priority, estimated_hours) VALUES (1, 'Refactor Auth Service', 1, 40);
INSERT INTO project_tasks (project_id, task_title, priority, estimated_hours) VALUES (1, 'Database Sharding', 2, 80);
INSERT INTO project_tasks (project_id, task_title, priority, estimated_hours) VALUES (2, 'Design Banners', 1, 20);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN years_of_experience INTEGER;
ALTER TABLE employees ADD COLUMN certifications TEXT;

ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE projects ADD COLUMN external_client_ref VARCHAR(50);
ALTER TABLE projects ADD COLUMN cloud_provider VARCHAR(50);

ALTER TABLE company_departments ADD COLUMN floor_number INTEGER;
ALTER TABLE company_departments ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE company_departments ADD COLUMN cost_center_id VARCHAR(20);
ALTER TABLE company_departments ADD COLUMN is_remote_friendly BOOLEAN;
ALTER TABLE company_departments ADD COLUMN region VARCHAR(50);

INSERT INTO employees (first_name, last_name, email, salary, middle_name) VALUES ('Diana', 'Prince', 'diana.p@corp.com', 95000.00, 'Marie');
INSERT INTO employees (first_name, last_name, email, salary, middle_name) VALUES ('Edward', 'Norton', 'ed.n@corp.com', 88000.00, 'James');

UPDATE employees SET salary = salary * 1.05 WHERE salary < 80000;
UPDATE company_departments SET budget = budget * 1.10 WHERE dept_name = 'Engineering';

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    action_type VARCHAR(50),
    table_name VARCHAR(100),
    occurred_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    user_performed VARCHAR(100)
);

INSERT INTO audit_logs (action_type, table_name, user_performed) VALUES ('INITIAL_SETUP', 'SYSTEM', 'admin');
INSERT INTO audit_logs (action_type, table_name, user_performed) VALUES ('TABLE_CREATION', 'employees', 'migration_admin');
INSERT INTO audit_logs (action_type, table_name, user_performed) VALUES ('TABLE_CREATION', 'projects', 'migration_admin');

CREATE TABLE project_milestones (
    milestone_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255),
    due_date DATE,
    description TEXT
);

INSERT INTO project_milestones (project_id, title, due_date) VALUES (1, 'Alpha Release', '2024-12-01');
INSERT INTO project_milestones (project_id, title, due_date) VALUES (1, 'Beta Release', '2025-03-01');

ALTER TABLE employees ADD COLUMN job_title VARCHAR(100);
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE employees ADD COLUMN primary_skill VARCHAR(100);
ALTER TABLE employees ADD COLUMN secondary_skill VARCHAR(100);
ALTER TABLE employees ADD COLUMN tertiary_skill VARCHAR(100);

UPDATE employees SET job_title = 'Software Engineer' WHERE employee_id = 1;
UPDATE employees SET job_title = 'Manager' WHERE employee_id = 2;
UPDATE employees SET job_title = 'Analyst' WHERE employee_id = 3;

CREATE TABLE vendor_contacts (
    vendor_id SERIAL PRIMARY KEY,
    vendor_name VARCHAR(255),
    contact_email VARCHAR(255),
    service_type VARCHAR(100)
);

INSERT INTO vendor_contacts (vendor_name, contact_email, service_type) VALUES ('AWS', 'support@aws.com', 'Cloud');
INSERT INTO vendor_contacts (vendor_name, contact_email, service_type) VALUES ('GitHub', 'support@github.com', 'DevOps');

ALTER TABLE company_departments ADD COLUMN manager_email VARCHAR(255);
ALTER TABLE company_departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE company_departments ADD COLUMN internal_mail_stop VARCHAR(20);
ALTER TABLE company_departments ADD COLUMN conference_room_count INTEGER;
ALTER TABLE company_departments ADD COLUMN printer_id VARCHAR(20);

ALTER TABLE project_tasks ADD COLUMN assignee_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE project_tasks ADD COLUMN deadline_date DATE;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_billable BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN resource_requirements TEXT;

INSERT INTO project_tasks (project_id, task_title, priority, estimated_hours) VALUES (2, 'Drafting Newsletter', 3, 10);
INSERT INTO project_tasks (project_id, task_title, priority, estimated_hours) VALUES (2, 'Email List Export', 2, 5);

UPDATE projects SET status = 'COMPLETED' WHERE project_name = 'Cloud Migration' AND status = 'IN_PROGRESS';
DELETE FROM vendor_contacts WHERE vendor_name = 'OldVendor';