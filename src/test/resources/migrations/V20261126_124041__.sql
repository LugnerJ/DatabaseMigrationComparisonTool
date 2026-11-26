DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100),
    hire_date DATE,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE,
    department_id INT
);

CREATE TABLE departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(100),
    location VARCHAR(100),
    budget NUMERIC(15, 2)
);

CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(200),
    start_date DATE,
    end_date DATE,
    manager_id INT,
    status VARCHAR(50)
);

CREATE TABLE project_members (
    member_id INT PRIMARY KEY,
    project_id INT,
    employee_id INT,
    role_name VARCHAR(50)
);

CREATE TABLE project_tasks (
    task_id INT PRIMARY KEY,
    project_id INT,
    task_description TEXT,
    assigned_to INT,
    due_date DATE,
    priority INT
);

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments VALUES (2, 'Marketing', 'Building B', 250000.00);
INSERT INTO departments VALUES (3, 'HR', 'Building C', 100000.00);

INSERT INTO employees VALUES (101, 'Alice', 'Smith', 'alice@company.com', '2020-01-15', 85000.00, TRUE, 1);
INSERT INTO employees VALUES (102, 'Bob', 'Jones', 'bob@company.com', '2021-03-22', 72000.00, TRUE, 1);
INSERT INTO employees VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', '2019-11-05', 65000.00, TRUE, 2);

INSERT INTO projects VALUES (1, 'Cloud Migration', '2023-01-01', '2023-12-31', 101, 'In Progress');
INSERT INTO projects VALUES (2, 'New Website', '2023-06-01', '2023-09-30', 102, 'Planning');

INSERT INTO project_members VALUES (1, 1, 101, 'Lead');
INSERT INTO project_members VALUES (2, 1, 102, 'Developer');
INSERT INTO project_members VALUES (3, 2, 103, 'Designer');

INSERT INTO project_tasks VALUES (5001, 1, 'Setup environment', 101, '2023-02-01', 1);
INSERT INTO project_tasks VALUES (5002, 1, 'Migrate databases', 102, '2023-05-01', 1);
INSERT INTO project_tasks VALUES (5003, 2, 'Create wireframes', 103, '2023-07-01', 2);

GRANT SELECT ON ALL TABLES IN SCHEMA public TO data_analyst;
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO project_manager;

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN priority_level INT;
ALTER TABLE projects ADD COLUMN project_notes TEXT;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INT;
ALTER TABLE project_tasks ADD COLUMN actual_hours INT;
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN skills TEXT;
ALTER TABLE employees ADD COLUMN certification_status VARCHAR(50);
ALTER TABLE projects ADD COLUMN confidential BOOLEAN;
ALTER TABLE projects ADD COLUMN stakeholder_email VARCHAR(100);
ALTER TABLE project_members ADD COLUMN join_date DATE;
ALTER TABLE project_members ADD COLUMN assigned_manager_id INT;
ALTER TABLE project_tasks ADD COLUMN task_category VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN is_billable BOOLEAN;
ALTER TABLE departments ADD COLUMN office_number INT;
ALTER TABLE departments ADD COLUMN regional_office BOOLEAN;
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN parking_spot_id INT;
ALTER TABLE projects ADD COLUMN target_audience VARCHAR(100);
ALTER TABLE projects ADD COLUMN external_contract_id VARCHAR(50);
ALTER TABLE project_members ADD COLUMN access_level INT;
ALTER TABLE project_members ADD COLUMN remote_work_permitted BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN sub_task_id INT;
ALTER TABLE project_tasks ADD COLUMN blocked_by_task_id INT;
ALTER TABLE departments ADD COLUMN audit_required BOOLEAN;
ALTER TABLE departments ADD COLUMN power_consumption_kwh NUMERIC(10, 2);
ALTER TABLE employees ADD COLUMN tax_id_encrypted TEXT;
ALTER TABLE employees ADD COLUMN full_address TEXT;
ALTER TABLE projects ADD COLUMN legal_clearance_date DATE;
ALTER TABLE projects ADD COLUMN archieved BOOLEAN;
ALTER TABLE project_members ADD COLUMN department_reference_id INT;
ALTER TABLE project_members ADD COLUMN current_shift VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN quality_assurance_passed BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN automated_testing_results TEXT;
ALTER TABLE departments ADD COLUMN floor_level INT;
ALTER TABLE departments ADD COLUMN air_conditioning_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN performance_rating INT;
ALTER TABLE employees ADD COLUMN manager_id INT;
ALTER TABLE projects ADD COLUMN budget_currency VARCHAR(5);
ALTER TABLE projects ADD COLUMN insurance_provider VARCHAR(100);
ALTER TABLE project_members ADD COLUMN daily_standup_time TIME;
ALTER TABLE project_members ADD COLUMN mentor_id INT;
ALTER TABLE project_tasks ADD COLUMN dependency_graph_node_id INT;
ALTER TABLE project_tasks ADD COLUMN revision_number INT;
ALTER TABLE departments ADD COLUMN floor_occupancy_limit INT;
ALTER TABLE departments ADD COLUMN fire_safety_check_date DATE;
ALTER TABLE employees ADD COLUMN gym_membership_active BOOLEAN;
ALTER TABLE employees ADD COLUMN cafeteria_subscription_type VARCHAR(20);
ALTER TABLE projects ADD COLUMN project_methodology VARCHAR(50);
ALTER TABLE projects ADD COLUMN documentation_url TEXT;
ALTER TABLE project_members ADD COLUMN overtime_eligible BOOLEAN;
ALTER TABLE project_members ADD COLUMN special_access_token TEXT;
ALTER TABLE project_tasks ADD COLUMN complexity_score INT;
ALTER TABLE project_tasks ADD COLUMN original_due_date DATE;
ALTER TABLE departments ADD COLUMN server_room_id INT;
ALTER TABLE departments ADD COLUMN vpn_subnet_range VARCHAR(50);
ALTER TABLE employees ADD COLUMN login_attempts_count INT;
ALTER TABLE employees ADD COLUMN last_login_ip VARCHAR(50);
ALTER TABLE projects ADD COLUMN total_milestones INT;
ALTER TABLE projects ADD COLUMN repository_link TEXT;
ALTER TABLE project_members ADD COLUMN device_id_assigned VARCHAR(50);
ALTER TABLE project_members ADD COLUMN VPN_access_enabled BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN task_color_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN priority_override BOOLEAN;
ALTER TABLE departments ADD COLUMN power_backup_status VARCHAR(20);
ALTER TABLE departments ADD COLUMN parking_lot_zone CHAR(1);