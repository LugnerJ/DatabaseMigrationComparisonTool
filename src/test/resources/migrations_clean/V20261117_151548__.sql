DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS department_staff;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS company_assets;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS auditor_role;
DROP USER IF EXISTS alice_mgr;
DROP USER IF EXISTS bob_dev;
DROP USER IF EXISTS charlie_aud;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    location_code INTEGER,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE department_staff (
    staff_id INTEGER PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    full_name VARCHAR(255),
    role_title VARCHAR(100),
    salary_grade INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255),
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    priority_level INTEGER
);

CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    staff_id INTEGER REFERENCES department_staff(staff_id),
    allocation_percentage INTEGER,
    assigned_role VARCHAR(50)
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_title VARCHAR(255),
    estimated_hours INTEGER,
    status_code VARCHAR(20),
    assigned_to_staff_id INTEGER REFERENCES department_staff(staff_id)
);

CREATE TABLE company_assets (
    asset_id INTEGER PRIMARY KEY,
    asset_name VARCHAR(255),
    purchase_date DATE,
    depreciation_rate REAL,
    managed_by_dept INTEGER REFERENCES departments(dept_id)
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE ROLE auditor_role;

CREATE USER alice_mgr WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER bob_dev WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER charlie_aud WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT manager_role TO alice_mgr;
GRANT developer_role TO bob_dev;
GRANT auditor_role TO charlie_aud;

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks, project_members TO developer_role;
GRANT SELECT ON departments, department_staff, projects, company_assets TO auditor_role;

INSERT INTO departments (dept_id, dept_name, location_code) VALUES (1, 'Engineering', 101);
INSERT INTO departments (dept_id, dept_name, location_code) VALUES (2, 'Marketing', 102);
INSERT INTO departments (dept_id, dept_name, location_code) VALUES (3, 'Finance', 103);
INSERT INTO department_staff (staff_id, dept_id, full_name, role_title, salary_grade) VALUES (1001, 1, 'Alice Smith', 'Manager', 10);
INSERT INTO department_staff (staff_id, dept_id, full_name, role_title, salary_grade) VALUES (1002, 1, 'Bob Jones', 'Developer', 8);
INSERT INTO projects (project_id, project_name, budget, start_date, priority_level) VALUES (50, 'Alpha System', 50000.00, '2023-01-01', 1);
INSERT INTO project_tasks (task_id, project_id, task_title, estimated_hours, status_code, assigned_to_staff_id) VALUES (900, 50, 'Database Schema Design', 40, 'IN_PROGRESS', 1002);
INSERT INTO company_assets (asset_id, asset_name, purchase_date, depreciation_rate, managed_by_dept) VALUES (777, 'Main Server', '2022-05-15', 0.15, 1);

ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN last_modified_by VARCHAR(100);
ALTER TABLE departments ADD COLUMN budget_cap NUMERIC(18, 2);
ALTER TABLE department_staff ADD COLUMN hire_date DATE;
ALTER TABLE company_assets ADD COLUMN serial_number VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN priority_rank INTEGER;
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE departments ADD COLUMN head_of_dept_staff_id INTEGER;
ALTER TABLE project_members ADD COLUMN joined_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE company_assets ADD COLUMN maintenance_interval_months INTEGER;

INSERT INTO departments (dept_id, dept_name, location_code, budget_cap) VALUES (4, 'Human Resources', 104, 150000.00);
INSERT INTO department_staff (staff_id, dept_id, full_name, role_title, salary_grade, hire_date) VALUES (1003, 4, 'Charlie Brown', 'Analyst', 7, '2023-03-01');
INSERT INTO projects (project_id, project_name, budget, start_date, priority_level, version_number, risk_level) VALUES (51, 'Beta Module', 25000.00, '2023-06-01', 2, 1, 'LOW');
INSERT INTO project_tasks (task_id, project_id, task_title, estimated_hours, status_code, assigned_to_staff_id, priority_rank) VALUES (901, 51, 'UI Prototyping', 20, 'BACKLOG', 1002, 5);
INSERT INTO company_assets (asset_id, asset_name, purchase_date, depreciation_rate, managed_by_dept, serial_number, maintenance_interval_months) VALUES (778, 'Laptop Pro', '2023-07-20', 0.20, 1, 'SN-998877', 12);
INSERT INTO projects (project_id, project_name, budget, start_date, priority_level, version_number, risk_level) VALUES (52, 'Gamma Research', 75000.00, '2023-08-01', 3, 1, 'MEDIUM');
INSERT INTO department_staff (staff_id, dept_id, full_name, role_title, salary_grade, hire_date) VALUES (1004, 3, 'David King', 'Accountant', 9, '2022-10-15');
INSERT INTO project_tasks (task_id, project_id, task_title, estimated_hours, status_code, assigned_to_staff_id, priority_rank) VALUES (902, 52, 'Cost Calculation', 30, 'NOT_STARTED', 1004, 2);
INSERT INTO departments (dept_id, dept_name, location_code, budget_cap, head_of_dept_staff_id) VALUES (5, 'Operations', 105, 500000.00, 1001);
INSERT INTO company_assets (asset_id, asset_name, purchase_date, depreciation_rate, managed_by_dept, serial_number, maintenance_interval_months) VALUES (779, 'Office Printer', '2023-09-01', 0.10, 5, 'SN-112233', 6)