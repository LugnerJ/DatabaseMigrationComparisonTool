DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    salary NUMERIC(12, 2),
    hire_date DATE,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(20),
    manager_id INTEGER REFERENCES employees(employee_id)
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(200),
    priority INTEGER,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    deadline TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    project_id INTEGER REFERENCES projects(project_id),
    role VARCHAR(50),
    assigned_at DATE
);

CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_user;

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON tasks TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;

INSERT INTO departments (department_id, name, location, budget) VALUES (1, 'Engineering', 'New York', 500000.00);
INSERT INTO departments (department_id, name, location, budget) VALUES (2, 'Marketing', 'London', 300000.00);
INSERT INTO departments (department_id, name, location, budget) VALUES (3, 'HR', 'Berlin', 150000.00);

INSERT INTO employees (employee_id, department_id, first_name, last_name, email, salary, hire_date) VALUES (101, 1, 'Alice', 'Smith', 'alice@company.com', 95000.00, '2020-01-15');
INSERT INTO employees (employee_id, department_id, first_name, last_name, email, salary, hire_date) VALUES (102, 1, 'Bob', 'Jones', 'bob@company.com', 88000.00, '2021-03-22');
INSERT INTO employees (employee_id, department_id, first_name, last_name, email, salary, hire_date) VALUES (103, 2, 'Charlie', 'Brown', 'charlie@company.com', 75000.00, '2019-11-05');

INSERT INTO projects (project_id, title, description, start_date, end_date, status, manager_id) VALUES (1, 'Alpha', 'Cloud Migration', '2023-01-01', '2023-12-31', 'IN_PROGRESS', 101);
INSERT INTO projects (project_id, title, description, start_date, end_date, status, manager_id) VALUES (2, 'Beta', 'Brand Refresh', '2023-06-01', '2024-06-01', 'PLANNING', 103);

INSERT INTO tasks (task_id, project_id, title, priority, estimated_hours, actual_hours, deadline) VALUES (1001, 1, 'Analyze Infrastructure', 1, 40, 35, '2023-02-01 17:00:00');
INSERT INTO tasks (task_id, project_id, title, priority, estimated_hours, actual_hours, deadline) VALUES (1002, 1, 'Setup Kubernetes', 1, 120, 110, '2023-05-15 17:00:00');
INSERT INTO tasks (task_id, project_id, title, priority, estimated_hours, actual_hours, deadline) VALUES (1003, 2, 'Logo Design', 2, 20, 15, '2023-07-01 17:00:00');

INSERT INTO project_assignments (assignment_id, employee_id, project_id, role, assigned_at) VALUES (1, 101, 1, 'Lead Architect', '2023-01-01');
INSERT INTO project_assignments (assignment_id, employee_id, project_id, role, assigned_at) VALUES (2, 102, 1, 'DevOps Engineer', '2023-01-01');
INSERT INTO project_assignments (assignment_id, employee_id, project_id, role, assigned_at) VALUES (3, 103, 2, 'Marketing Manager', '2023-06-01');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN priority_score INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE tasks ADD COLUMN created_by_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;

UPDATE employees SET salary = salary * 1.05 WHERE department_id = 1;
UPDATE projects SET status = 'COMPLETED' WHERE end_date < CURRENT_DATE;
UPDATE tasks SET priority = priority + 1 WHERE estimated_hours > 100;
UPDATE departments SET internal_code = 'ENG-01' WHERE department_id = 1;
UPDATE departments SET internal_code = 'MKT-01' WHERE department_id = 2;
UPDATE departments SET internal_code = 'HR-01' WHERE department_id = 3;

ALTER TABLE employees ALTER COLUMN first_name SET NOT NULL;
ALTER TABLE employees ALTER COLUMN last_name SET NOT NULL;
ALTER TABLE projects ALTER COLUMN title SET NOT NULL;
ALTER TABLE tasks ALTER COLUMN project_id SET NOT NULL;
ALTER TABLE project_assignments ALTER COLUMN employee_id SET NOT NULL;

INSERT INTO tasks (task_id, project_id, title, priority, estimated_hours, actual_hours, deadline) VALUES (1004, 1, 'Final Cleanup', 3, 10, 5, '2023-12-25 17:00:00');
INSERT INTO tasks (task_id, project_id, title, priority, estimated_hours, actual_hours, deadline) VALUES (1005, 2, 'Ad Campaign', 1, 50, 40, '2024-01-10 17:00:00');

ALTER TABLE projects ADD COLUMN category VARCHAR(50);
UPDATE projects SET category = 'IT' WHERE project_id = 1;
UPDATE projects SET category = 'Marketing' WHERE project_id = 2;

ALTER TABLE departments ADD COLUMN region VARCHAR(50);
UPDATE departments SET region = 'NA' WHERE department_id = 1;
UPDATE departments SET region = 'EMEA' WHERE department_id = 2;
UPDATE departments SET region = 'EMEA' WHERE department_id = 3;

ALTER TABLE employees ADD COLUMN manager_id INTEGER;
UPDATE employees SET manager_id = 101 WHERE employee_id = 102;

ALTER TABLE tasks ADD COLUMN description_extra TEXT;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN internal_notes TEXT;

CREATE INDEX idx_employee_email ON employees(email);
CREATE INDEX idx_project_status ON projects(status);
CREATE INDEX idx_task_deadline ON tasks(deadline);
CREATE INDEX idx_department_id ON employees(department_id);
CREATE INDEX idx_project_manager ON projects(manager_id);
CREATE INDEX idx_assignment_project ON project_assignments(project_id);
CREATE INDEX idx_assignment_employee ON project_assignments(employee_id);

INSERT INTO employees (employee_id, department_id, first_name, last_name, email, salary, hire_date) VALUES (104, 3, 'David', 'Wilson', 'david@company.com', 60000.00, '2022-05-10');
INSERT INTO employees (employee_id, department_id, first_name, last_name, email, salary, hire_date) VALUES (105, 1, 'Eva', 'Green', 'eva@company.com', 92000.00, '2021-08-12');
INSERT INTO employees (employee_id, department_id, first_name, last_name, email, salary, hire_date) VALUES (106, 2, 'Frank', 'Wright', 'frank@company.com', 71000.00, '2020-09-30');

ALTER TABLE departments ADD COLUMN is_remote_enabled BOOLEAN DEFAULT FALSE;
UPDATE departments SET is_remote_enabled = TRUE WHERE department_id = 1;

ALTER TABLE projects ALTER COLUMN priority_score SET DEFAULT 1;
ALTER TABLE project_assignments ADD COLUMN hours_allocated INTEGER DEFAULT 0;

INSERT INTO tasks (task_id, project_id, title, priority, estimated_hours, actual_hours, deadline) VALUES (1006, 2, 'Social Media Post', 2, 5, 2, '2024-02-01 17:00:00');

ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 50000.00;
ALTER TABLE tasks ALTER COLUMN priority SET DEFAULT 1;

ALTER TABLE departments ADD COLUMN office_capacity INTEGER;
UPDATE departments SET office_capacity = 50 WHERE department_id = 1;
UPDATE departments SET office_capacity = 30 WHERE department_id = 2;
UPDATE departments SET office_capacity = 20 WHERE department_id = 3;

ALTER TABLE projects ADD COLUMN security_level INTEGER DEFAULT 1;
ALTER TABLE employees ADD COLUMN security_clearance VARCHAR(20) DEFAULT 'Low';

ALTER TABLE projects ADD COLUMN project_lead_email VARCHAR(100);
UPDATE projects SET project_lead_email = 'alice@company.com' WHERE project_id = 1;

ALTER TABLE tasks ADD COLUMN milestone VARCHAR(50);
UPDATE tasks SET milestone = 'Phase 1' WHERE task_id <= 1002;
UPDATE tasks SET milestone = 'Phase 2' WHERE task_id > 1002;

ALTER TABLE employees ADD COLUMN skills TEXT;
UPDATE employees SET skills = 'Java, SQL, Python' WHERE employee_id = 101;
UPDATE employees SET skills = 'Go, Docker, Kubernetes' WHERE employee_id = 102;

ALTER TABLE project_assignments ALTER COLUMN role SET DEFAULT 'Contributor';

INSERT INTO tasks (task_id, project_id, title, priority, estimated_hours, actual_hours, deadline) VALUES (1007, 1, 'Final Documentation', 2, 10, 8, '2023-12-30 17:00:00');

ALTER TABLE departments ADD COLUMN manager_employee_id INTEGER;
UPDATE departments SET manager_employee_id = 101 WHERE department_id = 1;

ALTER TABLE employees ADD COLUMN bonus_percentage NUMERIC(5, 2) DEFAULT 0.00;
UPDATE employees SET bonus_percentage = 10.00 WHERE department_id = 1;

ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
UPDATE projects SET is_confidential = TRUE WHERE project_id = 1;

ALTER TABLE tasks ADD COLUMN review_status VARCHAR(20) DEFAULT 'Pending';
UPDATE tasks SET review_status = 'Approved' WHERE actual_hours < 20;

ALTER TABLE project_assignments ADD COLUMN feedback TEXT;
UPDATE project_assignments SET feedback = 'Excellent performance' WHERE employee_id = 101;

ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE employees ADD COLUMN gender VARCHAR(10);
ALTER TABLE employees ADD COLUMN nationality VARCHAR(50);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE departments ADD COLUMN building_name VARCHAR(50);
ALTER TABLE projects ADD COLUMN total_budget NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN currency VARCHAR(3);
ALTER TABLE tasks ADD COLUMN difficulty_level VARCHAR(20);

ALTER TABLE employees ALTER COLUMN bonus_percentage SET DEFAULT 0.00;
ALTER TABLE tasks ALTER COLUMN difficulty_level SET DEFAULT 'Medium';

INSERT INTO employees (employee_id, department_id, first_name, last_name, email, salary, hire_date) VALUES (107, 3, 'Grace', 'Hopper', 'grace@company.com', 120000.00, '2015-01-01');

ALTER TABLE projects ALTER COLUMN currency SET DEFAULT 'USD';
ALTER TABLE departments ALTER COLUMN building_name SET DEFAULT 'Main';

ALTER TABLE tasks ADD COLUMN dependency_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN hourly_rate NUMERIC(10, 2);

ALTER TABLE employees ADD COLUMN passport_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN tax_id VARCHAR(20);

UPDATE employees SET tax_id = 'TAX-101' WHERE employee_id = 101;
UPDATE employees SET tax_id = 'TAX-102' WHERE employee_id = 102;
UPDATE employees SET tax_id = 'TAX-103' WHERE employee_id = 103;

ALTER TABLE projects ADD COLUMN goal_statement TEXT;
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER;
ALTER TABLE tasks ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;

ALTER TABLE employees ALTER COLUMN nationality SET DEFAULT 'USA';
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'NEW';

ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(100);
ALTER TABLE projects ADD COLUMN access_code VARCHAR(20);

ALTER TABLE tasks ALTER COLUMN is_billable SET DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;

ALTER TABLE employees ADD COLUMN office_desk_id VARCHAR(10);
ALTER TABLE departments ADD COLUMN cost_center_id VARCHAR(20);
ALTER TABLE projects ADD COLUMN phase_count INTEGER DEFAULT 1;

ALTER TABLE tasks ADD COLUMN tag VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN status VARCHAR(20);

ALTER TABLE employees ALTER COLUMN gender SET DEFAULT 'Unknown';
ALTER TABLE departments ALTER COLUMN cost_center_id SET DEFAULT 'CC-000';

INSERT INTO employees (employee_id, department_id, first_name, last_name, email, salary, hire_date) VALUES (108, 2, 'Henry', 'Ford', 'henry@company.com', 85000.00, '2023-09-01');

ALTER TABLE projects ALTER COLUMN phase_count SET DEFAULT 1;
ALTER TABLE tasks ALTER COLUMN tag SET DEFAULT 'General';

ALTER TABLE project_assignments ALTER COLUMN status SET DEFAULT 'Active';
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(20);
ALTER TABLE departments ADD COLUMN head_count_limit INTEGER;
ALTER TABLE projects ADD COLUMN owner_name VARCHAR(100);

ALTER TABLE tasks ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN time_zone VARCHAR(50);

ALTER TABLE employees ALTER COLUMN preferred_language SET DEFAULT 'English';
ALTER TABLE departments ALTER COLUMN head_count_limit SET DEFAULT 100;
ALTER TABLE projects ALTER COLUMN owner_name SET DEFAULT 'N/A';

ALTER TABLE tasks ALTER COLUMN risk_level SET DEFAULT 'Low';
ALTER TABLE project_assignments ALTER COLUMN time_zone SET DEFAULT 'UTC';

INSERT INTO employees (employee_id, department_id, first_name, last_name, email, salary, hire_date) VALUES (109, 1, 'Ivy', 'Sun', 'ivy@company.com', 99000.00, '2023-10-15');

ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN methodology VARCHAR(50);
ALTER TABLE tasks ADD COLUMN assignment_count INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN note_count INTEGER DEFAULT 0;

ALTER TABLE employees ALTER COLUMN emergency_contact SET DEFAULT 'N/A';
ALTER TABLE departments ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE projects ALTER COLUMN methodology SET DEFAULT 'Agile';
ALTER TABLE tasks ALTER COLUMN assignment_count SET DEFAULT 0;
ALTER TABLE project_assignments ALTER COLUMN note_count SET DEFAULT 0;

COMMIT;