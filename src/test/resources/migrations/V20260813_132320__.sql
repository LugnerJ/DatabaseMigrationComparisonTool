DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS hr_admin;

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER hr_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    start_date DATE NOT NULL,
    deadline DATE,
    priority INTEGER DEFAULT 1,
    status VARCHAR(50) DEFAULT 'planned',
    manager_id INTEGER REFERENCES employees(id)
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    description TEXT,
    assigned_to INTEGER REFERENCES employees(id),
    due_date TIMESTAMP,
    estimated_hours FLOAT,
    actual_hours FLOAT,
    priority_level INTEGER
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_name VARCHAR(100),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, employee_id)
);

GRANT SELECT, INSERT, UPDATE ON departments TO hr_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO hr_admin;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT ON departments TO project_manager;

INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000.00, 'New York');
INSERT INTO departments (name, budget, location) VALUES ('Human Resources', 100000.00, 'London');

INSERT INTO employees (first_name, last_name, email, department_id, salary) 
VALUES ('John', 'Doe', 'john.doe@corp.com', 1, 85000.00);
INSERT INTO employees (first_name, last_name, email, department_id, salary) 
VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 2, 75000.00);

INSERT INTO projects (title, start_date, deadline, priority, status, manager_id) 
VALUES ('Database Migration', '2024-01-01', '2024-12-31', 5, 'active', 1);

INSERT INTO tasks (project_id, description, assigned_to, due_date, estimated_hours) 
VALUES (1, 'Setup schemas', 1, '2024-02-01', 20.5);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ALTER COLUMN middle_name SET DEFAULT '';
ALTER TABLE tasks ADD COLUMN severity_score INTEGER;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);

CREATE TABLE audit_logs (
    id SERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    operation_type VARCHAR(10),
    changed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    user_performed VARCHAR(100)
);

INSERT INTO audit_logs (table_name, operation_type, user_performed) VALUES ('projects', 'INSERT', 'admin');
INSERT INTO audit_logs (table_name, operation_type, user_performed) VALUES ('employees', 'UPDATE', 'hr_admin');

CREATE TABLE settings (
    key_name VARCHAR(100) PRIMARY KEY,
    value_data VARCHAR(255)
);

INSERT INTO settings (key_name, value_data) VALUES ('app_version', '1.0.0');
INSERT INTO settings (key_name, value_data) VALUES ('maintenance_mode', 'false');

ALTER TABLE tasks ADD COLUMN category VARCHAR(50);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15,2);
ALTER TABLE employees ADD COLUMN performance_rating INTEGER;
ALTER TABLE departments ADD COLUMN head_of_department VARCHAR(200);

CREATE TABLE skill_sets (
    id SERIAL PRIMARY KEY,
    skill_name VARCHAR(100) NOT NULL
);

INSERT INTO skill_sets (skill_name) VALUES ('SQL'), ('PostgreSQL'), ('Python'), ('Java'), ('Leadership');

CREATE TABLE employee_skills (
    employee_id INTEGER REFERENCES employees(id),
    skill_id INTEGER REFERENCES skill_sets(id),
    proficiency_level INTEGER
);

INSERT INTO employee_skills (employee_id, skill_id, proficiency_level) VALUES (1, 1, 5), (1, 2, 5);

ALTER TABLE tasks ADD COLUMN is_completed BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN office_address VARCHAR(255);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;

CREATE TABLE feedback (
    id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(id),
    comments TEXT,
    rating INTEGER
);

INSERT INTO feedback (employee_id, comments, rating) VALUES (1, 'Great environment', 5);

ALTER TABLE feedback ADD COLUMN created_date DATE DEFAULT CURRENT_DATE;
ALTER TABLE audit_logs ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE tasks ADD COLUMN complexity_factor FLOAT;

CREATE TABLE notifications (
    id SERIAL PRIMARY KEY,
    recipient_id INTEGER REFERENCES employees(id),
    message TEXT,
    is_read BOOLEAN DEFAULT FALSE
);

INSERT INTO notifications (recipient_id, message) VALUES (1, 'Project migration started');

ALTER TABLE notifications ADD COLUMN sent_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE settings ADD COLUMN last_updated_by VARCHAR(100);
ALTER TABLE skill_sets ADD COLUMN description TEXT;
ALTER TABLE project_members ADD COLUMN hours_allocated FLOAT;

CREATE TABLE locations (
    id SERIAL PRIMARY KEY,
    city VARCHAR(100),
    country VARCHAR(100)
);

INSERT INTO locations (city, country) VALUES ('Berlin', 'Germany'), ('Tokyo', 'Japan');

ALTER TABLE departments ADD COLUMN location_id INTEGER REFERENCES locations(id);
ALTER TABLE employees ADD COLUMN remote_work_status BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN resolution_notes TEXT;
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);

CREATE TABLE archive_projects (
    id INTEGER,
    title VARCHAR(255),
    archived_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO archive_projects (id, title) VALUES (0, 'Legacy System');

ALTER TABLE archive_projects ADD COLUMN reason TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN owner_department INTEGER REFERENCES departments(id);
ALTER TABLE tasks ADD COLUMN dependency_task_id INTEGER REFERENCES tasks(id);

CREATE TABLE hardware_assets (
    id SERIAL PRIMARY KEY,
    asset_tag VARCHAR(50),
    assigned_to INTEGER REFERENCES employees(id)
);

INSERT INTO hardware_assets (asset_tag, assigned_to) VALUES ('HW-001', 1);

ALTER TABLE hardware_assets ADD COLUMN purchase_date DATE;
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE projects ADD COLUMN sustainability_score FLOAT;
ALTER TABLE departments ADD COLUMN active_flag BOOLEAN DEFAULT TRUE;

CREATE TABLE meeting_rooms (
    id SERIAL PRIMARY KEY,
    room_name VARCHAR(50),
    capacity INTEGER
);

INSERT INTO meeting_rooms (room_name, capacity) VALUES ('Alpha', 10), ('Beta', 5);

ALTER TABLE meeting_rooms ADD COLUMN has_projector BOOLEAN;
ALTER TABLE tasks ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN currency_code VARCHAR(3);
ALTER TABLE employees ADD COLUMN termination_date DATE;

CREATE TABLE training_programs (
    id SERIAL PRIMARY KEY,
    title VARCHAR(200),
    duration_days INTEGER
);

INSERT INTO training_programs (title, duration_days) VALUES ('Security Awareness', 1);

ALTER TABLE training_programs ADD COLUMN cost NUMERIC(10,2);
ALTER TABLE employees ADD COLUMN passport_expiry DATE;
ALTER TABLE projects ADD COLUMN steering_committee_lead VARCHAR(255);
ALTER TABLE departments ADD COLUMN revenue_contribution NUMERIC(15,2);

CREATE TABLE vendors (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255)
);

INSERT INTO vendors (name) VALUES ('CloudProvider Inc'), ('TechSupplies Ltd');

ALTER TABLE vendors ADD COLUMN contract_expiry DATE;
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN vendor_id INTEGER REFERENCES vendors(id);
ALTER TABLE tasks ADD COLUMN verification_status VARCHAR(20);

CREATE TABLE project_budgets (
    project_id INTEGER REFERENCES projects(id),
    allocated_amount NUMERIC(15,2),
    fiscal_year INTEGER
);

INSERT INTO project_budgets (project_id, allocated_amount, fiscal_year) VALUES (1, 50000.00, 2024);

ALTER TABLE project_budgets ADD COLUMN currency VARCHAR(3);
ALTER TABLE employees ADD COLUMN work_phone VARCHAR(50);
ALTER TABLE projects ADD COLUMN tags VARCHAR(255);
ALTER TABLE tasks ADD COLUMN actual_end_date TIMESTAMP;

CREATE TABLE task_history (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    change_description TEXT,
    modified_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO task_history (task_id, change_description) VALUES (1, 'Initial creation');

ALTER TABLE task_history ADD COLUMN modified_by VARCHAR(100);
ALTER TABLE employees ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN project_type VARCHAR(50);
ALTER TABLE departments ADD COLUMN department_code VARCHAR(10);

CREATE TABLE internal_events (
    id SERIAL PRIMARY KEY,
    event_name VARCHAR(200),
    event_date TIMESTAMP
);

INSERT INTO internal_events (event_name, event_date) VALUES ('Quarterly Review', '2024-06-01 09:00:00');

ALTER TABLE internal_events ADD COLUMN location_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN home_address VARCHAR(255);
ALTER TABLE projects ADD COLUMN closure_date DATE;
ALTER TABLE tasks ADD COLUMN effort_units VARCHAR(20);

CREATE TABLE staff_evaluations (
    id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(id),
    evaluation_score FLOAT
);

INSERT INTO staff_evaluations (employee_id, evaluation_score) VALUES (1, 4.8);

ALTER TABLE staff_evaluations ADD COLUMN reviewer_id INTEGER REFERENCES employees(id);
ALTER TABLE employees ADD COLUMN bank_account VARCHAR(50);
ALTER TABLE projects ADD COLUMN kpi_metric VARCHAR(255);
ALTER TABLE departments ADD COLUMN is_internal BOOLEAN DEFAULT TRUE;

CREATE TABLE room_bookings (
    id SERIAL PRIMARY KEY,
    room_id INTEGER REFERENCES meeting_rooms(id),
    start_time TIMESTAMP,
    end_time TIMESTAMP
);

INSERT INTO room_bookings (room_id, start_time, end_time) VALUES (1, '2024-03-01 10:00:00', '2024-03-01 11:00:00');

ALTER TABLE room_bookings ADD COLUMN reserved_by INTEGER REFERENCES employees(id);
ALTER TABLE employees ADD COLUMN employment_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN is_sponsored BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN archived BOOLEAN DEFAULT FALSE;

CREATE TABLE insurance_plans (
    id SERIAL PRIMARY KEY,
    plan_name VARCHAR(100),
    coverage_limit NUMERIC(15,2)
);

INSERT INTO insurance_plans (plan_name, coverage_limit) VALUES ('Gold Health', 1000000.00);

ALTER TABLE insurance_plans ADD COLUMN provider_name VARCHAR(255);
ALTER TABLE employees ADD COLUMN insurance_plan_id INTEGER REFERENCES insurance_plans(id);
ALTER TABLE projects ADD COLUMN sponsor_name VARCHAR(255);
ALTER TABLE tasks ADD COLUMN recurring_pattern VARCHAR(50);

CREATE TABLE server_clusters (
    id SERIAL PRIMARY KEY,
    cluster_name VARCHAR(100),
    region VARCHAR(50)
);

INSERT INTO server_clusters (cluster_name, region) VALUES ('Primary-US', 'US-East');

ALTER TABLE server_clusters ADD COLUMN provider VARCHAR(50);
ALTER TABLE employees ADD COLUMN github_username VARCHAR(100);
ALTER TABLE projects ADD COLUMN repository_url VARCHAR(500);
ALTER TABLE tasks ADD COLUMN jira_ticket_id VARCHAR(50);

CREATE TABLE system_backup_logs (
    id SERIAL PRIMARY KEY,
    backup_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(20)
);

INSERT INTO system_backup_logs (status) VALUES ('SUCCESS');

ALTER TABLE system_backup_logs ADD COLUMN size_gb FLOAT;
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(50);
ALTER TABLE projects ADD COLUMN slack_channel VARCHAR(100);
ALTER TABLE tasks ADD COLUMN code_review_status VARCHAR(50);

CREATE TABLE project_tags (
    id SERIAL PRIMARY KEY,
    tag_name VARCHAR(50)
);

INSERT INTO project_tags (tag_name) VALUES ('urgent'), ('internal');

ALTER TABLE project_tags ADD COLUMN color_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN profile_picture_url VARCHAR(1000);
ALTER TABLE projects ADD COLUMN meeting_link VARCHAR(1000);
ALTER TABLE tasks ADD COLUMN estimated_cost NUMERIC(12,2)