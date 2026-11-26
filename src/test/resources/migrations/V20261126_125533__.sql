DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS company_departments;
DROP TABLE IF EXISTS employee_records;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE employee_records (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    hire_date DATE,
    salary NUMERIC(15, 2),
    email VARCHAR(255) UNIQUE,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE company_departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    office_location VARCHAR(200),
    budget_limit NUMERIC(15, 2),
    manager_id INTEGER REFERENCES employee_records(employee_id),
    established_date DATE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(250) NOT NULL,
    start_date DATE,
    end_date DATE,
    department_id INTEGER REFERENCES company_departments(department_id),
    priority_level INTEGER,
    project_code VARCHAR(50) UNIQUE
);

CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employee_records(employee_id),
    role_title VARCHAR(100),
    assignment_start DATE,
    assignment_end DATE
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employee_records(employee_id),
    due_date TIMESTAMP,
    status_code VARCHAR(20),
    estimated_hours NUMERIC(10, 2),
    actual_hours NUMERIC(10, 2),
    difficulty_rating INTEGER
);

GRANT SELECT, INSERT, UPDATE ON employee_records TO project_manager;
GRANT SELECT, INSERT, UPDATE ON company_departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;

GRANT SELECT ON employee_records TO data_analyst;
GRANT SELECT ON company_departments TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_members TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;

INSERT INTO employee_records (employee_id, first_name, last_name, hire_date, salary, email) VALUES (1, 'Alice', 'Johnson', '2020-01-15', 85000.00, 'alice@company.com');
INSERT INTO employee_records (employee_id, first_name, last_name, hire_date, salary, email) VALUES (2, 'Bob', 'Smith', '2021-03-22', 72000.00, 'bob@company.com');
INSERT INTO employee_records (employee_id, first_name, last_name, hire_date, salary, email) VALUES (3, 'Charlie', 'Davis', '2019-11-05', 95000.00, 'charlie@company.com');

INSERT INTO company_departments (department_id, department_name, office_location, budget_limit, manager_id) VALUES (10, 'Engineering', 'Building A', 500000.00, 3);
INSERT INTO company_departments (department_id, department_name, office_location, budget_limit, manager_id) VALUES (20, 'Human Resources', 'Building B', 200000.00, 1);

INSERT INTO projects (project_id, project_name, start_date, end_date, department_id, priority_level, project_code) VALUES (101, 'Cloud Migration', '2023-01-01', '2023-12-31', 10, 1, 'PROJ-CLOUD');
INSERT INTO projects (project_id, project_name, start_date, end_date, department_id, priority_level, project_code) VALUES (102, 'Internal Portal', '2023-06-01', '2024-06-01', 10, 2, 'PROJ-PORTAL');

INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, due_date, status_code, estimated_hours, actual_hours, difficulty_rating) VALUES (1, 101, 'Setup Kubernetes Cluster', 1, '2023-02-01 17:00:00', 'COMPLETED', 40.00, 38.50, 5);
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, due_date, status_code, estimated_hours, actual_hours, difficulty_rating) VALUES (2, 101, 'Database Sharding', 2, '2023-03-15 17:00:00', 'IN_PROGRESS', 80.00, 45.00, 8);
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, due_date, status_code, estimated_hours, actual_hours, difficulty_rating) VALUES (3, 102, 'User Authentication', 3, '2023-07-01 17:00:00', 'OPEN', 60.00, 0.00, 6);

ALTER TABLE employee_records ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employee_records ADD COLUMN personal_phone VARCHAR(20);
ALTER TABLE employee_records ADD COLUMN home_address TEXT;
ALTER TABLE company_departments ADD COLUMN description TEXT;
ALTER TABLE projects ADD COLUMN project_manager_id INTEGER REFERENCES employee_records(employee_id);
ALTER TABLE projects ADD COLUMN project_scope TEXT;
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN completion_notes TEXT;
ALTER TABLE project_members ADD COLUMN hours_allocated NUMERIC(10, 2);
ALTER TABLE project_members ADD COLUMN is_primary BOOLEAN DEFAULT TRUE;
ALTER TABLE project_members ADD COLUMN performance_rating INTEGER;

INSERT INTO project_members (member_id, project_id, employee_id, role_title, assignment_start, assignment_end, hours_allocated, performance_rating) VALUES (1, 101, 1, 'DevOps Engineer', '2023-01-01', '2023-12-31', 160.00, 5);
INSERT INTO project_members (member_id, project_id, employee_id, role_title, assignment_start, assignment_end, hours_allocated, performance_rating) VALUES (2, 101, 2, 'Backend Developer', '2023-01-01', '2023-12-31', 160.00, 4);
INSERT INTO project_members (member_id, project_id, employee_id, role_title, assignment_start, assignment_end, hours_allocated, performance_rating) VALUES (3, 102, 3, 'Project Lead', '2023-06-01', '2024-06-01', 160.00, 5);

UPDATE project_tasks SET priority_label = 'HIGH' WHERE difficulty_rating > 7;
UPDATE project_tasks SET priority_label = 'MEDIUM' WHERE difficulty_rating BETWEEN 4 AND 7;
UPDATE project_tasks SET priority_label = 'LOW' WHERE difficulty_rating < 4;

CREATE INDEX idx_employee_email ON employee_records(email);
CREATE INDEX idx_project_department ON projects(department_id);
CREATE INDEX idx_task_assigned_to ON project_tasks(assigned_to);
CREATE INDEX idx_project_code ON projects(project_code);
CREATE INDEX idx_task_status ON project_tasks(status_code);
CREATE INDEX idx_dept_manager ON company_departments(manager_id);
CREATE INDEX idx_member_proj ON project_members(project_id);
CREATE INDEX idx_member_emp ON project_members(employee_id);

ALTER TABLE project_tasks ADD COLUMN last_updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE company_departments ADD COLUMN is_internal BOOLEAN DEFAULT TRUE;
ALTER TABLE employee_records ADD COLUMN department_id INTEGER REFERENCES company_departments(department_id);

UPDATE employee_records SET department_id = 10 WHERE employee_id IN (1, 2, 3);
UPDATE projects SET project_manager_id = 3 WHERE project_id = 101;
UPDATE projects SET project_manager_id = 3 WHERE project_id = 102;

GRANT ALL PRIVILEGES ON TABLE employee_records TO project_manager;
GRANT ALL PRIVILEGES ON TABLE company_departments TO project_manager;
GRANT ALL PRIVILEGES ON TABLE projects TO project_manager;
GRANT ALL PRIVILEGES ON TABLE project_members TO project_manager;
GRANT ALL PRIVILEGES ON TABLE project_tasks TO project_manager;

SELECT COUNT(*) FROM employee_records;
SELECT * FROM projects WHERE department_id = 10;
SELECT employee_id, role_title FROM project_members WHERE project_id = 101;