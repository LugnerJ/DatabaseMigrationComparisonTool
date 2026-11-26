DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS department_assignments;
DROP TABLE IF EXISTS employee_records;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_analyst;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee_records (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    department_id INTEGER REFERENCES departments(department_id),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE department_assignments (
    assignment_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employee_records(employee_id),
    department_id INTEGER REFERENCES departments(department_id),
    assigned_date DATE,
    role_title VARCHAR(100)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    priority_level INTEGER,
    status VARCHAR(50)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employee_records(employee_id),
    hours_allocated INTEGER,
    joined_date DATE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_days INTEGER,
    assigned_to INTEGER REFERENCES employee_records(employee_id)
);

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO app_admin;
GRANT SELECT, INSERT, UPDATE ON employee_records TO app_admin;
GRANT SELECT, INSERT, UPDATE ON department_assignments TO app_admin;
GRANT SELECT, INSERT, UPDATE ON projects TO app_admin;
GRANT SELECT, INSERT, UPDATE ON project_members TO app_admin;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO app_admin;

GRANT SELECT ON departments TO app_analyst;
GRANT SELECT ON employee_records TO app_analyst;
GRANT SELECT ON department_assignments TO app_analyst;
GRANT SELECT ON projects TO app_analyst;
GRANT SELECT ON project_members TO app_analyst;
GRANT SELECT ON project_tasks TO app_analyst;

INSERT INTO departments (name, office_location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, office_location, budget) VALUES ('HR', 'Building B', 100000.00);
INSERT INTO employee_records (first_name, last_name, email, hire_date, department_id) VALUES ('John', 'Doe', 'john.doe@corp.com', '2023-01-15', 1);
INSERT INTO employee_records (first_name, last_name, email, hire_date, department_id) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', '2023-02-20', 2);
INSERT INTO projects (project_name, start_date, end_date, priority_level, status) VALUES ('Cloud Migration', '2024-01-01', '2024-12-31', 1, 'In Progress');
INSERT INTO projects (project_name, start_date, end_date, priority_level, status) VALUES ('Internal Audit', '2024-03-01', '2024-06-01', 2, 'Planning');
INSERT INTO project_tasks (project_id, task_description, is_completed, estimated_days, assigned_to) VALUES (1, 'Setup Database', FALSE, 5, 1);
INSERT INTO project_tasks (project_id, task_description, is_completed, estimated_days, assigned_to) VALUES (1, 'Optimize Queries', FALSE, 10, 1);

ALTER TABLE employee_records ADD COLUMN internal_rank INTEGER DEFAULT 1;
ALTER TABLE employee_records ADD COLUMN salary_level VARCHAR(20) DEFAULT 'Junior';
ALTER TABLE projects ADD COLUMN manager_id INTEGER DEFAULT 1;
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN region_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE projects ADD COLUMN project_type VARCHAR(50);
ALTER TABLE employee_records ADD COLUMN performance_score INTEGER;
ALTER TABLE department_assignments ADD COLUMN is_primary BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN completion_date DATE;
ALTER TABLE projects ADD COLUMN total_budget NUMERIC(15, 2);
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE project_members ADD COLUMN role_description TEXT;
ALTER TABLE employee_records ADD COLUMN certification_count INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN cost_center VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN dependency_id INTEGER;
ALTER TABLE department_assignments ADD COLUMN end_date DATE;
ALTER TABLE employee_records ADD COLUMN office_phone VARCHAR(20);
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN objective_summary TEXT;
ALTER TABLE project_members ADD COLUMN weekly_contribution_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN audit_trail VARCHAR(255);
ALTER TABLE employee_records ADD COLUMN remote_work_status BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE projects ADD COLUMN security_clearance_required BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE department_assignments ADD COLUMN supervisor_id INTEGER;
ALTER TABLE employee_records ADD COLUMN last_review_date DATE;
ALTER TABLE projects ADD COLUMN project_tags VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN reviewer_id INTEGER;
ALTER TABLE departments ADD COLUMN building_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN sponsor_name VARCHAR(100);
ALTER TABLE project_members ADD COLUMN project_specific_id VARCHAR(50);
ALTER TABLE employee_records ADD COLUMN employment_type VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN error_log TEXT;
ALTER TABLE projects ADD COLUMN region_id INTEGER;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE project_tasks ADD COLUMN task_type VARCHAR(50);
ALTER TABLE employee_records ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN legacy_system_id VARCHAR(50);