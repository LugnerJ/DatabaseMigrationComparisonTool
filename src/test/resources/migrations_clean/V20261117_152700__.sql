DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS dev_role;
DROP ROLE IF EXISTS jdoe_user;

CREATE ROLE manager_role;
CREATE ROLE dev_role;
CREATE USER jdoe_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    is_active BOOLEAN DEFAULT TRUE,
    salary_level INTEGER DEFAULT 1,
    department_id INTEGER
);

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(100) UNIQUE NOT NULL,
    budget NUMERIC(15, 2),
    location_code CHAR(3)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    status VARCHAR(50),
    owner_id INTEGER REFERENCES employees(employee_id)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description TEXT
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(employee_id),
    task_name VARCHAR(250),
    priority INTEGER DEFAULT 3,
    estimated_hours NUMERIC(6, 2),
    completion_percentage INTEGER DEFAULT 0
);

GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_members TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT ON employees TO dev_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO dev_role;
GRANT dev_role TO jdoe_user;

INSERT INTO departments (name, budget, location_code) VALUES ('Engineering', 500000.00, 'NYC');
INSERT INTO departments (name, budget, location_code) VALUES ('Marketing', 250000.00, 'LAX');
INSERT INTO employees (first_name, last_name, email, department_id) VALUES ('John', 'Doe', 'jdoe@corp.com', 1);
INSERT INTO employees (first_name, last_name, email, department_id) VALUES ('Jane', 'Smith', 'jsmith@corp.com', 1);
INSERT INTO projects (title, start_date, status, owner_id) VALUES ('Database Migration', '2023-01-01', 'In Progress', 1);
INSERT INTO project_members (project_id, employee_id, role_description) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority, estimated_hours, completion_percentage) VALUES (1, 2, 'Schema Design', 1, 40.00, 80);
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority, estimated_hours, completion_percentage) VALUES (1, 1, 'Data Validation', 2, 20.00, 50);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN personal_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN work_address TEXT;
ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE employees ADD COLUMN previous_employer VARCHAR(255);
ALTER TABLE employees ADD COLUMN notes TEXT;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN floor_level INTEGER;
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN manager_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE projects ADD COLUMN technical_debt_score INTEGER;
ALTER TABLE projects ADD COLUMN documentation_url TEXT;
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE project_tasks ADD COLUMN category VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN qa_engineer_id INTEGER REFERENCES employees(employee_id);

UPDATE employees SET middle_name = 'Middle', personal_phone = '555-0100' WHERE employee_id = 1;
UPDATE projects SET client_name = 'External Corp' WHERE project_id = 1;
UPDATE departments SET internal_code = 'ENG-01' WHERE department_id = 1;

CREATE INDEX idx_emp_email ON employees(email);
CREATE INDEX idx_proj_status ON projects(status);
CREATE INDEX idx_task_proj ON project_tasks(project_id);
CREATE INDEX idx_task_assignee ON project_tasks(assigned_to);

COMMENT ON TABLE employees IS 'Company employee directory';
COMMENT ON TABLE projects IS 'List of all active and legacy projects';
COMMENT ON COLUMN employees.salary_level IS 'Rank of compensation';
COMMENT ON COLUMN projects.technical_debt_score IS 'Subjective score of code quality';

CREATE VIEW active_tasks AS SELECT * FROM project_tasks WHERE completion_percentage < 100;
GRANT SELECT ON active_tasks TO dev_role;