DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_details;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS company_meta;
DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS app_user;

CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE company_meta (
    meta_id INTEGER PRIMARY KEY,
    key_name VARCHAR(255) NOT NULL,
    value_data VARCHAR(1024),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    head_of_dept VARCHAR(100)
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE,
    hire_date DATE
);

CREATE TABLE employee_details (
    emp_id INTEGER PRIMARY KEY REFERENCES employees(emp_id),
    ssn_hash VARCHAR(512),
    emergency_contact VARCHAR(255),
    home_address TEXT,
    skills TEXT[]
);

CREATE TABLE projects (
    proj_id INTEGER PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    deadline TIMESTAMP WITH TIME ZONE,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    proj_id INTEGER REFERENCES projects(proj_id),
    description TEXT,
    priority INTEGER,
    assigned_to INTEGER REFERENCES employees(emp_id)
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    proj_id INTEGER REFERENCES projects(proj_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_description TEXT,
    hours_allocated INTEGER
);

ALTER TABLE company_meta ADD COLUMN updated_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE employees ADD COLUMN status_flag BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN estimated_complexity INTEGER;
ALTER TABLE projects ADD COLUMN client_reference VARCHAR(255);

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user;

INSERT INTO company_meta (meta_id, key_name, value_data) VALUES (1, 'VERSION', '1.0.0');
INSERT INTO company_meta (meta_id, key_name, value_data) VALUES (2, 'ENVIRONMENT', 'PRODUCTION');
INSERT INTO company_meta (meta_id, key_name, value_data) VALUES (3, 'LOG_LEVEL', 'VERBOSE');
INSERT INTO company_meta (meta_id, key_name, value_data) VALUES (4, 'REGION', 'US-EAST-1');
INSERT INTO company_meta (meta_id, key_name, value_data) VALUES (5, 'COMPLIANCE', 'GDPR');

INSERT INTO departments VALUES (1, 'Engineering', 500000.00, 'Floor 1', 'Alice', 'ENG-01');
INSERT INTO departments VALUES (2, 'HR', 100000.00, 'Floor 2', 'Bob', 'HR-01');
INSERT INTO departments VALUES (3, 'Finance', 250000.00, 'Floor 3', 'Charlie', 'FIN-01');
INSERT INTO departments VALUES (4, 'Marketing', 150000.00, 'Floor 4', 'Diana', 'MKT-01');
INSERT INTO departments VALUES (5, 'Support', 80000.00, 'Floor 5', 'Edward', 'SUP-01');

INSERT INTO employees VALUES (1, 1, 'John', 'Doe', 'john.doe@corp.com', '2020-01-01', TRUE);
INSERT INTO employees VALUES (2, 1, 'Jane', 'Smith', 'jane.smith@corp.com', '2021-05-15', TRUE);
INSERT INTO employees VALUES (3, 2, 'Peter', 'Pan', 'peter.pan@corp.com', '2019-11-20', TRUE);
INSERT INTO employees VALUES (4, 3, 'Wendy', 'Darling', 'wendy.d@corp.com', '2022-03-10', TRUE);
INSERT INTO employees VALUES (5, 4, 'Tinker', 'Bell', 'tink@corp.com', '2023-01-01', TRUE);

INSERT INTO employee_details VALUES (1, 'abc123hash', 'Jane Doe', '123 Maple St', '{Java,SQL,AWS}');
INSERT INTO employee_details VALUES (2, 'def456hash', 'John Smith', '456 Oak St', '{Python,Docker,K8s}');
INSERT INTO employee_details VALUES (3, 'ghi789hash', 'Mary Pan', '789 Pine St', '{Negotiation,Communication}');
INSERT INTO employee_details VALUES (4, 'jkl012hash', 'Arthur D', '101 Birch St', '{Excel,GAAP,Reporting}');
INSERT INTO employee_details VALUES (5, 'mno345hash', 'Bob Bell', '202 Cedar St', '{Photoshop,Copywriting}');

INSERT INTO projects VALUES (1, 'Cloud Migration', '2025-12-31 23:59:59+00', TRUE, 'CL-REF-99');
INSERT INTO projects VALUES (2, 'HR Portal', '2025-06-30 17:00:00+00', TRUE, 'HR-REF-01');
INSERT INTO projects VALUES (3, 'Finance Dashboard', '2025-09-01 12:00:00+00', TRUE, 'FI-REF-42');
INSERT INTO projects VALUES (4, 'Brand Revamp', '2025-04-01 09:00:00+00', TRUE, 'MK-REF-07');
INSERT INTO projects VALUES (5, 'Infrastructure Audit', '2025-11-11 11:11:11+00', TRUE, 'IT-REF-00');

INSERT INTO project_tasks VALUES (1, 1, 'Setup VPC', 1, 1, 5);
INSERT INTO project_tasks VALUES (2, 1, 'Deploy RDS', 2, 2, 8);
INSERT INTO project_tasks VALUES (3, 2, 'Design UI', 3, 3, 3);
INSERT INTO project_tasks VALUES (4, 3, 'Connect API', 1, 4, 10);
INSERT INTO project_tasks VALUES (5, 4, 'Create Assets', 2, 5, 4);

INSERT INTO project_assignments VALUES (1, 1, 1, 'Lead Architect', 160);
INSERT INTO project_assignments VALUES (2, 1, 2, 'Senior Developer', 120);
INSERT INTO project_assignments VALUES (3, 2, 3, 'HR Consultant', 80);
INSERT INTO project_assignments VALUES (4, 3, 4, 'Financial Analyst', 40);
INSERT INTO project_assignments VALUES (5, 4, 5, 'Creative Lead', 60);

ALTER TABLE employees RENAME TO staff;
ALTER TABLE staff RENAME COLUMN email TO contact_email;
ALTER TABLE staff RENAME TO employees;
ALTER TABLE employees RENAME COLUMN contact_email TO email;
ALTER TABLE project_assignments ADD COLUMN entry_created TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE departments ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN region_code VARCHAR(10);
ALTER TABLE company_meta ADD COLUMN is_locked BOOLEAN DEFAULT FALSE;
ALTER TABLE company_meta ADD COLUMN description TEXT;
ALTER TABLE employees ADD COLUMN seniority_level INTEGER DEFAULT 1;
ALTER TABLE employee_details ADD COLUMN birth_date DATE;
ALTER TABLE projects ADD COLUMN priority_rank INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN owner_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN completion_percentage INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN is_blocked BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN cost_center VARCHAR(20)