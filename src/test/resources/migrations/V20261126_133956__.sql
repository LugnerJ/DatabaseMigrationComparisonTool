DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    location_code VARCHAR(10)
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    department_id INTEGER,
    hire_date DATE,
    is_active BOOLEAN DEFAULT TRUE,
    FOREIGN KEY (department_id) REFERENCES departments(id)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    priority INTEGER,
    status VARCHAR(50)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER,
    task_name VARCHAR(255),
    description TEXT,
    due_date DATE,
    assigned_to INTEGER,
    FOREIGN KEY (project_id) REFERENCES projects(id),
    FOREIGN KEY (assigned_to) REFERENCES employees(id)
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER,
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (task_id) REFERENCES project_tasks(id)
);

CREATE TABLE project_assignments (
    employee_id INTEGER,
    project_id INTEGER,
    role VARCHAR(100),
    assigned_at DATE,
    PRIMARY KEY (employee_id, project_id),
    FOREIGN KEY (employee_id) REFERENCES employees(id),
    FOREIGN KEY (project_id) REFERENCES projects(id)
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT ON task_comments TO project_manager;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;

INSERT INTO departments (name, budget, location_code) VALUES ('Engineering', 500000.00, 'NYC-01');
INSERT INTO departments (name, budget, location_code) VALUES ('Marketing', 250000.00, 'LA-02');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date) VALUES ('Alice', 'Smith', 'alice@company.com', 1, '2022-01-15');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date) VALUES ('Bob', 'Jones', 'bob@company.com', 1, '2023-03-10');
INSERT INTO projects (project_name, start_date, end_date, priority, status) VALUES ('Database Migration', '2024-01-01', '2024-12-31', 1, 'IN_PROGRESS');
INSERT INTO projects (project_name, start_date, end_date, priority, status) VALUES ('Cloud Infra', '2024-02-01', '2024-06-01', 2, 'PLANNED');
INSERT INTO project_tasks (project_id, task_name, description, due_date, assigned_to) VALUES (1, 'Schema Design', 'Draft initial schema', '2024-03-01', 1);
INSERT INTO project_tasks (project_id, task_name, description, due_date, assigned_to) VALUES (1, 'Data Import', 'Load legacy data', '2024-04-01', 2);
INSERT INTO project_assignments (employee_id, project_id, role, assigned_at) VALUES (1, 1, 'Lead', '2024-01-01');
INSERT INTO project_assignments (employee_id, project_id, role, assigned_at) VALUES (2, 1, 'Support', '2024-01-01');
INSERT INTO task_comments (task_id, comment_text) VALUES (1, 'Started working on the design');
INSERT INTO task_comments (task_id, comment_text) VALUES (2, 'Waiting for source files');

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE projects ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN author_id INTEGER;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;

UPDATE departments SET internal_code = 'ENG-001' WHERE name = 'Engineering';
UPDATE departments SET internal_code = 'MKT-001' WHERE name = 'Marketing';
UPDATE projects SET manager_id = 1 WHERE project_name = 'Database Migration';
UPDATE projects SET estimated_hours = 120 WHERE project_name = 'Database Migration';
UPDATE project_tasks SET priority_level = 'High' WHERE task_name = 'Schema Design';
UPDATE project_tasks SET priority_level = 'Medium' WHERE task_name = 'Data Import';

ALTER TABLE employees ADD COLUMN salary_level INTEGER;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN completed_at TIMESTAMP;
ALTER TABLE departments ADD COLUMN head_of_department VARCHAR(100);
ALTER TABLE task_comments ADD COLUMN visibility_level VARCHAR(20) DEFAULT 'PUBLIC';
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN hours_allocated INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN owner_id INTEGER;
ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);