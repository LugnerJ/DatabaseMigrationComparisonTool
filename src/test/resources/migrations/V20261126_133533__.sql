DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS analyst_user;

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    id INT PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    office_location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    id INT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    dept_id INT REFERENCES departments(id),
    salary NUMERIC(12, 2),
    hire_date DATE,
    job_title VARCHAR(50)
);

CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    priority INT,
    manager_id INT REFERENCES employees(id)
);

CREATE TABLE project_tasks (
    task_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_description TEXT,
    status VARCHAR(20),
    estimated_hours INT,
    due_date DATE
);

CREATE TABLE project_assignments (
    assignment_id INT PRIMARY KEY,
    emp_id INT REFERENCES employees(id),
    task_id INT REFERENCES project_tasks(task_id),
    role_assigned VARCHAR(50),
    assigned_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN budget_limit NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN priority_level INT;
ALTER TABLE project_tasks ADD COLUMN complexity_score INT;
ALTER TABLE departments ADD COLUMN manager_email VARCHAR(100);
ALTER TABLE departments ADD COLUMN region_code INT;
ALTER TABLE project_assignments ADD COLUMN efficiency_rating INT;
ALTER TABLE project_assignments ADD COLUMN total_hours_worked INT;

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;

GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT ON employees TO manager_role;

GRANT SELECT, UPDATE ON project_tasks TO developer_role;
GRANT SELECT, INSERT ON project_assignments TO developer_role;

INSERT INTO departments (id, dept_name, office_location, budget) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (id, dept_name, office_location, budget) VALUES (2, 'Marketing', 'Building B', 250000.00);
INSERT INTO departments (id, dept_name, office_location, budget) VALUES (3, 'HR', 'Building C', 100000.00);

INSERT INTO employees (id, first_name, last_name, email, dept_id, salary, hire_date, job_title) VALUES (101, 'John', 'Doe', 'john.doe@corp.com', 1, 95000.00, '2020-01-15', 'Senior Engineer');
INSERT INTO employees (id, first_name, last_name, email, dept_id, salary, hire_date, job_title) VALUES (102, 'Jane', 'Smith', 'jane.smith@corp.com', 1, 92000.00, '2021-03-22', 'Lead Developer');
INSERT INTO employees (id, first_name, last_name, email, dept_id, salary, hire_date, job_title) VALUES (103, 'Bob', 'Johnson', 'bob.j@corp.com', 2, 85000.00, '2019-11-10', 'Marketing Lead');

INSERT INTO projects (project_id, project_name, description, start_date, end_date, priority, manager_id) VALUES (1001, 'Cloud Migration', 'Migrate all servers to AWS', '2024-01-01', '2024-12-31', 1, 101);
INSERT INTO projects (project_id, project_name, description, start_date, end_date, priority, manager_id) VALUES (1002, 'Brand Refresh', 'Update visual identity', '2024-02-01', '2024-06-01', 2, 103);

INSERT INTO project_tasks (task_id, project_id, task_description, status, estimated_hours, due_date) VALUES (5001, 1001, 'Setup VPC', 'In Progress', 40, '2024-02-15');
INSERT INTO project_tasks (task_id, project_id, task_description, status, estimated_hours, due_date) VALUES (5002, 1001, 'Migrate DB', 'Pending', 120, '2024-04-30');
INSERT INTO project_tasks (task_id, project_id, task_description, status, estimated_hours, due_date) VALUES (5003, 1002, 'Logo Design', 'Completed', 80, '2024-03-01');

INSERT INTO project_assignments (assignment_id, emp_id, task_id, role_assigned) VALUES (9001, 102, 5001, 'Lead Architect');
INSERT INTO project_assignments (assignment_id, emp_id, task_id, role_assigned) VALUES (9002, 101, 5002, 'Database Expert');
INSERT INTO project_assignments (assignment_id, emp_id, task_id, role_assigned) VALUES (9003, 103, 5003, 'Creative Director');

ALTER TABLE employees RENAME TO staff_directory;
ALTER TABLE staff_directory RENAME COLUMN first_name TO given_name;
ALTER TABLE staff_directory RENAME COLUMN last_name TO surname;
ALTER TABLE staff_directory ADD COLUMN secondary_email VARCHAR(100);
ALTER TABLE staff_directory ADD COLUMN office_ext INT;
ALTER TABLE staff_directory ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE staff_directory ADD COLUMN parking_spot_id INT;
ALTER TABLE staff_directory ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE staff_directory ADD COLUMN previous_employer VARCHAR(100);
ALTER TABLE staff_directory ADD COLUMN is_remote BOOLEAN;
ALTER TABLE staff_directory ADD COLUMN preferred_language VARCHAR(20);
ALTER TABLE staff_directory ADD COLUMN timezone VARCHAR(50);
ALTER TABLE staff_directory ADD COLUMN social_security_fragment VARCHAR(10);
ALTER TABLE staff_directory ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE staff_directory ADD COLUMN dietary_restrictions VARCHAR(255);
ALTER TABLE staff_directory ADD COLUMN vest_size VARCHAR(5);
ALTER TABLE staff_directory ADD COLUMN boot_size INT;
ALTER TABLE staff_directory ADD COLUMN clearance_level INT;
ALTER TABLE staff_directory ADD COLUMN internal_messenger_handle VARCHAR(100);
ALTER TABLE staff_directory ADD COLUMN work_station_id VARCHAR(50);
ALTER TABLE staff_directory ADD COLUMN library_card_number VARCHAR(50);
ALTER TABLE staff_directory ADD COLUMN locker_number INT;
ALTER TABLE staff_directory ADD COLUMN medical_note_flag BOOLEAN;
ALTER TABLE staff_directory ADD COLUMN pension_plan_id VARCHAR(50);
ALTER TABLE staff_directory ADD COLUMN union_member BOOLEAN;
ALTER TABLE staff_directory ADD COLUMN current_contract_end_date DATE;
ALTER TABLE staff_directory ADD COLUMN vacation_days_accrued INT;
ALTER TABLE staff_directory ADD COLUMN sick_days_accrued INT;
ALTER TABLE staff_directory ADD COLUMN training_hours_completed INT;
ALTER TABLE staff_directory ADD COLUMN active_project_count INT;
ALTER TABLE staff_directory ADD COLUMN disciplinary_record_count INT;
ALTER TABLE staff_directory ADD COLUMN last_performance_score INT;
ALTER TABLE staff_directory ADD COLUMN quarterly_bonus_eligible BOOLEAN;
ALTER TABLE staff_directory ADD COLUMN stock_options_vested INT;
ALTER TABLE staff_directory ADD COLUMN home_office_allowance_usd NUMERIC(10,2);
ALTER TABLE staff_directory ADD COLUMN laptop_serial_number VARCHAR(100);
ALTER TABLE staff_directory ADD COLUMN mobile_device_serial_number VARCHAR(100);
ALTER TABLE staff_directory ADD COLUMN building_access_code INT;
ALTER TABLE staff_directory ADD COLUMN parking_lot_access_level INT;
ALTER TABLE staff_directory ADD COLUMN cafeteria_account_balance NUMERIC(10,2);
ALTER TABLE staff_directory ADD COLUMN fitness_membership_id VARCHAR(50);
ALTER TABLE staff_directory ADD COLUMN dental_plan_id VARCHAR(50);
ALTER TABLE staff_directory ADD COLUMN vision_plan_id VARCHAR(50);
ALTER TABLE staff_directory ADD COLUMN life_insurance_beneficiary VARCHAR(100);
ALTER TABLE staff_directory ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE staff_directory ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE staff_directory ADD COLUMN number_of_dependents INT;
ALTER TABLE staff_directory ADD COLUMN tax_filing_status VARCHAR(20);
ALTER TABLE staff_directory ADD COLUMN direct_deposit_routing_number VARCHAR(20);
ALTER TABLE staff_directory ADD COLUMN direct_deposit_account_number VARCHAR(20);
ALTER TABLE staff_directory ADD COLUMN bank_name VARCHAR(100);
ALTER TABLE staff_directory ADD COLUMN is_mentor BOOLEAN;
ALTER TABLE staff_directory ADD COLUMN mentor_id INT;
ALTER TABLE staff_directory ADD COLUMN mentee_id INT;
ALTER TABLE staff_directory ADD COLUMN community_volunteer_hours INT;
ALTER TABLE staff_directory ADD COLUMN award_count INT;
ALTER TABLE staff_directory ADD COLUMN last_login_ip VARCHAR(50);
ALTER TABLE staff_directory ADD COLUMN is_flagged_for_review BOOLEAN;
ALTER TABLE staff_directory ADD COLUMN comment_log TEXT;
ALTER TABLE staff_directory ADD COLUMN system_role VARCHAR(50);
ALTER TABLE staff_directory ADD COLUMN audit_trail_sequence INT;
ALTER TABLE staff_directory ADD COLUMN is_locked_out BOOLEAN;
ALTER TABLE staff_directory ADD COLUMN last_password_change TIMESTAMP;
ALTER TABLE staff_directory ADD COLUMN password_reset_token VARCHAR(100);
ALTER TABLE staff_directory ADD COLUMN account_status VARCHAR(20)