DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS team_members;
DROP TABLE IF EXISTS company_departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS developer_user;

CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE developer_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE company_departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget_allocation NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE team_members (
    member_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES company_departments(department_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary_grade INTEGER,
    access_level VARCHAR(50)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_owner_id INTEGER REFERENCES team_members(member_id),
    project_title VARCHAR(500),
    start_date DATE,
    estimated_end_date DATE,
    priority_level INTEGER,
    project_status VARCHAR(50)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES team_members(member_id),
    task_description TEXT,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    completion_percentage INTEGER,
    estimated_hours FLOAT,
    actual_hours FLOAT
);

INSERT INTO company_departments (department_name, office_location, budget_allocation) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO company_departments (department_name, office_location, budget_allocation) VALUES ('Marketing', 'Building B', 250000.00);
INSERT INTO company_departments (department_name, office_location, budget_allocation) VALUES ('Human Resources', 'Building C', 150000.00);

INSERT INTO team_members (department_id, first_name, last_name, email, hire_date, salary_grade) VALUES (1, 'Alice', 'Smith', 'alice@company.com', '2020-01-15', 5);
INSERT INTO team_members (department_id, first_name, last_name, email, hire_date, salary_grade) VALUES (1, 'Bob', 'Johnson', 'bob@company.com', '2021-03-22', 4);

INSERT INTO projects (project_owner_id, project_title, start_date, priority_level, project_status) VALUES (1, 'Cloud Migration', '2023-06-01', 1, 'In Progress');
INSERT INTO projects (project_owner_id, project_title, start_date, priority_level, project_status) VALUES (2, 'API Refactoring', '2023-07-15', 2, 'Planning');

INSERT INTO project_tasks (project_id, assigned_to, task_description, due_date, completion_percentage) VALUES (1, 1, 'Analyze legacy DB', '2023-08-01', 100);
INSERT INTO project_tasks (project_id, assigned_to, task_description, due_date, completion_percentage) VALUES (1, 2, 'Setup AWS environment', '2023-09-01', 50);
INSERT INTO project_tasks (project_id, assigned_to, task_description, due_date, completion_percentage) VALUES (2, 2, 'Update REST endpoints', '2023-10-01', 0);

GRANT SELECT, INSERT, UPDATE, DELETE ON company_departments TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON team_members TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO manager_user;

GRANT SELECT ON company_departments TO developer_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO developer_user;
GRANT SELECT ON projects TO developer_user;

ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN complexity_score INTEGER;
ALTER TABLE projects ADD COLUMN client_reference VARCHAR(100);
ALTER TABLE team_members ADD COLUMN remote_work_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE team_members ADD COLUMN emergency_contact_name VARCHAR(200);

UPDATE project_tasks SET priority_label = 'High' WHERE completion_percentage < 50;
UPDATE project_tasks SET priority_label = 'Low' WHERE completion_percentage >= 50;
UPDATE projects SET complexity_score = 10;
UPDATE projects SET client_reference = 'INTERNAL';
UPDATE team_members SET remote_work_enabled = TRUE;

INSERT INTO project_tasks (project_id, assigned_to, task_description, due_date, completion_percentage, priority_label) VALUES (1, 1, 'Final Review', '2023-12-31', 0, 'Critical');
INSERT INTO project_tasks (project_id, assigned_to, task_description, due_date, completion_percentage, priority_label) VALUES (2, 2, 'Unit Testing', '2023-11-15', 10, 'Medium');
INSERT INTO project_tasks (project_id, assigned_to, task_description, due_date, completion_percentage, priority_label) VALUES (1, 2, 'Documentation', '2023-12-01', 5, 'Low');
INSERT INTO project_tasks (project_id, assigned_to, task_description, due_date, completion_percentage, priority_label) VALUES (2, 1, 'Security Audit', '2023-12-15', 0, 'High');

ALTER TABLE projects ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE team_members ADD COLUMN office_seat_number VARCHAR(10);
ALTER TABLE company_departments ADD COLUMN floor_number INTEGER;
ALTER TABLE projects ALTER COLUMN project_title SET NOT NULL;
ALTER TABLE team_members ALTER COLUMN email SET NOT NULL;
ALTER TABLE project_tasks ALTER COLUMN task_description SET NOT NULL;

UPDATE company_departments SET floor_number = 1 WHERE department_name = 'Engineering';
UPDATE company_departments SET floor_number = 2 WHERE department_name = 'Marketing';
UPDATE company_departments SET floor_number = 3 WHERE department_name = 'Human Resources';

UPDATE team_members SET office_seat_number = 'A1' WHERE first_name = 'Alice';
UPDATE team_members SET office_seat_number = 'B2' WHERE first_name = 'Bob';

UPDATE projects SET internal_code = 'PROJ-001' WHERE project_title = 'Cloud Migration';
UPDATE projects SET internal_code = 'PROJ-002' WHERE project_title = 'API Refactoring';

CREATE TABLE audit_log (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    operation_type VARCHAR(20),
    executed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    actor_name VARCHAR(100)
);

INSERT INTO audit_log (table_name, operation_type, actor_name) VALUES ('projects', 'INSERT', 'admin');
INSERT INTO audit_log (table_name, operation_type, actor_name) VALUES ('team_members', 'UPDATE', 'admin');
INSERT INTO audit_log (table_name, operation_type, actor_name) VALUES ('project_tasks', 'INSERT', 'admin');

GRANT SELECT ON audit_log TO manager_user;