DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS developer_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(id),
    status VARCHAR(50) DEFAULT 'planned'
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role VARCHAR(100),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, employee_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES employees(id),
    task_name VARCHAR(255) NOT NULL,
    priority INTEGER,
    deadline DATE,
    completed BOOLEAN DEFAULT FALSE
);

CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager_user;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT ON project_members TO developer_user;
GRANT SELECT, UPDATE(completed) ON project_tasks TO developer_user;

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE departments ADD COLUMN head_of_department VARCHAR(100);
ALTER TABLE departments ADD COLUMN is_operational BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN cost_center_code INTEGER;

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN job_title VARCHAR(100);
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);

ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE projects ADD COLUMN estimated_hours INTEGER;
ALTER TABLE projects ADD COLUMN actual_hours INTEGER;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN project_notes TEXT;

ALTER TABLE project_tasks ADD COLUMN description_long TEXT;
ALTER TABLE project_tasks ADD COLUMN estimated_effort_days INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN review_status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN category VARCHAR(50);

ALTER TABLE departments RENAME COLUMN name TO dept_name;
ALTER TABLE employees RENAME COLUMN first_name TO fname;
ALTER TABLE employees RENAME COLUMN last_name TO lname;
ALTER TABLE projects RENAME COLUMN title TO project_name;
ALTER TABLE project_tasks RENAME COLUMN task_name TO summary;

ALTER TABLE departments ALTER COLUMN dept_name SET DATA TYPE VARCHAR(300);
ALTER TABLE employees ALTER COLUMN fname SET DATA TYPE VARCHAR(150);
ALTER TABLE employees ALTER COLUMN lname SET DATA TYPE VARCHAR(150);
ALTER TABLE projects ALTER COLUMN project_name SET DATA TYPE VARCHAR(300);
ALTER TABLE project_tasks ALTER COLUMN summary SET DATA TYPE VARCHAR(300);

ALTER TABLE departments ALTER COLUMN is_operational SET DEFAULT FALSE;
ALTER TABLE employees ALTER COLUMN is_active SET DEFAULT FALSE;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'draft';
ALTER TABLE project_tasks ALTER COLUMN completed SET DEFAULT TRUE;
ALTER TABLE project_tasks ALTER COLUMN category SET DEFAULT 'general';

ALTER TABLE departments ALTER COLUMN dept_name SET NOT NULL;
ALTER TABLE employees ALTER COLUMN email SET NOT NULL;
ALTER TABLE projects ALTER COLUMN project_name SET NOT NULL;
ALTER TABLE project_tasks ALTER COLUMN summary SET NOT NULL;
ALTER TABLE project_members ALTER COLUMN joined_at SET NOT NULL;

INSERT INTO departments (dept_name, location, budget, internal_code) VALUES ('Engineering', 'Building A', 500000.00, 'ENG-01');
INSERT INTO departments (dept_name, location, budget, internal_code) VALUES ('Marketing', 'Building B', 250000.00, 'MKT-02');
INSERT INTO employees (fname, lname, email, job_title) VALUES ('John', 'Doe', 'john.doe@corp.com', 'Manager');
INSERT INTO employees (fname, lname, email, job_title) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 'Developer');
INSERT INTO projects (project_name, status) VALUES ('Migration 2024', 'active');
INSERT INTO project_tasks (summary, project_id, priority) VALUES ('Setup Database', 1, 1);