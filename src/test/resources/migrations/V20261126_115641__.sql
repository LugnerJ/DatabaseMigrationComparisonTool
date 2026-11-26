DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(50) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE,
    job_title VARCHAR(100),
    phone_number VARCHAR(20)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    lead_id INTEGER REFERENCES employees(id),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned',
    priority INTEGER DEFAULT 1,
    description TEXT,
    estimated_hours INTEGER
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assignee_id INTEGER REFERENCES employees(id),
    title VARCHAR(255) NOT NULL,
    deadline TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    complexity_level INTEGER,
    tags VARCHAR(255),
    notes TEXT,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT, UPDATE(is_completed, notes) ON project_tasks TO developer_user;

INSERT INTO departments (name, code, location, budget) VALUES ('Engineering', 'ENG-001', 'Floor 1', 500000.00);
INSERT INTO departments (name, code, location, budget) VALUES ('HR', 'HR-002', 'Floor 2', 100000.00);
INSERT INTO departments (name, code, location, budget) VALUES ('Sales', 'SAL-003', 'Floor 3', 250000.00);
INSERT INTO departments (name, code, location, budget) VALUES ('Marketing', 'MKT-004', 'Floor 4', 150000.00);
INSERT INTO departments (name, code, location, budget) VALUES ('Operations', 'OPS-005', 'Floor 5', 300000.00);

INSERT INTO employees (department_id, first_name, last_name, email, job_title) VALUES (1, 'Alice', 'Smith', 'alice@company.com', 'Senior Dev');
INSERT INTO employees (department_id, first_name, last_name, email, job_title) VALUES (1, 'Bob', 'Jones', 'bob@company.com', 'Junior Dev');
INSERT INTO employees (department_id, first_name, last_name, email, job_title) VALUES (3, 'Charlie', 'Brown', 'charlie@company.com', 'Sales Rep');

INSERT INTO projects (name, lead_id, start_date, status, estimated_hours) VALUES ('Cloud Migration', 1, '2023-01-01', 'in-progress', 500);
INSERT INTO projects (name, lead_id, start_date, status, estimated_hours) VALUES ('Website Redesign', 1, '2023-06-01', 'planned', 200);

INSERT INTO project_tasks (project_id, assignee_id, title, complexity_level) VALUES (1, 2, 'Setup AWS environment', 5);
INSERT INTO project_tasks (project_id, assignee_id, title, complexity_level) VALUES (1, 1, 'Review security groups', 3);
INSERT INTO project_tasks (project_id, assignee_id, title, complexity_level) VALUES (2, 2, 'Update landing page', 2);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN country VARCHAR(50);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE departments ADD COLUMN department_head_id INTEGER;
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN estimated_cost NUMERIC(12, 2);
ALTER TABLE departments ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;