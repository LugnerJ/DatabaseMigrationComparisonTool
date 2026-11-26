DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_details;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INT REFERENCES departments(id),
    hire_date DATE NOT NULL,
    salary INT,
    status VARCHAR(50),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    priority INT,
    manager_id INT REFERENCES employees(id),
    department_id INT REFERENCES departments(id),
    status VARCHAR(50),
    budget_allocated INT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee_details (
    id SERIAL PRIMARY KEY,
    employee_id INT UNIQUE REFERENCES employees(id),
    address_line1 VARCHAR(255),
    address_line2 VARCHAR(255),
    city VARCHAR(100),
    zip_code VARCHAR(20),
    emergency_contact_name VARCHAR(255),
    emergency_contact_phone VARCHAR(50),
    years_of_experience INT,
    notes TEXT,
    last_login TIMESTAMP,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    employee_id INT REFERENCES employees(id),
    role_name VARCHAR(100),
    assigned_date DATE,
    hours_allocated INT,
    is_lead BOOLEAN DEFAULT FALSE,
    comments TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO departments (name, code, location, budget) VALUES ('Engineering', 'ENG', 'New York', 500000);
INSERT INTO departments (name, code, location, budget) VALUES ('Marketing', 'MKT', 'San Francisco', 200000);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('John', 'Doe', 'john.doe@corp.com', 1, '2020-01-01', 90000);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 1, '2021-05-15', 95000);
INSERT INTO projects (title, description, start_date, end_date, priority, manager_id, department_id, status) VALUES ('Cloud Migration', 'Migrate servers to cloud', '2023-01-01', '2023-12-31', 1, 1, 1, 'IN_PROGRESS');
INSERT INTO employee_details (employee_id, address_line1, city, zip_code) VALUES (1, '123 Main St', 'Brooklyn', '11201');
INSERT INTO project_assignments (project_id, employee_id, role_name, assigned_date, hours_allocated) VALUES (1, 2, 'Developer', '2023-02-01', 40);

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON employee_details TO data_analyst;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN job_title VARCHAR(100);
ALTER TABLE projects ADD COLUMN progress_percentage INT DEFAULT 0;
ALTER TABLE projects ADD COLUMN phase VARCHAR(50);
ALTER TABLE departments ADD COLUMN head_of_department INT;
ALTER TABLE departments ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN skill_level INT;
ALTER TABLE project_assignments ADD COLUMN completion_date DATE;
ALTER TABLE employee_details ADD COLUMN birth_date DATE;
ALTER TABLE employee_details ADD COLUMN nationality VARCHAR(50);
ALTER TABLE employee_details ADD COLUMN gender VARCHAR(10);
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE departments ADD COLUMN region VARCHAR(100);
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE employee_details ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN grade_level VARCHAR(10);
ALTER TABLE projects ADD COLUMN approval_required BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN approval_date DATE;
ALTER TABLE employee_details ADD COLUMN bank_account_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN manager_id INT;
ALTER TABLE projects ADD COLUMN audit_trail_id INT;
ALTER TABLE departments ADD COLUMN parent_dept_id INT;
ALTER TABLE projects ADD COLUMN confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE employee_details ADD COLUMN visa_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact_id INT;
ALTER TABLE departments ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN funding_source VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN performance_rating INT;
ALTER TABLE employee_details ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(20);
ALTER TABLE projects ADD COLUMN tags VARCHAR(255);
ALTER TABLE departments ADD COLUMN website_url VARCHAR(255);
ALTER TABLE employee_details ADD COLUMN office_location_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN signature_image_path VARCHAR(255);
ALTER TABLE projects ADD COLUMN feedback_required BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN hourly_rate NUMERIC(10, 2);
ALTER TABLE departments ADD COLUMN cost_center_id VARCHAR(50);
ALTER TABLE employee_details ADD COLUMN certification_date DATE;
ALTER TABLE employees ADD COLUMN profile_picture_path VARCHAR(255);
ALTER TABLE projects ADD COLUMN project_type VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN overtime_hours INT;
ALTER TABLE departments ADD COLUMN operational_hours VARCHAR(100);
ALTER TABLE employee_details ADD COLUMN health_insurance_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN union_member BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN meeting_link VARCHAR(255);