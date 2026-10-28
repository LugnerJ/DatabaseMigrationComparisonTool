DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS junior_dev;
CREATE TABLE departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP
);
CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    dept_id INT REFERENCES departments(dept_id),
    email VARCHAR(255) UNIQUE,
    salary INT,
    hire_date DATE
);
CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    manager_id INT REFERENCES employees(emp_id),
    deadline DATE,
    priority INT
);
CREATE TABLE project_tasks (
    task_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INT REFERENCES employees(emp_id),
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INT
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER junior_dev WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT ON departments TO junior_dev;
GRANT SELECT ON employees TO junior_dev;
GRANT SELECT ON projects TO junior_dev;
GRANT SELECT, UPDATE ON project_tasks TO junior_dev;
INSERT INTO departments VALUES (1, 'Engineering', 500000.00, 'New York');
INSERT INTO departments VALUES (2, 'HR', 150000.00, 'San Francisco');
INSERT INTO employees VALUES (101, 'Alice', 'Smith', 1, 'alice@corp.com', 95000, '2020-01-15');
INSERT INTO employees VALUES (102, 'Bob', 'Jones', 1, 'bob@corp.com', 85000, '2021-03-22');
INSERT INTO projects VALUES (500, 'Migration Alpha', 101, '2024-12-31', 1);
INSERT INTO project_tasks VALUES (1001, 500, 'Setup Database', 102, FALSE, 20);
INSERT INTO project_tasks VALUES (1002, 500, 'Schema Validation', 101, TRUE, 10);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN priority_level INT;
UPDATE departments SET internal_code = 'ENG_001' WHERE dept_id = 1;
UPDATE departments SET internal_code = 'HR_001' WHERE dept_id = 2;
UPDATE employees SET phone_number = '555-0101' WHERE emp_id = 101;
UPDATE employees SET phone_number = '555-0102' WHERE emp_id = 102;
UPDATE projects SET status = 'ACTIVE' WHERE project_id = 500;
UPDATE project_tasks SET priority_level = 1 WHERE task_id = 1001;
UPDATE project_tasks SET priority_level = 2 WHERE task_id = 1002;
CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(50),
    table_name VARCHAR(50),
    executed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE system_settings (
    key VARCHAR(100) PRIMARY KEY,
    value VARCHAR(255)
);
INSERT INTO system_settings VALUES ('max_connections', '100');
INSERT INTO system_settings VALUES ('maintenance_mode', 'false');
CREATE TABLE hardware_assets (
    asset_id INT PRIMARY KEY,
    asset_name VARCHAR(100),
    purchase_price NUMERIC(10,2)
);
CREATE TABLE software_licenses (
    license_id INT PRIMARY KEY,
    software_name VARCHAR(100),
    expiry_date DATE
);
CREATE TABLE office_supplies (
    item_id INT PRIMARY KEY,
    item_name VARCHAR(100),
    stock_quantity INT
);
CREATE TABLE client_feedback (
    feedback_id INT PRIMARY KEY,
    client_name VARCHAR(100),
    rating INT,
    comments TEXT
);
CREATE TABLE vendor_contacts (
    vendor_id INT PRIMARY KEY,
    vendor_name VARCHAR(100),
    contact_email VARCHAR(255)
);
CREATE TABLE training_programs (
    program_id INT PRIMARY KEY,
    program_name VARCHAR(100),
    duration_days INT
);
CREATE TABLE server_clusters (
    cluster_id INT PRIMARY KEY,
    cluster_name VARCHAR(100),
    region VARCHAR(100)
);
CREATE TABLE cloud_instances (
    instance_id INT PRIMARY KEY,
    instance_name VARCHAR(100),
    cluster_id INT REFERENCES server_clusters(cluster_id)
);
CREATE TABLE database_backups (
    backup_id INT PRIMARY KEY,
    backup_date TIMESTAMP,
    size_gb NUMERIC(10,2)
);
CREATE TABLE network_devices (
    device_id INT PRIMARY KEY,
    device_type VARCHAR(50),
    ip_address VARCHAR(45)
);
CREATE TABLE security_certificates (
    cert_id INT PRIMARY KEY,
    domain_name VARCHAR(255),
    issued_by VARCHAR(100)
);
CREATE TABLE incident_reports (
    report_id INT PRIMARY KEY,
    severity_level INT,
    description TEXT
);
CREATE TABLE knowledge_base (
    article_id INT PRIMARY KEY,
    title VARCHAR(255),
    content TEXT
);
CREATE TABLE user_roles (
    role_id INT PRIMARY KEY,
    role_name VARCHAR(50)
);
CREATE TABLE access_tokens (
    token_id INT PRIMARY KEY,
    user_id INT REFERENCES employees(emp_id),
    expires_at TIMESTAMP
);
CREATE TABLE api_keys (
    key_id INT PRIMARY KEY,
    key_value VARCHAR(100),
    created_by INT REFERENCES employees(emp_id)
);
CREATE TABLE maintenance_schedule (
    schedule_id INT PRIMARY KEY,
    maintenance_date DATE,
    description VARCHAR(255)
);
CREATE TABLE error_logs (
    error_id INT PRIMARY KEY,
    error_code INT,
    stack_trace TEXT
);
CREATE TABLE session_data (
    session_id INT PRIMARY KEY,
    user_id INT REFERENCES employees(emp_id),
    last_activity TIMESTAMP
);
CREATE TABLE file_storage (
    file_id INT PRIMARY KEY,
    file_path VARCHAR(500),
    file_size INT
);
CREATE TABLE notifications (
    notif_id INT PRIMARY KEY,
    recipient_id INT REFERENCES employees(emp_id),
    message TEXT
);
CREATE TABLE team_memberships (
    membership_id INT PRIMARY KEY,
    team_name VARCHAR(100),
    member_id INT REFERENCES employees(emp_id)
);
CREATE TABLE project_milestones (
    milestone_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    milestone_name VARCHAR(100)
);
CREATE TABLE budget_approvals (
    approval_id INT PRIMARY KEY,
    dept_id INT REFERENCES departments(dept_id),
    approved_amount NUMERIC(15,2)
);
CREATE TABLE performance_reviews (
    review_id INT PRIMARY KEY,
    emp_id INT REFERENCES employees(emp_id),
    rating INT
);
CREATE TABLE office_rooms (
    room_id INT PRIMARY KEY,
    room_name VARCHAR(50),
    capacity INT
);
CREATE TABLE event_registrations (
    reg_id INT PRIMARY KEY,
    event_name VARCHAR(100),
    attendee_name VARCHAR(100)
);
CREATE TABLE project_budgets (
    budget_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    allocated_amount NUMERIC(15,2)
);
CREATE TABLE task_dependencies (
    dependency_id INT PRIMARY KEY,
    task_id INT REFERENCES project_tasks(task_id),
    depends_on_task_id INT
);
CREATE TABLE emergency_contacts (
    contact_id INT PRIMARY KEY,
    emp_id INT REFERENCES employees(emp_id),
    contact_name VARCHAR(100)
);
CREATE TABLE equipment_assignments (
    assignment_id INT PRIMARY KEY,
    asset_id INT REFERENCES hardware_assets(asset_id),
    emp_id INT REFERENCES employees(emp_id)
);
CREATE TABLE skill_sets (
    skill_id INT PRIMARY KEY,
    skill_name VARCHAR(100)
);
CREATE TABLE employee_skills (
    emp_skill_id INT PRIMARY KEY,
    emp_id INT REFERENCES employees(emp_id),
    skill_id INT REFERENCES skill_sets(skill_id)
);
CREATE TABLE internal_wiki (
    page_id INT PRIMARY KEY,
    page_title VARCHAR(255),
    last_edited_by INT REFERENCES employees(emp_id)
);
CREATE TABLE holiday_calendar (
    holiday_id INT PRIMARY KEY,
    holiday_name VARCHAR(100),
    holiday_date DATE
);
CREATE TABLE travel_requests (
    request_id INT PRIMARY KEY,
    emp_id INT REFERENCES employees(emp_id),
    destination VARCHAR(100)
);
CREATE TABLE expense_claims (
    claim_id INT PRIMARY KEY,
    emp_id INT REFERENCES employees(emp_id),
    amount NUMERIC(10,2)
);
CREATE TABLE vehicle_logs (
    log_id INT PRIMARY KEY,
    driver_name VARCHAR(100),
    mileage INT
);
CREATE TABLE library_books (
    book_id INT PRIMARY KEY,
    title VARCHAR(255),
    author VARCHAR(255)
);
CREATE TABLE book_loans (
    loan_id INT PRIMARY KEY,
    book_id INT REFERENCES library_books(book_id),
    borrower_name VARCHAR(100)
);
CREATE TABLE cafeteria_menu (
    menu_id INT PRIMARY KEY,
    dish_name VARCHAR(100),
    price NUMERIC(5,2)
);
CREATE TABLE feedback_surveys (
    survey_id INT PRIMARY KEY,
    survey_name VARCHAR(100),
    target_group VARCHAR(100)
);
CREATE TABLE survey_responses (
    response_id INT PRIMARY KEY,
    survey_id INT REFERENCES feedback_surveys(survey_id),
    answer_text TEXT
);
CREATE TABLE project_comments (
    comment_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    comment_body TEXT
);
CREATE TABLE resource_allocations (
    alloc_id INT PRIMARY KEY,
    resource_type VARCHAR(50),
    quantity INT
);
CREATE TABLE system_upgrades (
    upgrade_id INT PRIMARY KEY,
    version_number VARCHAR(20),
    completed_at TIMESTAMP
);
CREATE TABLE daily_metrics (
    metric_id INT PRIMARY KEY,
    metric_date DATE,
    value FLOAT
);
CREATE TABLE user_preferences (
    user_id INT PRIMARY KEY REFERENCES employees(emp_id),
    theme VARCHAR(50),
    language VARCHAR(10)
);