DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS department_staff;
DROP TABLE IF EXISTS employee_records;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(50) UNIQUE NOT NULL,
    office_location VARCHAR(255),
    budget_allocation NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee_records (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    job_title VARCHAR(100),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE department_staff (
    department_id INTEGER REFERENCES departments(id),
    employee_id INTEGER REFERENCES employee_records(id),
    assignment_date DATE DEFAULT CURRENT_DATE,
    role_description TEXT,
    PRIMARY KEY (department_id, employee_id)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    priority_level INTEGER DEFAULT 1,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned'
);

CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employee_records(id),
    allocation_percentage INTEGER DEFAULT 100
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name VARCHAR(255),
    assigned_to INTEGER REFERENCES employee_records(id),
    estimated_hours INTEGER,
    actual_hours INTEGER,
    completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(id),
    author_id INTEGER REFERENCES employee_records(id),
    content TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_id INTEGER REFERENCES project_tasks(id),
    assigned_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    notes TEXT
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employee_records TO project_manager;
GRANT SELECT, INSERT, UPDATE ON department_staff TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;

GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employee_records TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;

ALTER TABLE projects ADD COLUMN progress_pct INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN risk_score INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN internal_notes TEXT;
ALTER TABLE projects ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE employee_records ADD COLUMN salary_level INTEGER;
ALTER TABLE employee_records ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employee_records ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employee_records ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employee_records ADD COLUMN home_address TEXT;
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER;
ALTER TABLE departments ADD COLUMN head_of_department_id INTEGER;
ALTER TABLE departments ADD COLUMN region VARCHAR(100);
ALTER TABLE departments ADD COLUMN is_remote_enabled BOOLEAN;
ALTER TABLE departments ADD COLUMN facility_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN label VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN verification_required BOOLEAN;
ALTER TABLE task_comments ADD COLUMN is_private BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN attachment_path TEXT;
ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN edited_at TIMESTAMP;
ALTER TABLE task_comments ADD COLUMN thread_id INTEGER;

INSERT INTO departments (name, code, office_location, budget_allocation) VALUES ('Engineering', 'ENG01', 'Building A', 500000.00);
INSERT INTO departments (name, code, office_location, budget_allocation) VALUES ('Human Resources', 'HR01', 'Building B', 150000.00);
INSERT INTO employee_records (first_name, last_name, email, hire_date, job_title) VALUES ('John', 'Doe', 'john.doe@corp.com', '2020-01-15', 'Developer');
INSERT INTO employee_records (first_name, last_name, email, hire_date, job_title) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', '2021-03-22', 'Manager');
INSERT INTO projects (title, description, priority_level, status) VALUES ('Cloud Migration', 'Moving infra to cloud', 1, 'active');
INSERT INTO projects (title, description, priority_level, status) VALUES ('Employee Portal', 'New HR interface', 2, 'active');
INSERT INTO project_tasks (project_id, task_name, estimated_hours, actual_hours, completed) VALUES (1, 'Refactor DB', 40, 35, TRUE);
INSERT INTO project_tasks (project_id, task_name, estimated_hours, actual_hours, completed) VALUES (2, 'Setup Auth', 20, 0, FALSE);
INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 1, 'Refactor completed successfully');
INSERT INTO task_comments (task_id, author_id, content) VALUES (2, 2, 'Need to review authorization logic');
INSERT INTO project_members (project_id, employee_id, allocation_percentage) VALUES (1, 1, 100);
INSERT INTO project_members (project_id, employee_id, allocation_percentage) VALUES (2, 2, 50);
INSERT INTO department_staff (department_id, employee_id, role_description) VALUES (1, 1, 'Lead Backend Engineer');
INSERT INTO department_staff (department_id, employee_id, role_description) VALUES (2, 2, 'HR Department Head');
INSERT INTO project_assignments (project_id, task_id, notes) VALUES (1, 1, 'High priority deployment');
INSERT INTO project_assignments (project_id, task_id, notes) VALUES (2, 2, 'Security compliance review');