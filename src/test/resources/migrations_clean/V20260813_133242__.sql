DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL DEFAULT CURRENT_DATE,
    salary NUMERIC(15, 2) DEFAULT 0.00,
    is_active BOOLEAN DEFAULT TRUE,
    job_title VARCHAR(100)
);

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    office_location VARCHAR(100),
    budget NUMERIC(15, 2)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    start_date DATE,
    end_date DATE,
    priority_level INTEGER DEFAULT 1,
    status_code VARCHAR(20) DEFAULT 'PLANNING'
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description VARCHAR(100),
    joined_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_title VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date DATE,
    completion_percentage INTEGER DEFAULT 0,
    task_notes TEXT
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    author_id INTEGER REFERENCES employees(employee_id),
    comment_body TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_id INTEGER REFERENCES project_tasks(task_id),
    resource_id INTEGER REFERENCES employees(employee_id),
    hours_allocated NUMERIC(10, 2)
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager;
GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN department_id INTEGER REFERENCES departments(department_id);
ALTER TABLE projects ADD COLUMN manager_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE departments ADD COLUMN manager_id INTEGER REFERENCES employees(employee_id);

INSERT INTO departments (department_name, office_location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (department_name, office_location, budget) VALUES ('Marketing', 'Building B', 250000.00);
INSERT INTO departments (department_name, office_location, budget) VALUES ('Human Resources', 'Building C', 100000.00);

INSERT INTO employees (first_name, last_name, email, job_title, department_id) VALUES ('Alice', 'Smith', 'alice@company.com', 'Senior Developer', 1);
INSERT INTO employees (first_name, last_name, email, job_title, department_id) VALUES ('Bob', 'Jones', 'bob@company.com', 'Manager', 1);
INSERT INTO employees (first_name, last_name, email, job_title, department_id) VALUES ('Charlie', 'Brown', 'charlie@company.com', 'Analyst', 2);

INSERT INTO projects (project_name, department_id, start_date, status_code, manager_id) VALUES ('Cloud Migration', 1, '2023-01-01', 'IN_PROGRESS', 2);
INSERT INTO projects (project_name, department_id, start_date, status_code, manager_id) VALUES ('Brand Launch', 2, '2023-06-01', 'PLANNING', 3);

INSERT INTO project_tasks (project_id, task_title, assigned_to, due_date, completion_percentage) VALUES (1, 'Setup DB', 1, '2023-02-01', 100);
INSERT INTO project_tasks (project_id, task_title, assigned_to, due_date, completion_percentage) VALUES (1, 'Refactor API', 1, '2023-03-01', 50);
INSERT INTO project_tasks (project_id, task_title, assigned_to, due_date, completion_percentage) VALUES (2, 'Design Logo', 3, '2023-07-01', 10);

INSERT INTO project_members (project_id, employee_id, role_description) VALUES (1, 1, 'Lead Dev');
INSERT INTO project_members (project_id, employee_id, role_description) VALUES (1, 2, 'Project Manager');
INSERT INTO project_members (project_id, employee_id, role_description) VALUES (2, 3, 'Lead Analyst');

INSERT INTO task_comments (task_id, author_id, comment_body) VALUES (1, 2, 'Task completed ahead of schedule.');
INSERT INTO task_comments (task_id, author_id, comment_body) VALUES (2, 1, 'Working on the authentication module.');

INSERT INTO project_assignments (project_id, task_id, resource_id, hours_allocated) VALUES (1, 1, 1, 40.00);
INSERT INTO project_assignments (project_id, task_id, resource_id, hours_allocated) VALUES (1, 2, 1, 120.00);
INSERT INTO project_assignments (project_id, task_id, resource_id, hours_allocated) VALUES (2, 3, 3, 80.00);

ALTER TABLE employees ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN profile_summary TEXT;
ALTER TABLE projects ADD COLUMN project_description TEXT;
ALTER TABLE departments ADD COLUMN description TEXT;
ALTER TABLE project_tasks ADD COLUMN is_urgent BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN is_deleted BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN security_clearance INTEGER DEFAULT 1;

UPDATE employees SET salary = 95000.00 WHERE job_title = 'Senior Developer';
UPDATE employees SET salary = 120000.00 WHERE job_title = 'Manager';
UPDATE employees SET salary = 75000.00 WHERE job_title = 'Analyst';

UPDATE projects SET project_description = 'Migration of legacy infrastructure to cloud provider.' WHERE project_name = 'Cloud Migration';
UPDATE projects SET project_description = 'Campaign launch for the new quarter.' WHERE project_name = 'Brand Launch';

UPDATE departments SET description = 'Core engineering teams.' WHERE department_name = 'Engineering';
UPDATE departments SET description = 'Marketing and creative services.' WHERE department_name = 'Marketing';
UPDATE departments SET description = 'Internal support and payroll.' WHERE department_name = 'Human Resources';

UPDATE project_tasks SET is_urgent = TRUE WHERE completion_percentage < 20;
UPDATE project_tasks SET is_urgent = FALSE WHERE completion_percentage >= 80;

ALTER TABLE employees ALTER COLUMN phone_number SET DEFAULT '000-000-0000';
ALTER TABLE projects ALTER COLUMN status_code SET DEFAULT 'PLANNING';
ALTER TABLE project_tasks ALTER COLUMN task_notes SET DEFAULT 'No notes provided.';
ALTER TABLE task_comments ALTER COLUMN comment_body SET DEFAULT 'N/A';
ALTER TABLE project_members ALTER COLUMN joined_date SET DEFAULT CURRENT_TIMESTAMP;

UPDATE employees SET profile_summary = 'Expert in PostgreSQL and high-performance systems.' WHERE first_name = 'Alice';
UPDATE employees SET profile_summary = 'Experienced project leader with 10 years in the industry.' WHERE first_name = 'Bob';
UPDATE employees SET profile_summary = 'Data visualization specialist.' WHERE first_name = 'Charlie';

UPDATE projects SET priority_level = 5 WHERE project_name = 'Cloud Migration';
UPDATE projects SET priority_level = 3 WHERE project_name = 'Brand Launch';

ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE employees ADD COLUMN password_hash VARCHAR(512);
ALTER TABLE projects ADD COLUMN estimated_cost NUMERIC(15,2);
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE project_members ADD COLUMN is_lead BOOLEAN DEFAULT FALSE;

UPDATE projects SET estimated_cost = 50000.00 WHERE project_name = 'Cloud Migration';
UPDATE projects SET estimated_cost = 25000.00 WHERE project_name = 'Brand Launch';

UPDATE project_tasks SET priority_label = 'HIGH' WHERE is_urgent = TRUE;
UPDATE project_tasks SET priority_label = 'LOW' WHERE is_urgent = FALSE;

UPDATE project_members SET is_lead = TRUE WHERE role_description = 'Lead Dev' OR role_description = 'Project Manager';

ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE projects ADD COLUMN region_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN category_tag VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN edit_count INTEGER DEFAULT 0;

UPDATE employees SET office_building = 'Tower A' WHERE department_id = 1;
UPDATE employees SET office_building = 'Tower B' WHERE department_id = 2;
UPDATE employees SET office_building = 'Tower C' WHERE department_id = 3;

UPDATE projects SET region_code = 'US-EAST';

UPDATE project_tasks SET category_tag = 'Infrastructure' WHERE project_id = 1;
UPDATE project_tasks SET category_tag = 'Creative' WHERE project_id = 2;

ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE departments ADD COLUMN region_head VARCHAR(100);
ALTER TABLE projects ADD COLUMN budget_currency VARCHAR(5) DEFAULT 'USD';
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER REFERENCES project_tasks(task_id);
ALTER TABLE project_members ADD COLUMN access_level VARCHAR(20) DEFAULT 'READ';

UPDATE departments SET region_head = 'Jane Doe' WHERE department_name = 'Engineering';
UPDATE departments SET region_head = 'John Doe' WHERE department_name = 'Marketing';
UPDATE departments SET region_head = 'Staff Manager' WHERE department_name = 'Human Resources';

UPDATE project_members SET access_level = 'ADMIN' WHERE is_lead = TRUE;
UPDATE project_members SET access_level = 'READ' WHERE is_lead = FALSE;

UPDATE project_tasks SET dependency_task_id = 1 WHERE task_title = 'Refactor API';

ALTER TABLE employees ADD COLUMN employment_type VARCHAR(20) DEFAULT 'FULL-TIME';
ALTER TABLE projects ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN is_profit_center BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN time_spent_minutes INTEGER DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN sentiment_score NUMERIC(3,2) DEFAULT 0.00;

UPDATE employees SET employment_type = 'FULL-TIME';
UPDATE projects SET is_remote = TRUE WHERE project_name = 'Cloud Migration';
UPDATE projects SET is_remote = FALSE WHERE project_name = 'Brand Launch';
UPDATE departments SET is_profit_center = FALSE WHERE department_name = 'Human Resources';

UPDATE project_tasks SET time_spent_minutes = 2400 WHERE task_title = 'Setup DB';
UPDATE project_tasks SET time_spent_minutes = 1200 WHERE task_title = 'Refactor API';
UPDATE project_tasks SET time_spent_minutes = 600 WHERE task_title = 'Design Logo';

UPDATE task_comments SET sentiment_score = 0.95 WHERE comment_body LIKE '%ahead%';
UPDATE task_comments SET sentiment_score = 0.50 WHERE comment_body LIKE '%Working%';