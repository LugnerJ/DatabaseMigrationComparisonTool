DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS auditor_role;
DROP ROLE IF EXISTS staff_user;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    office_location VARCHAR(100),
    budget_allocation NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    is_active BOOLEAN DEFAULT TRUE,
    access_level INTEGER
);

CREATE TABLE employee_profiles (
    profile_id INTEGER PRIMARY KEY,
    employee_id INTEGER UNIQUE REFERENCES employees(employee_id),
    bio TEXT,
    skills TEXT[],
    years_experience INTEGER,
    emergency_contact VARCHAR(100)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL,
    start_date DATE,
    end_date DATE,
    department_id INTEGER REFERENCES departments(department_id),
    status VARCHAR(20)
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    priority INTEGER,
    estimated_hours INTEGER
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    task_id INTEGER REFERENCES project_tasks(task_id),
    role_assigned VARCHAR(50),
    assigned_date DATE
);

CREATE ROLE manager_role;
CREATE ROLE auditor_role;
CREATE ROLE staff_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO auditor_role;
GRANT SELECT ON departments TO staff_user;
GRANT SELECT ON projects TO staff_user;
GRANT SELECT ON project_tasks TO staff_user;

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000.00, CURRENT_TIMESTAMP, NULL);
INSERT INTO departments VALUES (2, 'Human Resources', 'Building B', 100000.00, CURRENT_TIMESTAMP, NULL);
INSERT INTO departments VALUES (3, 'Marketing', 'Building C', 200000.00, CURRENT_TIMESTAMP, NULL);

INSERT INTO employees VALUES (101, 'John', 'Doe', 'jdoe@corp.com', '2020-01-15', 1, TRUE, 5);
INSERT INTO employees VALUES (102, 'Jane', 'Smith', 'jsmith@corp.com', '2021-03-22', 1, TRUE, 3);
INSERT INTO employees VALUES (103, 'Alice', 'Brown', 'abrown@corp.com', '2019-11-05', 2, TRUE, 2);

INSERT INTO employee_profiles VALUES (1, 101, 'Senior Software Engineer', ARRAY['Java', 'SQL', 'Python'], 10, '555-0101');
INSERT INTO employee_profiles VALUES (2, 102, 'DevOps Specialist', ARRAY['Docker', 'Kubernetes'], 5, '555-0102');
INSERT INTO employee_profiles VALUES (3, 103, 'HR Coordinator', ARRAY['Recruitment', 'Conflict Resolution'], 7, '555-0103');

INSERT INTO projects VALUES (5001, 'Migration Alpha', '2023-01-01', '2024-01-01', 1, 'In Progress');
INSERT INTO projects VALUES (5002, 'Global Outreach', '2023-06-01', '2024-06-01', 3, 'Planned');

INSERT INTO project_tasks VALUES (9001, 5001, 'Database Schema Design', 1, 40);
INSERT INTO project_tasks VALUES (9002, 5001, 'API Integration', 2, 80);
INSERT INTO project_tasks VALUES (9003, 5002, 'Ad Campaign Setup', 1, 120);

INSERT INTO project_assignments VALUES (10001, 101, 9001, 'Lead Architect', '2023-01-05');
INSERT INTO project_assignments VALUES (10002, 102, 9002, 'Developer', '2023-02-10');
INSERT INTO project_assignments VALUES (10003, 103, 9003, 'Project Coordinator', '2023-06-15');

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN assigned_manager_id INTEGER;
ALTER TABLE employee_profiles ADD COLUMN internal_notes TEXT;

CREATE INDEX idx_emp_dept ON employees(department_id);
CREATE INDEX idx_proj_status ON projects(status);
CREATE INDEX idx_task_proj ON project_tasks(project_id);
CREATE INDEX idx_assignment_emp ON project_assignments(employee_id);
CREATE INDEX idx_dept_name ON departments(department_name);

COMMENT ON TABLE departments IS 'Stores organizational structure info';
COMMENT ON TABLE employees IS 'Stores workforce demographic details';
COMMENT ON TABLE projects IS 'Stores active and future business initiatives';
COMMENT ON TABLE project_tasks IS 'Granular work units for projects';
COMMENT ON TABLE project_assignments IS 'Mapping of employees to specific tasks';