DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_performance;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS analyst_user;
DROP ROLE IF EXISTS manager_user;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    manager_id INTEGER,
    headquarters_city VARCHAR(255),
    department_code VARCHAR(10) UNIQUE,
    is_active BOOLEAN DEFAULT TRUE,
    description TEXT
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary NUMERIC(12, 2),
    department_id INTEGER REFERENCES departments(department_id),
    job_title VARCHAR(100),
    is_manager BOOLEAN DEFAULT FALSE,
    phone_number VARCHAR(20),
    address_line1 VARCHAR(255),
    address_line2 VARCHAR(255),
    city VARCHAR(100),
    state VARCHAR(50),
    postal_code VARCHAR(20),
    date_of_birth DATE,
    emergency_contact_name VARCHAR(200),
    emergency_contact_phone VARCHAR(20)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50),
    lead_employee_id INTEGER REFERENCES employees(employee_id),
    priority_level INTEGER,
    description TEXT,
    client_name VARCHAR(255),
    contract_value NUMERIC(15, 2),
    is_internal BOOLEAN DEFAULT TRUE,
    region VARCHAR(100),
    phase VARCHAR(50)
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description VARCHAR(255),
    assigned_date DATE DEFAULT CURRENT_DATE,
    hours_allocated INTEGER,
    is_lead BOOLEAN DEFAULT FALSE,
    project_milestone VARCHAR(100),
    performance_score INTEGER,
    feedback_notes TEXT
);

CREATE TABLE employee_performance (
    review_id INTEGER PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    review_date DATE,
    reviewer_id INTEGER REFERENCES employees(employee_id),
    technical_rating INTEGER,
    communication_rating INTEGER,
    leadership_rating INTEGER,
    comments TEXT,
    goal_achievement_percentage NUMERIC(5, 2),
    next_review_date DATE
);

CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;
GRANT SELECT ON employee_performance TO analyst_user;

GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employee_performance TO manager_user;

ALTER TABLE departments ADD COLUMN internal_notes TEXT;
ALTER TABLE departments ADD COLUMN audit_timestamp TIMESTAMP;
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE projects ADD COLUMN project_manager_email VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN cost_center_code VARCHAR(50);
ALTER TABLE employee_performance ADD COLUMN training_recommendation VARCHAR(500);

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 5000000.00, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 101, 'New York', 'ENG', TRUE, 'Core Software Development');
INSERT INTO departments VALUES (2, 'Sales', 'Building B', 2000000.00, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 102, 'Chicago', 'SLS', TRUE, 'Global Sales Team');

INSERT INTO employees VALUES (101, 'Alice', 'Smith', 'alice@example.com', '2020-01-01', 95000.00, 1, 'Lead Dev', TRUE, '555-0101', '123 Main St', NULL, 'New York', 'NY', '10001', '1990-05-15', 'Bob Smith', '555-0000', 'A1234567', 3);
INSERT INTO employees VALUES (102, 'Bob', 'Jones', 'bob@example.com', '2020-02-01', 85000.00, 2, 'Sales Lead', TRUE, '555-0102', '456 Oak St', NULL, 'Chicago', 'IL', '60601', '1988-08-20', 'Alice Jones', '555-1111', 'B7654321', 2);

INSERT INTO projects VALUES (1, 'Alpha', '2023-01-01', '2023-12-31', 1000000.00, 'Active', 101, 1, 'Main Project', 'Client X', 1500000.00, FALSE, 'North America', 'Phase 1', 'alice@example.com');
INSERT INTO projects VALUES (2, 'Beta', '2023-06-01', '2024-06-01', 500000.00, 'Planning', 102, 2, 'Secondary Project', 'Client Y', 750000.00, FALSE, 'Europe', 'Research', 'bob@example.com');

INSERT INTO project_assignments VALUES (1, 1, 101, 'Manager', '2023-01-01', 40, TRUE, 'Kickoff', 9, 'Great work', 'CC-001');
INSERT INTO project_assignments VALUES (2, 2, 102, 'Lead', '2023-06-01', 30, TRUE, 'Planning', 8, 'Steady progress', 'CC-002');

INSERT INTO employee_performance VALUES (1, 101, '2023-12-01', 101, 9, 8, 9, 'Excellent', 95.50, '2024-12-01', 'Advanced Management');
INSERT INTO employee_performance VALUES (2, 102, '2023-12-01', 101, 7, 9, 7, 'Good', 88.00, '2024-12-01', 'Sales Workshop');