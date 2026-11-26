DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS audit_logs;
DROP USER IF EXISTS manager_user;
DROP USER IF EXISTS staff_user;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    office_location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(150) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER,
    project_lead INTEGER REFERENCES employees(employee_id)
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    estimated_hours INTEGER,
    status VARCHAR(20)
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    project_id INTEGER REFERENCES projects(project_id),
    assignment_date DATE,
    role_title VARCHAR(50)
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    action_type VARCHAR(50),
    target_table VARCHAR(50),
    executed_by VARCHAR(50),
    timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER staff_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_user;
GRANT SELECT ON departments TO staff_user;
GRANT SELECT ON employees TO staff_user;
GRANT SELECT ON projects TO staff_user;
GRANT SELECT, INSERT ON project_tasks TO staff_user;

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN region_id INTEGER;
ALTER TABLE departments ADD COLUMN is_remote BOOLEAN;
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE departments ADD COLUMN department_head_email VARCHAR(100);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN street_address VARCHAR(200);
ALTER TABLE employees ADD COLUMN city VARCHAR(100);
ALTER TABLE employees ADD COLUMN postal_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN country_code VARCHAR(5);

ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN contract_value INTEGER;
ALTER TABLE projects ADD COLUMN is_billable BOOLEAN;
ALTER TABLE projects ADD COLUMN project_phase VARCHAR(50);
ALTER TABLE projects ADD COLUMN risk_rating VARCHAR(20);

ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE project_tasks ADD COLUMN assigned_to_employee_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN completion_percentage INTEGER;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN category VARCHAR(50);

ALTER TABLE project_assignments ADD COLUMN allocation_percentage INTEGER;
ALTER TABLE project_assignments ADD COLUMN supervisor_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN notes TEXT;
ALTER TABLE project_assignments ADD COLUMN overtime_eligible BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN clearance_level INTEGER;

ALTER TABLE audit_logs ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE audit_logs ADD COLUMN system_module VARCHAR(50);
ALTER TABLE audit_logs ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE audit_logs ADD COLUMN user_agent VARCHAR(255);
ALTER TABLE audit_logs ADD COLUMN session_id VARCHAR(100);

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000, CURRENT_TIMESTAMP, 'ENG', 101, TRUE, 5, 'eng_lead@corp.com');
INSERT INTO departments VALUES (2, 'Sales', 'Building B', 200000, CURRENT_TIMESTAMP, 'SLS', 102, FALSE, 6, 'sls_lead@corp.com');

INSERT INTO employees VALUES (101, 'John', 'Doe', 'j.doe@corp.com', 1, '2020-01-01', 95000, TRUE, '555-0101', '123 Main St', 'New York', '10001', 'US');
INSERT INTO employees VALUES (102, 'Jane', 'Smith', 'j.smith@corp.com', 2, '2021-02-15', 85000, TRUE, '555-0102', '456 Oak Ave', 'Chicago', '60601', 'US');

INSERT INTO projects VALUES (501, 'Apollo', '2023-01-01', '2023-12-31', 1, 101, 'Global Corp', 1000000, TRUE, 'Development', 'Low');
INSERT INTO projects VALUES (502, 'Zeus', '2023-06-01', '2024-06-01', 2, 102, 'Local Inc', 500000, TRUE, 'Planning', 'Medium');

INSERT INTO project_tasks VALUES (901, 501, 'Architectural Design', 120, 'In Progress', '2023-05-01', 101, 45, 8, 'Design');
INSERT INTO project_tasks VALUES (902, 502, 'Market Research', 80, 'Pending', '2023-08-01', 102, 0, 3, 'Analysis');

INSERT INTO project_assignments VALUES (701, 101, 501, '2023-01-10', 'Lead Engineer', 100, 101, 'Full allocation', TRUE, 3);
INSERT INTO project_assignments VALUES (702, 102, 502, '2023-06-10', 'Senior Analyst', 50, 102, 'Partial allocation', FALSE, 2);

INSERT INTO audit_logs (action_type, target_table, executed_by, severity_level, system_module, ip_address, user_agent, session_id) 
VALUES ('INSERT', 'departments', 'admin', 'INFO', 'HR_MODULE', '192.168.1.1', 'Mozilla/5.0', 'SESS001');

INSERT INTO audit_logs (action_type, target_table, executed_by, severity_level, system_module, ip_address, user_agent, session_id) 
VALUES ('INSERT', 'employees', 'admin', 'INFO', 'HR_MODULE', '192.168.1.1', 'Mozilla/5.0', 'SESS001');