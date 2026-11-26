DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS db_manager;
DROP USER IF EXISTS db_analyst;

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    job_title VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) UNIQUE,
    head_employee_id INTEGER REFERENCES employees(id),
    budget NUMERIC(20, 2),
    location VARCHAR(200),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(200),
    department_id INTEGER REFERENCES departments(id),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INTEGER,
    budget_allocated NUMERIC(20, 2),
    description TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role VARCHAR(50),
    joined_date DATE DEFAULT CURRENT_DATE,
    UNIQUE(project_id, employee_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES employees(id),
    title VARCHAR(255),
    details TEXT,
    status VARCHAR(50),
    due_date DATE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    completion_percentage INTEGER,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER db_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER db_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO db_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO db_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO db_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO db_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO db_manager;

GRANT SELECT ON employees TO db_analyst;
GRANT SELECT ON departments TO db_analyst;
GRANT SELECT ON projects TO db_analyst;
GRANT SELECT ON project_members TO db_analyst;
GRANT SELECT ON project_tasks TO db_analyst;

INSERT INTO employees (first_name, last_name, email, salary, job_title) VALUES ('Alice', 'Smith', 'alice@company.com', 85000.00, 'Manager');
INSERT INTO employees (first_name, last_name, email, salary, job_title) VALUES ('Bob', 'Jones', 'bob@company.com', 65000.00, 'Developer');
INSERT INTO employees (first_name, last_name, email, salary, job_title) VALUES ('Charlie', 'Brown', 'charlie@company.com', 70000.00, 'Designer');

INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000.00, 'Building A');
INSERT INTO departments (name, budget, location) VALUES ('Design', 200000.00, 'Building B');

INSERT INTO projects (name, department_id, start_date, end_date, status, priority, budget_allocated) VALUES ('Migration Project', 1, '2023-01-01', '2023-12-31', 'In Progress', 1, 100000.00);
INSERT INTO projects (name, department_id, start_date, end_date, status, priority, budget_allocated) VALUES ('UI Refresh', 2, '2023-06-01', '2023-09-01', 'Planned', 2, 50000.00);

INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 1, 'Lead');
INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 2, 'Developer');
INSERT INTO project_members (project_id, employee_id, role) VALUES (2, 3, 'Lead');

INSERT INTO project_tasks (project_id, assigned_to, title, status, due_date, estimated_hours, completion_percentage) VALUES (1, 2, 'Setup DB', 'Completed', '2023-02-01', 40, 100);
INSERT INTO project_tasks (project_id, assigned_to, title, status, due_date, estimated_hours, completion_percentage) VALUES (1, 2, 'Write Migrations', 'In Progress', '2023-03-01', 80, 50);
INSERT INTO project_tasks (project_id, assigned_to, title, status, due_date, estimated_hours, completion_percentage) VALUES (2, 3, 'Create Mockups', 'Pending', '2023-06-15', 30, 0);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN department_id INTEGER;
ALTER TABLE employees ADD COLUMN manager_id INTEGER;
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE employees ADD COLUMN access_level INTEGER;
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE employees ADD COLUMN notes TEXT;
ALTER TABLE employees ADD COLUMN preference_language VARCHAR(10);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN tax_id VARCHAR(50);

ALTER TABLE projects ADD COLUMN version VARCHAR(20);
ALTER TABLE projects ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN owner_id INTEGER;
ALTER TABLE projects ADD COLUMN tags VARCHAR(255);
ALTER TABLE projects ADD COLUMN kpi_goal VARCHAR(255);
ALTER TABLE projects ADD COLUMN audit_log TEXT;
ALTER TABLE projects ADD COLUMN environment VARCHAR(50);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;

ALTER TABLE project_tasks ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN review_required BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN reviewer_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN time_spent_total INTEGER;
ALTER TABLE project_tasks ADD COLUMN comments TEXT;
ALTER TABLE project_tasks ADD COLUMN attachment_url VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN sub_task_count INTEGER;

ALTER TABLE departments ADD COLUMN phone_extension VARCHAR(10);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE departments ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN cost_center VARCHAR(20);
ALTER TABLE departments ADD COLUMN group_id INTEGER;
ALTER TABLE departments ADD COLUMN email_alias VARCHAR(100);
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER;
ALTER TABLE departments ADD COLUMN operational_hours VARCHAR(100);
ALTER TABLE departments ADD COLUMN website_url VARCHAR(255);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);

ALTER TABLE project_members ADD COLUMN hours_allocated_per_week INTEGER;
ALTER TABLE project_members ADD COLUMN vacation_notice_period INTEGER;
ALTER TABLE project_members ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE project_members ADD COLUMN is_external BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN remote_access_granted BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN device_id_assigned VARCHAR(100);
ALTER TABLE project_members ADD COLUMN training_status VARCHAR(50);
ALTER TABLE project_members ADD COLUMN certification_number VARCHAR(100);
ALTER TABLE project_members ADD COLUMN last_review_date DATE;
ALTER TABLE project_members ADD COLUMN performance_rating INTEGER;