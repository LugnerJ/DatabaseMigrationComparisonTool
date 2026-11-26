DROP TABLE IF EXISTS project_memberships;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS developer_user;
CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    established_date DATE
);
CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(255) NOT NULL,
    last_name VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    salary NUMERIC(12, 2),
    hire_date DATE DEFAULT CURRENT_DATE,
    department_id INTEGER REFERENCES departments(department_id)
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(employee_id),
    priority_level INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    status VARCHAR(50),
    estimated_hours INTEGER,
    actual_hours INTEGER,
    due_date TIMESTAMP,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_name VARCHAR(100),
    assigned_date DATE
);
CREATE TABLE project_memberships (
    membership_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    access_level VARCHAR(50)
);
CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE developer_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_memberships TO manager_user;
GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, UPDATE(status, actual_hours) ON project_tasks TO developer_user;
GRANT SELECT ON project_assignments TO developer_user;
GRANT SELECT ON project_memberships TO developer_user;
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(255);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN office_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(255);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(50);
ALTER TABLE employees ADD COLUMN job_title VARCHAR(255);
ALTER TABLE employees ADD COLUMN skill_level INTEGER;
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(50);
ALTER TABLE employees ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN building_access_code VARCHAR(100);
ALTER TABLE projects ADD COLUMN budget_allocated NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN funding_source VARCHAR(255);
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(100);
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE projects ADD COLUMN stakeholders_list TEXT;
ALTER TABLE projects ADD COLUMN technical_notes TEXT;
ALTER TABLE projects ADD COLUMN github_repo_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN jira_ticket_link VARCHAR(500);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN maintenance_period_months INTEGER;
ALTER TABLE project_tasks ADD COLUMN priority_weight DECIMAL(5, 2);
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN assignee_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE project_tasks ADD COLUMN tags VARCHAR(255)[];
ALTER TABLE project_tasks ADD COLUMN color_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN verification_required BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN automated_test_suite_url VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN documentation_link VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN completion_percentage INTEGER;
INSERT INTO departments VALUES (1, 'Engineering', 1000000.00, 'Floor 1', '2020-01-01');
INSERT INTO departments VALUES (2, 'Design', 500000.00, 'Floor 2', '2020-02-01');
INSERT INTO employees (employee_id, first_name, last_name, email, salary, department_id) VALUES (1, 'Alice', 'Smith', 'alice@company.com', 95000.00, 1);
INSERT INTO employees (employee_id, first_name, last_name, email, salary, department_id) VALUES (2, 'Bob', 'Jones', 'bob@company.com', 85000.00, 1);
INSERT INTO projects (project_id, title, description, manager_id, priority_level) VALUES (1, 'Cloud Migration', 'Migrate all servers to AWS', 1, 1);
INSERT INTO project_tasks (task_id, project_id, task_name, status, estimated_hours) VALUES (1, 1, 'Setup VPC', 'In Progress', 40);
INSERT INTO project_tasks (task_id, project_id, task_name, status, estimated_hours) VALUES (2, 1, 'Configure Security Groups', 'Pending', 20);
INSERT INTO project_assignments VALUES (1, 1, 2, 'Lead Developer', '2023-10-01');
INSERT INTO project_memberships VALUES (1, 1, 2, 'Admin');