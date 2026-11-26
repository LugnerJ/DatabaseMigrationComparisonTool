DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS project_manager;

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE ROLE project_manager WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    full_name VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary INTEGER,
    status VARCHAR(50)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(emp_id),
    priority INTEGER,
    description TEXT
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255),
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    project_id INTEGER REFERENCES projects(project_id),
    role_description VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO departments (dept_id, name, budget, location) VALUES (1, 'Engineering', 500000.00, 'New York');
INSERT INTO departments (dept_id, name, budget, location) VALUES (2, 'Sales', 250000.00, 'London');

INSERT INTO employees (emp_id, dept_id, full_name, email, salary, status) VALUES (101, 1, 'Alice Smith', 'alice@company.com', 95000, 'active');
INSERT INTO employees (emp_id, dept_id, full_name, email, salary, status) VALUES (102, 1, 'Bob Jones', 'bob@company.com', 85000, 'active');

INSERT INTO projects (project_id, name, start_date, end_date, manager_id, priority) VALUES (50, 'Cloud Migration', '2023-01-01', '2024-01-01', 101, 1);
INSERT INTO projects (project_id, name, start_date, end_date, manager_id, priority) VALUES (51, 'App Redesign', '2023-06-01', '2023-12-01', 102, 2);

INSERT INTO tasks (task_id, project_id, title, due_date, estimated_hours) VALUES (1001, 50, 'Setup VPC', '2023-02-01', 40);
INSERT INTO tasks (task_id, project_id, title, due_date, estimated_hours) VALUES (1002, 50, 'DB Migration', '2023-03-01', 120);

INSERT INTO project_assignments (assignment_id, emp_id, project_id, role_description) VALUES (5001, 101, 50, 'Lead');
INSERT INTO project_assignments (assignment_id, emp_id, project_id, role_description) VALUES (5002, 102, 51, 'Developer');

GRANT SELECT ON departments TO manager_role;
GRANT SELECT ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_role;
GRANT SELECT ON project_assignments TO manager_role;

GRANT SELECT ON employees TO developer_role;
GRANT SELECT ON projects TO developer_role;
GRANT SELECT, UPDATE ON tasks TO developer_role;

GRANT manager_role TO project_manager;

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE tasks ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN is_primary BOOLEAN DEFAULT FALSE;

UPDATE employees SET phone_number = '555-0101' WHERE emp_id = 101;
UPDATE employees SET phone_number = '555-0102' WHERE emp_id = 102;

UPDATE projects SET category = 'Infrastructure' WHERE project_id = 50;
UPDATE projects SET category = 'UI/UX' WHERE project_id = 51;

UPDATE tasks SET severity_level = 'High' WHERE task_id = 1001;
UPDATE tasks SET severity_level = 'Medium' WHERE task_id = 1002;

UPDATE departments SET internal_code = 'ENG-01' WHERE dept_id = 1;
UPDATE departments SET internal_code = 'SLS-01' WHERE dept_id = 2;

UPDATE project_assignments SET is_primary = TRUE WHERE assignment_id = 5001;
UPDATE project_assignments SET is_primary = TRUE WHERE assignment_id = 5002;

ALTER TABLE employees ALTER COLUMN status SET DEFAULT 'active';
ALTER TABLE tasks ALTER COLUMN is_completed SET DEFAULT FALSE;
ALTER TABLE projects ALTER COLUMN priority SET DEFAULT 3;
ALTER TABLE departments ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE project_assignments ALTER COLUMN is_primary SET DEFAULT FALSE;

ALTER TABLE employees ADD COLUMN last_review_date DATE;
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE tasks ADD COLUMN assigned_to_id INTEGER;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE project_assignments ADD COLUMN hours_logged INTEGER DEFAULT 0;

ALTER TABLE employees DROP COLUMN hire_date;
ALTER TABLE projects DROP COLUMN description;
ALTER TABLE tasks DROP COLUMN estimated_hours;
ALTER TABLE departments DROP COLUMN budget;
ALTER TABLE project_assignments DROP COLUMN role_description;

ALTER TABLE employees ADD COLUMN hire_date DATE;
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE departments ADD COLUMN budget NUMERIC(15, 2);
ALTER TABLE project_assignments ADD COLUMN role_description VARCHAR(100);

ALTER TABLE employees ALTER COLUMN phone_number SET DEFAULT '000-0000';
ALTER TABLE projects ALTER COLUMN category SET DEFAULT 'General';
ALTER TABLE tasks ALTER COLUMN severity_level SET DEFAULT 'Low';
ALTER TABLE departments ALTER COLUMN internal_code SET DEFAULT 'N/A';
ALTER TABLE project_assignments ALTER COLUMN is_primary SET DEFAULT FALSE;

ALTER TABLE employees RENAME TO staff_members;
ALTER TABLE staff_members RENAME TO employees;
ALTER TABLE projects RENAME COLUMN priority TO importance_level;
ALTER TABLE tasks RENAME COLUMN title TO task_name;
ALTER TABLE departments RENAME COLUMN name TO dept_name;

ALTER TABLE employees ALTER COLUMN full_name TYPE VARCHAR(300);
ALTER TABLE tasks ALTER COLUMN task_name TYPE VARCHAR(300);
ALTER TABLE projects ALTER COLUMN name TYPE VARCHAR(300);
ALTER TABLE departments ALTER COLUMN dept_name TYPE VARCHAR(300);
ALTER TABLE project_assignments ALTER COLUMN role_description TYPE VARCHAR(200);

ALTER TABLE employees ADD COLUMN full_time BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15,2);
ALTER TABLE tasks ADD COLUMN dependency_id INTEGER;
ALTER TABLE departments ADD COLUMN head_manager_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN approval_status VARCHAR(20) DEFAULT 'pending';

ALTER TABLE employees ALTER COLUMN status SET STORAGE EXTENDED;
ALTER TABLE projects ALTER COLUMN name SET STORAGE EXTENDED;
ALTER TABLE tasks ALTER COLUMN task_name SET STORAGE EXTENDED;
ALTER TABLE departments ALTER COLUMN dept_name SET STORAGE EXTENDED;
ALTER TABLE project_assignments ALTER COLUMN approval_status SET STORAGE PLAIN;

UPDATE projects SET budget_estimate = 10000.00 WHERE project_id = 50;
UPDATE projects SET budget_estimate = 5000.00 WHERE project_id = 51;

UPDATE departments SET head_manager_id = 101 WHERE dept_id = 1;
UPDATE departments SET head_manager_id = 102 WHERE dept_id = 2;

UPDATE project_assignments SET approval_status = 'approved' WHERE assignment_id = 5001;
UPDATE project_assignments SET approval_status = 'approved' WHERE assignment_id = 5002;

ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(200);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(200);
ALTER TABLE tasks ADD COLUMN created_by_id INTEGER;
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN notes TEXT;

ALTER TABLE employees ALTER COLUMN emergency_contact SET DEFAULT 'N/A';
ALTER TABLE projects ALTER COLUMN client_name SET DEFAULT 'Internal';
ALTER TABLE tasks ALTER COLUMN created_by_id SET DEFAULT 0;
ALTER TABLE departments ALTER COLUMN region SET DEFAULT 'Global';
ALTER TABLE project_assignments ALTER COLUMN notes SET DEFAULT 'None';

ALTER TABLE employees ADD COLUMN access_level INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN archived_at TIMESTAMP;
ALTER TABLE departments ADD COLUMN building_number INTEGER DEFAULT 1;
ALTER TABLE project_assignments ADD COLUMN verified_at TIMESTAMP;

ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE projects ADD COLUMN phase VARCHAR(50) DEFAULT 'planning';
ALTER TABLE tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN project_role_id INTEGER;

ALTER TABLE employees ALTER COLUMN last_login SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ALTER COLUMN phase SET DEFAULT 'planning';
ALTER TABLE tasks ALTER COLUMN sprint_id SET DEFAULT 0;
ALTER TABLE departments ALTER COLUMN parent_dept_id SET DEFAULT 0;
ALTER TABLE project_assignments ALTER COLUMN project_role_id SET DEFAULT 0;

ALTER TABLE employees ADD COLUMN bio TEXT;
ALTER TABLE projects ADD COLUMN tag_list TEXT;
ALTER TABLE tasks ADD COLUMN effort_estimate INTEGER;
ALTER TABLE departments ADD COLUMN cost_center VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN evaluation_score INTEGER DEFAULT 0;

ALTER TABLE employees ALTER COLUMN bio SET DEFAULT 'No bio provided';
ALTER TABLE projects ALTER COLUMN tag_list SET DEFAULT 'general';
ALTER TABLE tasks ALTER COLUMN effort_estimate SET DEFAULT 0;
ALTER TABLE departments ALTER COLUMN cost_center SET DEFAULT '000';
ALTER TABLE project_assignments ALTER COLUMN evaluation_score SET DEFAULT 0;

ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(20) DEFAULT 'en';
ALTER TABLE projects ADD COLUMN quality_score INTEGER DEFAULT 100;
ALTER TABLE tasks ADD COLUMN recurrence_rule VARCHAR(100);
ALTER TABLE departments ADD COLUMN head_count_limit INTEGER DEFAULT 50;
ALTER TABLE project_assignments ADD COLUMN time_zone VARCHAR(50) DEFAULT 'UTC';

ALTER TABLE employees ALTER COLUMN preferred_language SET DEFAULT 'en';
ALTER TABLE projects ALTER COLUMN quality_score SET DEFAULT 100;
ALTER TABLE tasks ALTER COLUMN recurrence_rule SET DEFAULT 'none';
ALTER TABLE departments ALTER COLUMN head_count_limit SET DEFAULT 50;
ALTER TABLE project_assignments ALTER COLUMN time_zone SET DEFAULT 'UTC';

ALTER TABLE employees ADD COLUMN avatar_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN repository_url VARCHAR(500);
ALTER TABLE tasks ADD COLUMN verification_code VARCHAR(50);
ALTER TABLE departments ADD COLUMN office_hours VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN security_clearance INTEGER DEFAULT 1;

ALTER TABLE employees ALTER COLUMN avatar_url SET DEFAULT 'default.png';
ALTER TABLE projects ALTER COLUMN repository_url SET DEFAULT 'N/A';
ALTER TABLE tasks ALTER COLUMN verification_code SET DEFAULT '000000';
ALTER TABLE departments ALTER COLUMN office_hours SET DEFAULT '9-5';
ALTER TABLE project_assignments ALTER COLUMN security_clearance SET DEFAULT 1;

ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN parent_project_id INTEGER DEFAULT 0;
ALTER TABLE tasks ADD COLUMN flag_color VARCHAR(10) DEFAULT 'white';
ALTER TABLE departments ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN mentor_id INTEGER DEFAULT 0;

ALTER TABLE employees ALTER COLUMN secondary_email SET DEFAULT 'none';
ALTER TABLE projects ALTER COLUMN parent_project_id SET DEFAULT 0;
ALTER TABLE tasks ALTER COLUMN flag_color SET DEFAULT 'white';
ALTER TABLE departments ALTER COLUMN is_remote SET DEFAULT FALSE;
ALTER TABLE project_assignments ALTER COLUMN mentor_id SET DEFAULT 0;

ALTER TABLE employees ADD COLUMN hire_reason VARCHAR(255);
ALTER TABLE projects ADD COLUMN completion_date TIMESTAMP;
ALTER TABLE tasks ADD COLUMN last_updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE departments ADD COLUMN founding_date DATE;
ALTER TABLE project_assignments ADD COLUMN review_status VARCHAR(20) DEFAULT 'none';

ALTER TABLE employees ALTER COLUMN hire_reason SET DEFAULT 'none';
ALTER TABLE tasks ALTER COLUMN last_updated_at SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_assignments ALTER COLUMN review_status SET DEFAULT 'none';

ALTER TABLE employees ADD COLUMN clearance_level INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN owner_id INTEGER DEFAULT 0;
ALTER TABLE tasks ADD COLUMN category_id INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN parent_node_id INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN assigned_role VARCHAR(50) DEFAULT 'member';

ALTER TABLE employees ALTER COLUMN clearance_level SET DEFAULT 0;
ALTER TABLE projects ALTER COLUMN owner_id SET DEFAULT 0;
ALTER TABLE tasks ALTER COLUMN category_id SET DEFAULT 0;
ALTER TABLE departments ALTER COLUMN parent_node_id SET DEFAULT 0;
ALTER TABLE project_assignments ALTER COLUMN assigned_role SET DEFAULT 'member'