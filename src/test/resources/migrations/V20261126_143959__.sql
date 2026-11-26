DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS service_app;
CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name TEXT NOT NULL,
    office_location TEXT,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name TEXT NOT NULL,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(employee_id),
    status TEXT
);
CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role TEXT,
    PRIMARY KEY (project_id, employee_id)
);
CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(employee_id),
    task_description TEXT,
    priority INTEGER,
    due_date TIMESTAMP WITH TIME ZONE
);
INSERT INTO departments (department_id, department_name, office_location, budget) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (department_id, department_name, office_location, budget) VALUES (2, 'HR', 'Building B', 100000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, salary) VALUES (101, 'John', 'Doe', 'jdoe@example.com', 1, '2020-01-15', 85000);
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, salary) VALUES (102, 'Jane', 'Smith', 'jsmith@example.com', 1, '2021-03-22', 92000);
INSERT INTO projects (project_id, project_name, start_date, end_date, manager_id, status) VALUES (1, 'Cloud Migration', '2023-01-01', '2023-12-31', 101, 'In Progress');
INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 101, 'Lead');
INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 102, 'Developer');
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_description, priority, due_date) VALUES (1001, 1, 102, 'Setup VPC', 1, '2023-02-01 10:00:00+00');
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_description, priority, due_date) VALUES (1002, 1, 101, 'Review Architecture', 2, '2023-02-15 17:00:00+00');
GRANT SELECT, INSERT, UPDATE ON departments TO service_app;
GRANT SELECT, INSERT, UPDATE ON employees TO service_app;
GRANT SELECT, INSERT, UPDATE ON projects TO service_app;
GRANT SELECT, INSERT, UPDATE ON project_members TO service_app;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO service_app;
ALTER TABLE employees ADD COLUMN middle_name TEXT;
ALTER TABLE employees ADD COLUMN personal_email TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact_name TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact_phone TEXT;
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE employees ADD COLUMN nationality TEXT;
ALTER TABLE employees ADD COLUMN blood_type TEXT;
ALTER TABLE employees ADD COLUMN allergies TEXT;
ALTER TABLE employees ADD COLUMN medical_notes TEXT;
ALTER TABLE projects ADD COLUMN internal_code TEXT;
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE projects ADD COLUMN confidential BOOLEAN;
ALTER TABLE projects ADD COLUMN client_name TEXT;
ALTER TABLE projects ADD COLUMN project_lead_email TEXT;
ALTER TABLE projects ADD COLUMN archived BOOLEAN;
ALTER TABLE departments ADD COLUMN cost_center_id INTEGER;
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER;
ALTER TABLE departments ADD COLUMN region TEXT;
ALTER TABLE departments ADD COLUMN sector TEXT;
ALTER TABLE departments ADD COLUMN tax_id TEXT;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN blockers TEXT;
ALTER TABLE project_tasks ADD COLUMN dependencies TEXT;
ALTER TABLE project_tasks ADD COLUMN external_reference TEXT;
ALTER TABLE project_tasks ADD COLUMN tags TEXT;
ALTER TABLE project_tasks ADD COLUMN last_updated TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_tasks ADD COLUMN created_by_user TEXT;
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN environment TEXT;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN documentation_link TEXT;
ALTER TABLE project_tasks ADD COLUMN review_status TEXT;
ALTER TABLE project_tasks ADD COLUMN requires_qa BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN qa_owner TEXT;
ALTER TABLE project_tasks ADD COLUMN release_version TEXT;
ALTER TABLE project_tasks ADD COLUMN deployment_gate TEXT;
ALTER TABLE project_tasks ADD COLUMN risk_assessment TEXT;
ALTER TABLE project_tasks ADD COLUMN mitigation_plan TEXT;
ALTER TABLE project_tasks ADD COLUMN performance_impact TEXT;
ALTER TABLE project_tasks ADD COLUMN scalability_notes TEXT;
ALTER TABLE project_tasks ADD COLUMN regulatory_compliance BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN legal_clearance_date DATE;
ALTER TABLE project_tasks ADD COLUMN security_review_date DATE;
ALTER TABLE project_tasks ADD COLUMN business_justification TEXT;
ALTER TABLE project_tasks ADD COLUMN cost_allocation_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN vendor_contact TEXT;
ALTER TABLE project_tasks ADD COLUMN project_manager_comments TEXT;
ALTER TABLE project_tasks ADD COLUMN team_feedback TEXT;
ALTER TABLE project_tasks ADD COLUMN lessons_learned TEXT;
ALTER TABLE project_tasks ADD COLUMN final_report_link TEXT;
ALTER TABLE project_tasks ADD COLUMN internal_audit_required BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN audit_trail_id TEXT;
ALTER TABLE project_tasks ADD COLUMN archive_location TEXT;
ALTER TABLE project_tasks ADD COLUMN destruction_date DATE;
ALTER TABLE project_tasks ADD COLUMN retention_policy_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN sensitive_data_flag BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN encryption_level TEXT;
ALTER TABLE project_tasks ADD COLUMN data_classification TEXT;
ALTER TABLE project_tasks ADD COLUMN sovereignty_requirements TEXT;
ALTER TABLE project_tasks ADD COLUMN disaster_recovery_plan TEXT;
ALTER TABLE project_tasks ADD COLUMN business_continuity_notes TEXT;
ALTER TABLE project_tasks ADD COLUMN failover_protocol TEXT;
ALTER TABLE project_tasks ADD COLUMN uptime_sla_percentage NUMERIC(5,2);
ALTER TABLE project_tasks ADD COLUMN maintenance_window TEXT;
ALTER TABLE project_tasks ADD COLUMN support_level_agreement TEXT;
ALTER TABLE project_tasks ADD COLUMN escalation_path TEXT;
ALTER TABLE project_tasks ADD COLUMN communication_plan TEXT;
ALTER TABLE project_tasks ADD COLUMN stakeholder_list TEXT;
ALTER TABLE project_tasks ADD COLUMN project_board_approval BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN financial_approval_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN vendor_contract_id TEXT;
ALTER TABLE project_tasks ADD COLUMN procurement_method TEXT;
ALTER TABLE project_tasks ADD COLUMN logistics_contact TEXT;
ALTER TABLE project_tasks ADD COLUMN equipment_required TEXT;
ALTER TABLE project_tasks ADD COLUMN software_dependencies TEXT;
ALTER TABLE project_tasks ADD COLUMN licensing_details TEXT;
ALTER TABLE project_tasks ADD COLUMN audit_log_active BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN logging_level TEXT;
ALTER TABLE project_tasks ADD COLUMN monitoring_tools TEXT;
ALTER TABLE project_tasks ADD COLUMN alerting_thresholds TEXT;
ALTER TABLE project_tasks ADD COLUMN service_manager_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN ops_lead_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN tech_lead_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN dev_ops_lead_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN product_owner_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN designer_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN analyst_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN qa_lead_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN security_officer_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN legal_counsel_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN external_consultant_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN project_sponsor_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN steering_committee_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN executive_sponsor_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN project_office_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN regional_director_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN global_lead_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN business_unit_head_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN strategy_alignment_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN market_impact_rating INTEGER;
ALTER TABLE project_tasks ADD COLUMN innovation_index INTEGER;
ALTER TABLE project_tasks ADD COLUMN environmental_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN social_responsibility_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN governance_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN future_readiness_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN sustainability_rating INTEGER;
ALTER TABLE project_tasks ADD COLUMN community_impact_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN internal_customer_rating INTEGER;
ALTER TABLE project_tasks ADD COLUMN supplier_relationship_score INTEGER