DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_details;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS service_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee_details (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    salary_level INTEGER DEFAULT 1,
    location_zone VARCHAR(50),
    contact_number VARCHAR(20)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE NOT NULL,
    deadline DATE,
    status VARCHAR(50) DEFAULT 'planned',
    priority INTEGER DEFAULT 1,
    description TEXT
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employee_details(id),
    role VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, employee_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES employee_details(id),
    estimated_hours INTEGER,
    completed BOOLEAN DEFAULT FALSE,
    notes TEXT
);

CREATE USER service_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO service_manager;
GRANT SELECT, INSERT, UPDATE ON employee_details TO service_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO service_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO service_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO service_manager;

GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employee_details TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_members TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;

INSERT INTO departments (name, code) VALUES ('Engineering', 'ENG');
INSERT INTO departments (name, code) VALUES ('Marketing', 'MKT');
INSERT INTO departments (name, code) VALUES ('Human Resources', 'HR');

INSERT INTO employee_details (first_name, last_name, email, department_id, hire_date) 
VALUES ('John', 'Doe', 'john.doe@corp.com', 1, '2022-01-15');
INSERT INTO employee_details (first_name, last_name, email, department_id, hire_date) 
VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 2, '2023-03-10');

INSERT INTO projects (title, budget, start_date, status) 
VALUES ('Database Migration', 50000.00, '2024-01-01', 'active');
INSERT INTO projects (title, budget, start_date, status) 
VALUES ('Website Redesign', 25000.00, '2024-02-01', 'planned');

INSERT INTO project_tasks (project_id, task_name, assigned_to, estimated_hours) 
VALUES (1, 'Schema Design', 1, 40);
INSERT INTO project_tasks (project_id, task_name, assigned_to, estimated_hours) 
VALUES (1, 'Data Loading', 1, 20);

ALTER TABLE employee_details ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employee_details ADD COLUMN preferred_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN manager_id INTEGER REFERENCES employee_details(id);
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE departments ADD COLUMN budget_allocation NUMERIC(15, 2);
ALTER TABLE departments ADD COLUMN building_id INTEGER;
ALTER TABLE project_members ADD COLUMN hours_logged INTEGER DEFAULT 0;
ALTER TABLE project_members ADD COLUMN clearance_level INTEGER DEFAULT 1;

COMMENT ON TABLE projects IS 'Main registry for company projects';
COMMENT ON TABLE employee_details IS 'Central storage for all staff data';
COMMENT ON COLUMN projects.budget IS 'The total project funding in USD';
COMMENT ON COLUMN employee_details.salary_level IS 'Internal grade level of the employee';

CREATE INDEX idx_emp_dept ON employee_details(department_id);
CREATE INDEX idx_task_proj ON project_tasks(project_id);
CREATE INDEX idx_proj_status ON projects(status);
CREATE INDEX idx_emp_name ON employee_details(last_name, first_name);

INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 1, 'Lead');
INSERT INTO project_members (project_id, employee_id, role) VALUES (2, 2, 'Lead');

UPDATE projects SET progress_percentage = 10 WHERE id = 1;
UPDATE projects SET progress_percentage = 5 WHERE id = 2;

CREATE TABLE audit_log (
    id SERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    action VARCHAR(50),
    change_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO audit_log (table_name, action) VALUES ('projects', 'CREATE');
INSERT INTO audit_log (table_name, action) VALUES ('employee_details', 'CREATE');
INSERT INTO audit_log (table_name, action) VALUES ('departments', 'CREATE');

ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE employee_details ADD COLUMN personal_email VARCHAR(255);
ALTER TABLE employee_details ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN blocker_task_id INTEGER;

-- Finalizing infrastructure setup
INSERT INTO audit_log (table_name, action) VALUES ('project_tasks', 'INITIALIZE');
INSERT INTO audit_log (table_name, action) VALUES ('project_members', 'INITIALIZE');