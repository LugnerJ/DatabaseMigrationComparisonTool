DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_role;
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_role WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    department_id INTEGER REFERENCES departments(id),
    salary INTEGER,
    active BOOLEAN DEFAULT TRUE
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(500),
    lead_id INTEGER REFERENCES employees(id),
    status VARCHAR(50),
    start_date DATE,
    deadline DATE
);
CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_description TEXT,
    priority INTEGER,
    assigned_to INTEGER REFERENCES employees(id),
    completion_percentage INTEGER
);
INSERT INTO departments (name, budget) VALUES ('Engineering', 500000.00), ('Marketing', 200000.00), ('Human Resources', 150000.00);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('John', 'Doe', 'john.doe@example.com', 1, 85000), ('Jane', 'Smith', 'jane.smith@example.com', 1, 92000), ('Bob', 'Johnson', 'bob.j@example.com', 2, 60000);
INSERT INTO projects (title, lead_id, status, start_date, deadline) VALUES ('Migration Alpha', 1, 'In Progress', '2023-01-01', '2024-01-01'), ('Brand Refresh', 3, 'Planned', '2023-06-01', '2023-12-01');
INSERT INTO project_tasks (project_id, task_description, priority, assigned_to, completion_percentage) VALUES (1, 'Setup DB', 1, 1, 100), (1, 'Refactor Models', 2, 2, 50), (2, 'Design Logo', 1, 3, 20);
ALTER TABLE employees ADD COLUMN hire_date DATE DEFAULT CURRENT_DATE;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(20);
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT ON departments TO developer_role;
GRANT SELECT ON employees TO developer_role;
GRANT SELECT, UPDATE ON project_tasks TO developer_role;
CREATE INDEX idx_emp_dept ON employees(department_id);
CREATE INDEX idx_task_proj ON project_tasks(project_id);
CREATE INDEX idx_proj_status ON projects(status);
CREATE INDEX idx_emp_email ON employees(email);
CREATE INDEX idx_task_assigned ON project_tasks(assigned_to);
CREATE INDEX idx_dept_name ON departments(name);
CREATE TABLE audit_log (
    id SERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    operation VARCHAR(50),
    changed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
INSERT INTO audit_log (table_name, operation) VALUES ('departments', 'CREATE'), ('employees', 'CREATE'), ('projects', 'CREATE'), ('project_tasks', 'CREATE');
UPDATE employees SET salary = salary * 1.05 WHERE department_id = 1;
UPDATE projects SET status = 'Completed' WHERE id = 1 AND deadline < CURRENT_DATE;
INSERT INTO departments (name, budget) VALUES ('Finance', 300000.00);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Alice', 'Williams', 'alice.w@example.com', 3, 75000);
UPDATE project_tasks SET completion_percentage = 100 WHERE id = 1;
ALTER TABLE employees ALTER COLUMN first_name SET NOT NULL;
ALTER TABLE employees ALTER COLUMN last_name SET NOT NULL;
ALTER TABLE projects ALTER COLUMN title SET NOT NULL;
ALTER TABLE project_tasks ALTER COLUMN task_description SET NOT NULL;
UPDATE projects SET internal_code = 'P-' || id;
GRANT ALL PRIVILEGES ON TABLE departments TO project_manager;
GRANT ALL PRIVILEGES ON TABLE employees TO project_manager;
GRANT ALL PRIVILEGES ON TABLE projects TO project_manager;
GRANT ALL PRIVILEGES ON TABLE project_tasks TO project_manager;
INSERT INTO audit_log (table_name, operation) VALUES ('employees', 'UPDATE'), ('projects', 'UPDATE');
CREATE TABLE system_config (
    key VARCHAR(100) PRIMARY KEY,
    value VARCHAR(255)
);
INSERT INTO system_config VALUES ('version', '1.0.0'), ('env', 'production'), ('max_retries', '3');
ALTER TABLE system_config ADD COLUMN updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
UPDATE system_config SET value = '1.0.1' WHERE key = 'version';
GRANT SELECT ON system_config TO developer_role;
CREATE TABLE legacy_data (
    id SERIAL PRIMARY KEY,
    raw_payload TEXT
);
INSERT INTO legacy_data (raw_payload) VALUES ('{"id": 1, "old": "val"}'), ('{"id": 2, "old": "val"}');
ALTER TABLE legacy_data ADD COLUMN imported_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
UPDATE legacy_data SET raw_payload = 'MIGRATED';
ALTER TABLE project_tasks ADD COLUMN notes TEXT;
UPDATE project_tasks SET notes = 'N/A';
CREATE INDEX idx_task_notes ON project_tasks(notes);
GRANT SELECT, INSERT ON legacy_data TO project_manager;
DROP TABLE legacy_data;
CREATE TABLE project_milestones (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255),
    due_date DATE
);
INSERT INTO project_milestones (project_id, title, due_date) VALUES (1, 'Phase 1 Complete', '2023-05-01'), (2, 'Design Approval', '2023-08-01');
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 1;
UPDATE projects SET priority_level = 2 WHERE status = 'In Progress';
ALTER TABLE departments ADD COLUMN location VARCHAR(255);
UPDATE departments SET location = 'Building A' WHERE id = 1;
UPDATE departments SET location = 'Building B' WHERE id = 2;
UPDATE departments SET location = 'Building C' WHERE id = 3;
GRANT SELECT ON project_milestones TO developer_role;
INSERT INTO audit_log (table_name, operation) VALUES ('project_milestones', 'CREATE');
ALTER TABLE project_tasks ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
UPDATE project_tasks SET is_archived = TRUE WHERE completion_percentage = 100;
CREATE TABLE team_members (
    employee_id INTEGER REFERENCES employees(id),
    department_id INTEGER REFERENCES departments(id),
    role VARCHAR(50)
);
INSERT INTO team_members VALUES (1, 1, 'Lead'), (2, 1, 'Member'), (3, 2, 'Lead');
ALTER TABLE team_members ADD COLUMN joined_at DATE DEFAULT CURRENT_DATE;
GRANT SELECT ON team_members TO developer_role;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
UPDATE employees SET phone_number = '555-0101' WHERE id = 1;
UPDATE employees SET phone_number = '555-0102' WHERE id = 2;
UPDATE employees SET phone_number = '555-0103' WHERE id = 3;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
UPDATE projects SET budget_estimate = 10000.00 WHERE id = 1;
UPDATE projects SET budget_estimate = 5000.00 WHERE id = 2;
INSERT INTO audit_log (table_name, operation) VALUES ('employees', 'UPDATE_PHONE'), ('projects', 'UPDATE_BUDGET');
ALTER TABLE project_tasks ADD COLUMN tags VARCHAR(255);
UPDATE project_tasks SET tags = 'urgent' WHERE priority = 1;
ALTER TABLE project_milestones ADD COLUMN description TEXT;
UPDATE project_milestones SET description = 'Initial phase delivery';
CREATE INDEX idx_milestone_proj ON project_milestones(project_id);
GRANT SELECT, INSERT, UPDATE ON project_milestones TO project_manager;
ALTER TABLE departments ADD COLUMN head_id INTEGER REFERENCES employees(id);
UPDATE departments SET head_id = 1 WHERE id = 1;
UPDATE departments SET head_id = 3 WHERE id = 2;
ALTER TABLE team_members ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
UPDATE team_members SET is_active = TRUE;
INSERT INTO audit_log (table_name, operation) VALUES ('departments', 'UPDATE_HEAD');
ALTER TABLE employees ADD COLUMN skills TEXT;
UPDATE employees SET skills = 'SQL, Postgres, Python' WHERE id = 1;
UPDATE employees SET skills = 'Java, Spring' WHERE id = 2;
UPDATE employees SET skills = 'Design, Figma' WHERE id = 3;
ALTER TABLE projects ALTER COLUMN internal_code SET NOT NULL;
ALTER TABLE system_config ADD COLUMN description TEXT;
UPDATE system_config SET description = 'App versioning';
GRANT ALL PRIVILEGES ON TABLE project_milestones TO project_manager;
GRANT ALL PRIVILEGES ON TABLE team_members TO project_manager;
INSERT INTO audit_log (table_name, operation) VALUES ('employees', 'ADD_SKILLS'), ('system_config', 'UPDATE');