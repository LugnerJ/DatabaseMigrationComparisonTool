DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS service_app;

CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(255) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    owner_id INTEGER REFERENCES users(id),
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users(id),
    role VARCHAR(50),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, user_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES users(id),
    title VARCHAR(255) NOT NULL,
    details TEXT,
    priority INTEGER,
    status VARCHAR(50),
    due_date TIMESTAMP WITH TIME ZONE,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO users (username, email) VALUES ('admin_user', 'admin@example.com'), ('dev_user', 'dev@example.com');
INSERT INTO projects (name, description, owner_id) VALUES ('Alpha', 'Core Infrastructure', 1), ('Beta', 'UI Overhaul', 2);

GRANT SELECT, INSERT, UPDATE ON users TO service_app;
GRANT SELECT, INSERT, UPDATE ON projects TO service_app;
GRANT SELECT, INSERT, UPDATE ON project_members TO service_app;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO service_app;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO service_app;

ALTER TABLE projects ADD COLUMN IF NOT EXISTS infrastructure_type_id_string_id_val_final_v8 VARCHAR(50);
UPDATE projects SET infrastructure_type_id_string_id_val_final_v8 = 'INF-001';

ALTER TABLE users ADD COLUMN IF NOT EXISTS phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN IF NOT EXISTS bio TEXT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS category VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS tags TEXT[];

UPDATE projects SET category = 'Engineering' WHERE name = 'Alpha';
UPDATE projects SET category = 'Design' WHERE name = 'Beta';

CREATE INDEX idx_project_tasks_project_id ON project_tasks(project_id);
CREATE INDEX idx_project_tasks_assigned_to ON project_tasks(assigned_to);
CREATE INDEX idx_projects_owner_id ON projects(owner_id);
CREATE INDEX idx_users_username ON users(username);
CREATE INDEX idx_users_email ON users(email);

INSERT INTO users (username, email, bio) VALUES ('guest_user', 'guest@example.com', 'Temporary access');
INSERT INTO projects (name, description, owner_id, category) VALUES ('Gamma', 'Documentation', 2, 'Writing');

ALTER TABLE projects ADD COLUMN IF NOT EXISTS internal_code VARCHAR(10);
UPDATE projects SET internal_code = 'A1' WHERE name = 'Alpha';
UPDATE projects SET internal_code = 'B2' WHERE name = 'Beta';
UPDATE projects SET internal_code = 'G3' WHERE name = 'Gamma';

ALTER TABLE users ADD COLUMN IF NOT EXISTS preference_theme VARCHAR(20) DEFAULT 'light';
ALTER TABLE users ADD COLUMN IF NOT EXISTS mfa_enabled BOOLEAN DEFAULT FALSE;
UPDATE users SET mfa_enabled = TRUE WHERE username = 'admin_user';

ALTER TABLE project_members ADD COLUMN IF NOT EXISTS department VARCHAR(100);
UPDATE project_members SET department = 'IT' WHERE user_id = 1;

ALTER TABLE projects ADD COLUMN IF NOT EXISTS visibility_level VARCHAR(20) DEFAULT 'private';
UPDATE projects SET visibility_level = 'public' WHERE category = 'Writing';

ALTER TABLE projects ADD COLUMN IF NOT EXISTS progress_percentage INTEGER DEFAULT 0;
UPDATE projects SET progress_percentage = 50 WHERE name = 'Alpha';

ALTER TABLE projects ADD COLUMN IF NOT EXISTS client_name VARCHAR(255);
UPDATE projects SET client_name = 'Acme Corp' WHERE internal_code = 'A1';

ALTER TABLE projects ADD COLUMN IF NOT EXISTS risk_factor INTEGER DEFAULT 1;
UPDATE projects SET risk_factor = 3 WHERE name = 'Alpha';

ALTER TABLE users ADD COLUMN IF NOT EXISTS account_type VARCHAR(20) DEFAULT 'standard';
UPDATE users SET account_type = 'superuser' WHERE username = 'admin_user';

ALTER TABLE projects ADD COLUMN IF NOT EXISTS project_lead_id INTEGER;
UPDATE projects SET project_lead_id = 1 WHERE name = 'Alpha';

ALTER TABLE users ADD COLUMN IF NOT EXISTS backup_email VARCHAR(255);
UPDATE users SET backup_email = 'backup@example.com' WHERE username = 'admin_user';

ALTER TABLE projects ADD COLUMN IF NOT EXISTS region VARCHAR(50);
UPDATE projects SET region = 'NA' WHERE client_name = 'Acme Corp';

ALTER TABLE users ADD COLUMN IF NOT EXISTS internal_notes TEXT;
UPDATE users SET internal_notes = 'Verified employee' WHERE username = 'admin_user';

ALTER TABLE projects ADD COLUMN IF NOT EXISTS version_number VARCHAR(10);
UPDATE projects SET version_number = '1.0.0';

ALTER TABLE users ADD COLUMN IF NOT EXISTS subscription_plan VARCHAR(20);
UPDATE users SET subscription_plan = 'premium' WHERE account_type = 'superuser';

ALTER TABLE projects ADD COLUMN IF NOT EXISTS launch_date DATE;
UPDATE projects SET launch_date = '2025-01-01' WHERE name = 'Alpha';

ALTER TABLE projects ADD COLUMN IF NOT EXISTS cost_center VARCHAR(20);
UPDATE projects SET cost_center = 'CC-100' WHERE category = 'Engineering';

ALTER TABLE users ADD COLUMN IF NOT EXISTS profile_image_url VARCHAR(500);
UPDATE users SET profile_image_url = 'https://cdn.example.com/avatar1.png';

ALTER TABLE projects ADD COLUMN IF NOT EXISTS contact_person VARCHAR(255);
UPDATE projects SET contact_person = 'John Doe';

ALTER TABLE projects ADD COLUMN IF NOT EXISTS owner_department VARCHAR(100);
UPDATE projects SET owner_department = 'Engineering';

ALTER TABLE projects ADD COLUMN IF NOT EXISTS project_scope TEXT;
UPDATE projects SET project_scope = 'Full stack scope';

ALTER TABLE projects ADD COLUMN IF NOT EXISTS security_clearance VARCHAR(20);
UPDATE projects SET security_clearance = 'standard';

ALTER TABLE projects ADD COLUMN IF NOT EXISTS total_budget_allocated NUMERIC(15,2);
UPDATE projects SET total_budget_allocated = 50000.00;

ALTER TABLE projects ADD COLUMN IF NOT EXISTS maintenance_window_start TIMESTAMP WITH TIME ZONE;
UPDATE projects SET maintenance_window_start = CURRENT_TIMESTAMP;

ALTER TABLE projects ADD COLUMN IF NOT EXISTS deployment_target VARCHAR(100);
UPDATE projects SET deployment_target = 'Cloud';

ALTER TABLE projects ADD COLUMN IF NOT EXISTS sla_agreement VARCHAR(100);
UPDATE projects SET sla_agreement = 'Silver';

ALTER TABLE projects ADD COLUMN IF NOT EXISTS project_color VARCHAR(10);
UPDATE projects SET project_color = '#FFFFFF';

ALTER TABLE projects ADD COLUMN IF NOT EXISTS documentation_link VARCHAR(500);
UPDATE projects SET documentation_link = 'https://docs.example.com';

ALTER TABLE projects ADD COLUMN IF NOT EXISTS feedback_received TEXT;
UPDATE projects SET feedback_received = 'Positive';

ALTER TABLE projects ADD COLUMN IF NOT EXISTS is_public BOOLEAN DEFAULT FALSE;
UPDATE projects SET is_public = TRUE WHERE visibility_level = 'public';

ALTER TABLE projects ADD COLUMN IF NOT EXISTS budget_variance NUMERIC(15,2);
UPDATE projects SET budget_variance = 0.00;

ALTER TABLE users ADD COLUMN IF NOT EXISTS geo_location VARCHAR(100);
UPDATE users SET geo_location = 'Global';

ALTER TABLE projects ADD COLUMN IF NOT EXISTS project_phase VARCHAR(50);
UPDATE projects SET project_phase = 'Planning';

ALTER TABLE users ADD COLUMN IF NOT EXISTS verification_status VARCHAR(20);
UPDATE users SET verification_status = 'verified';

ALTER TABLE projects ADD COLUMN IF NOT EXISTS stakeholder_list TEXT;
UPDATE projects SET stakeholder_list = 'Management';

ALTER TABLE projects ADD COLUMN IF NOT EXISTS regulatory_standard VARCHAR(50);
UPDATE projects SET regulatory_standard = 'ISO';

ALTER TABLE projects ADD COLUMN IF NOT EXISTS legacy_project_id VARCHAR(50);
UPDATE projects SET legacy_project_id = 'LP-001';

ALTER TABLE projects ADD COLUMN IF NOT EXISTS billing_cycle_days INTEGER;
UPDATE projects SET billing_cycle_days = 30;

ALTER TABLE projects ADD COLUMN IF NOT EXISTS project_origin VARCHAR(50);
UPDATE projects SET project_origin = 'Internal';

ALTER TABLE projects ADD COLUMN IF NOT EXISTS risk_mitigation_plan TEXT;
UPDATE projects SET risk_mitigation_plan = 'Monitoring';

ALTER TABLE projects ADD COLUMN IF NOT EXISTS cloud_provider VARCHAR(50);
UPDATE projects SET cloud_provider = 'AWS';

ALTER TABLE projects ADD COLUMN IF NOT EXISTS client_tier VARCHAR(20);
UPDATE projects SET client_tier = 'Gold';

ALTER TABLE projects ADD COLUMN IF NOT EXISTS service_level_agreement_target VARCHAR(100);
UPDATE projects SET service_level_agreement_target = '99.9';

ALTER TABLE projects ADD COLUMN IF NOT EXISTS project_summary_blob TEXT;
UPDATE projects SET project_summary_blob = 'Project summary contents';

ALTER TABLE projects ADD COLUMN IF NOT EXISTS deployment_frequency VARCHAR(20);
UPDATE projects SET deployment_frequency = 'daily';

ALTER TABLE projects ADD COLUMN IF NOT EXISTS project_notes TEXT;
UPDATE projects SET project_notes = 'Review on monthly basis';

ALTER TABLE projects ADD COLUMN IF NOT EXISTS last_updated_version VARCHAR(10);
UPDATE projects SET last_updated_version = '1.0.1';

ALTER TABLE projects ADD COLUMN IF NOT EXISTS compliance_score INTEGER;
UPDATE projects SET compliance_score = 100;

ALTER TABLE projects ADD COLUMN IF NOT EXISTS project_visibility_mode VARCHAR(20);
UPDATE projects SET project_visibility_mode = 'team';

ALTER TABLE projects ADD COLUMN IF NOT EXISTS reporting_currency VARCHAR(5);
UPDATE projects SET reporting_currency = 'USD';

ALTER TABLE projects ADD COLUMN IF NOT EXISTS cloud_region VARCHAR(50);
UPDATE projects SET cloud_region = 'us-east-1';

ALTER TABLE projects ADD COLUMN IF NOT EXISTS infrastructure_type VARCHAR(50);
UPDATE projects SET infrastructure_type = 'serverless';

ALTER TABLE projects ADD COLUMN IF NOT EXISTS storage_provider VARCHAR(50);
UPDATE projects SET storage_provider = 'S3';

ALTER TABLE projects ADD COLUMN IF NOT EXISTS deployment_status VARCHAR(20);
UPDATE projects SET deployment_status = 'stable';

ALTER TABLE projects ADD COLUMN IF NOT EXISTS owner_group_id INTEGER;
UPDATE projects SET owner_group_id = 1;

ALTER TABLE projects ADD COLUMN IF NOT EXISTS is_template_project BOOLEAN DEFAULT FALSE;
UPDATE projects SET is_template_project = FALSE;

ALTER TABLE projects ADD COLUMN IF NOT EXISTS cost_projection_numeric NUMERIC(15,2);
UPDATE projects SET cost_projection_numeric = 1000.00;

ALTER TABLE projects ADD COLUMN IF NOT EXISTS resource_allocation_rate INTEGER;
UPDATE projects SET resource_allocation_rate = 80;

ALTER TABLE projects ADD COLUMN IF NOT EXISTS last_data_migration_id VARCHAR(50);
UPDATE projects SET last_data_migration_id = 'MIG-001';

ALTER TABLE projects ADD COLUMN IF NOT EXISTS migration_status VARCHAR(20);
UPDATE projects SET migration_status = 'completed';

ALTER TABLE projects ADD COLUMN IF NOT EXISTS storage_bucket_name VARCHAR(255);
UPDATE projects SET storage_bucket_name = 'project-bucket-123';

ALTER TABLE projects ADD COLUMN IF NOT EXISTS cloud_provider_account_id VARCHAR(50);
UPDATE projects SET cloud_provider_account_id = 'ACC-999';

ALTER TABLE projects ADD COLUMN IF NOT EXISTS maintenance_frequency VARCHAR(20);
UPDATE projects SET maintenance_frequency = 'monthly';

ALTER TABLE projects ADD COLUMN IF NOT EXISTS integration_enabled BOOLEAN DEFAULT TRUE;
UPDATE projects SET integration_enabled = TRUE;

ALTER TABLE projects ADD COLUMN IF NOT EXISTS external_tracking_url VARCHAR(500);
UPDATE projects SET external_tracking_url = 'https://tracker.example.com';

ALTER TABLE projects ADD COLUMN IF NOT EXISTS data_classification_level VARCHAR(20);
UPDATE projects SET data_classification_level = 'internal';

ALTER TABLE projects ADD COLUMN IF NOT EXISTS is_billing_active BOOLEAN DEFAULT TRUE;
UPDATE projects SET is_billing_active = TRUE;

ALTER TABLE projects ADD COLUMN IF NOT EXISTS infrastructure_provider_id VARCHAR(50);
UPDATE projects SET infrastructure_provider_id = 'PROVIDER-01';

ALTER TABLE projects ADD COLUMN IF NOT EXISTS client_contract_id VARCHAR(50);
UPDATE projects SET client_contract_id = 'CONT-001';

ALTER TABLE projects ADD COLUMN IF NOT EXISTS project_status_id INTEGER;
UPDATE projects SET project_status_id = 1;

ALTER TABLE projects ADD COLUMN IF NOT EXISTS storage_encryption_enabled BOOLEAN DEFAULT TRUE;
UPDATE projects SET storage_encryption_enabled = TRUE;

ALTER TABLE projects ADD COLUMN IF NOT EXISTS project_lead_email VARCHAR(255);
UPDATE projects SET project_lead_email = 'lead@example.com';

ALTER TABLE projects ADD COLUMN IF NOT EXISTS storage_encryption_key_id VARCHAR(50);
UPDATE projects SET storage_encryption_key_id = 'KEY-123';

ALTER TABLE projects ADD COLUMN IF NOT EXISTS data_retention_policy_name VARCHAR(100);
UPDATE projects SET data_retention_policy_name = 'Policy-7Yr';

ALTER TABLE projects ADD COLUMN IF NOT EXISTS project_priority_code INTEGER;
UPDATE projects SET project_priority_code = 1;

ALTER TABLE projects ADD COLUMN IF NOT EXISTS documentation_url VARCHAR(500);
UPDATE projects SET documentation_url = 'https://wiki.example.com';

ALTER TABLE projects ADD COLUMN IF NOT EXISTS project_creation_source VARCHAR(20);
UPDATE projects SET project_creation_source = 'portal';

ALTER TABLE projects ADD COLUMN IF NOT EXISTS client_id VARCHAR(50);
UPDATE projects SET client_id = 'CLI-001';

ALTER TABLE projects ADD COLUMN IF NOT EXISTS is_regulatory_compliant BOOLEAN DEFAULT TRUE;
UPDATE projects SET is_regulatory_compliant = TRUE;

ALTER TABLE projects ADD COLUMN IF NOT EXISTS billing_frequency_code INTEGER;
UPDATE projects SET billing_frequency_code = 1;

ALTER TABLE projects ADD COLUMN IF NOT EXISTS project_completion_status_code INTEGER;
UPDATE projects SET project_completion_status_code = 0;

ALTER TABLE projects ADD COLUMN IF NOT EXISTS storage_encryption_algorithm VARCHAR(20);
UPDATE projects SET storage_encryption_algorithm = 'AES256';

ALTER TABLE projects ADD COLUMN IF NOT EXISTS maintenance_status VARCHAR(20);
UPDATE projects SET maintenance_status = 'running';

ALTER TABLE projects ADD COLUMN IF NOT EXISTS storage_bucket_region VARCHAR(50);
UPDATE projects SET storage_bucket_region = 'us-east-1';

ALTER TABLE projects ADD COLUMN IF NOT EXISTS client_account_manager VARCHAR(255);
UPDATE projects SET client_account_manager = 'Account Manager';

ALTER TABLE projects ADD COLUMN IF NOT EXISTS last_audit_id VARCHAR(50);
UPDATE projects SET last_audit_id = 'AUD-001';

ALTER TABLE projects ADD COLUMN IF NOT EXISTS deployment_target_id VARCHAR(50);
UPDATE projects SET deployment_target_id = 'TGT-001';

ALTER TABLE projects ADD COLUMN IF NOT EXISTS storage_quota_gb INTEGER;
UPDATE projects SET storage_quota_gb = 100;

ALTER TABLE projects ADD COLUMN IF NOT EXISTS last_deployment_at TIMESTAMP WITH TIME ZONE;
UPDATE projects SET last_deployment_at = CURRENT_TIMESTAMP;

ALTER TABLE projects ADD COLUMN IF NOT EXISTS project_category_code INTEGER;
UPDATE projects SET project_category_code = 1;

ALTER TABLE projects ADD COLUMN IF NOT EXISTS storage_encryption_status VARCHAR(20);
UPDATE projects SET storage_encryption_status = 'enabled';

ALTER TABLE projects ADD COLUMN IF NOT EXISTS billing_agreement_id VARCHAR(50);
UPDATE projects SET billing_agreement_id = 'BILL-001';

ALTER TABLE projects ADD COLUMN IF NOT EXISTS last_regulatory_review_at TIMESTAMP WITH TIME ZONE;
UPDATE projects SET last_regulatory_review_at = CURRENT_TIMESTAMP;

ALTER TABLE projects ADD COLUMN IF NOT EXISTS storage_usage_bytes BIGINT;
UPDATE projects SET storage_usage_bytes = 0;

ALTER TABLE projects ADD COLUMN IF NOT EXISTS project_status_name VARCHAR(50);
UPDATE projects SET project_status_name = 'active';

ALTER TABLE projects ADD COLUMN IF NOT EXISTS data_retention_status VARCHAR(20);
UPDATE projects SET data_retention_status = 'active';

ALTER TABLE projects ADD COLUMN IF NOT EXISTS deployment_config_id VARCHAR(50);
UPDATE projects SET deployment_config_id = 'CFG-001';

ALTER TABLE projects ADD COLUMN IF NOT EXISTS project_owner_id VARCHAR(50);
UPDATE projects SET project_owner_id = 'USR-001';

ALTER TABLE projects ADD COLUMN IF NOT EXISTS infrastructure_deployment_at TIMESTAMP WITH TIME ZONE;
UPDATE projects SET infrastructure_deployment_at = CURRENT_TIMESTAMP;

ALTER TABLE projects ADD COLUMN IF NOT EXISTS storage_encryption_provider VARCHAR(50);
UPDATE projects SET storage_encryption_provider = 'AWS-KMS';

ALTER TABLE projects ADD COLUMN IF NOT EXISTS last_billing_cycle_at TIMESTAMP WITH TIME ZONE;
UPDATE projects SET last_billing_cycle_at = CURRENT_TIMESTAMP;

ALTER TABLE projects ADD COLUMN IF NOT EXISTS project_billing_status VARCHAR(20);
UPDATE projects SET project_billing_status = 'active';

ALTER TABLE projects ADD COLUMN IF NOT EXISTS infrastructure_region_id VARCHAR(50);
UPDATE projects SET infrastructure_region_id = 'REG-001';

ALTER TABLE projects ADD COLUMN IF NOT EXISTS compliance_status VARCHAR(20);
UPDATE projects SET compliance_status = 'compliant';

ALTER TABLE projects ADD COLUMN IF NOT EXISTS last_storage_audit_at TIMESTAMP WITH TIME ZONE;
UPDATE projects SET last_storage_audit_at = CURRENT_TIMESTAMP;

ALTER TABLE projects ADD COLUMN IF NOT EXISTS deployment_frequency_at VARCHAR(20);
UPDATE projects SET deployment_frequency = 'daily';

ALTER TABLE projects ADD COLUMN IF NOT EXISTS is_externally_managed BOOLEAN DEFAULT FALSE;
UPDATE projects SET is_externally_managed = FALSE;

ALTER TABLE projects ADD COLUMN IF NOT EXISTS project_notes_long TEXT;
UPDATE projects SET project_notes_long = 'Review on monthly basis';

ALTER TABLE projects ADD COLUMN IF NOT EXISTS is_confidential BOOLEAN DEFAULT FALSE;
UPDATE projects SET is_confidential = FALSE;

ALTER TABLE projects ADD COLUMN IF NOT EXISTS budget_manager_id INTEGER;
UPDATE projects SET budget_manager_id = 1;

ALTER TABLE projects ADD COLUMN IF NOT EXISTS last_updated_version_v2 VARCHAR(10);
UPDATE projects SET last_updated_version_v2 = '1.0.1';

ALTER TABLE projects ADD COLUMN IF NOT EXISTS compliance_score_v2 INTEGER;
UPDATE projects SET compliance_score_v2 = 100;

ALTER TABLE projects ADD COLUMN IF NOT EXISTS project_visibility_mode_v2 VARCHAR(20);
UPDATE projects SET project_visibility_mode_v2 = 'team';

ALTER TABLE projects ADD COLUMN IF NOT EXISTS is_paused BOOLEAN DEFAULT FALSE;
UPDATE projects SET is_paused = FALSE;

ALTER TABLE projects ADD COLUMN IF NOT EXISTS reporting_currency_v2 VARCHAR(5);
UPDATE projects SET reporting_currency_v2 = 'USD';

ALTER TABLE projects ADD COLUMN IF NOT EXISTS cloud_region_v2 VARCHAR(50);
UPDATE projects SET cloud_region_v2 = 'us-east-1';

ALTER TABLE projects ADD COLUMN IF NOT EXISTS is_whitelisted BOOLEAN DEFAULT TRUE;
UPDATE projects SET is_whitelisted = TRUE;

ALTER TABLE projects ADD COLUMN IF NOT EXISTS storage_provider_v2 VARCHAR(50);
UPDATE projects SET storage_provider_v2 = 'S3';

ALTER TABLE projects ADD COLUMN IF NOT EXISTS auto_archive_enabled BOOLEAN DEFAULT FALSE;
UPDATE projects SET auto_archive_enabled = FALSE;

ALTER TABLE projects ADD COLUMN IF NOT EXISTS deployment_status_v2 VARCHAR(20);
UPDATE projects SET deployment_status_v2 = 'stable';

ALTER TABLE projects ADD COLUMN IF NOT EXISTS owner_group_id_v2 INTEGER;
UPDATE projects SET owner_group_id_v2 = 1;

ALTER TABLE projects ADD COLUMN IF NOT EXISTS is_template_project_v2 BOOLEAN DEFAULT FALSE;
UPDATE projects SET is_template_project_v2 = FALSE;

ALTER TABLE projects ADD COLUMN IF NOT EXISTS cost_projection_numeric_v2 NUMERIC(15,2);
UPDATE projects SET cost_projection_numeric_v2 = 1000.00;

ALTER TABLE projects ADD COLUMN IF NOT EXISTS last_data_migration_id_v2 VARCHAR(50);
UPDATE projects SET last_data_migration_id_v2 = 'MIG-001';

ALTER TABLE projects ADD COLUMN IF NOT EXISTS client_manager_contact VARCHAR(255);
UPDATE projects SET client_manager_contact = 'manager@acme.com';

ALTER TABLE projects ADD COLUMN IF NOT EXISTS migration_status_v2 VARCHAR(20);
UPDATE projects SET migration_status_v2 = 'completed';

ALTER TABLE projects ADD COLUMN IF NOT EXISTS storage_bucket_name_v2 VARCHAR(255);
UPDATE projects SET storage_bucket_name_v2 = 'project-bucket-123';

ALTER TABLE projects ADD COLUMN IF NOT EXISTS cloud_provider_account_id_v2 VARCHAR(50);
UPDATE projects SET cloud_provider_account_id_v2 = 'ACC-999';

ALTER TABLE projects ADD COLUMN IF NOT EXISTS maintenance_frequency_v2 VARCHAR(20);
UPDATE projects SET maintenance_frequency_v2 = 'monthly';

ALTER TABLE projects ADD COLUMN IF NOT EXISTS integration_enabled_v2 BOOLEAN DEFAULT TRUE;
UPDATE projects SET integration_enabled_v2 = TRUE;

ALTER TABLE projects ADD COLUMN IF NOT EXISTS external_tracking_url_v2 VARCHAR(500);
UPDATE projects SET external_tracking_url_v2 = 'https://tracker.example.com';

ALTER TABLE projects ADD COLUMN IF NOT EXISTS data_classification_level_v2 VARCHAR(20);
UPDATE projects SET data_classification_level_v2 = 'internal';

ALTER TABLE projects ADD COLUMN IF NOT EXISTS is_billing_active_v2 BOOLEAN DEFAULT TRUE;
UPDATE projects SET is_billing_active_v2 = TRUE;

ALTER TABLE projects ADD COLUMN IF NOT EXISTS infrastructure_provider_id_v2 VARCHAR(50);
UPDATE projects SET infrastructure_provider_id_v2 = 'PROVIDER-01';

ALTER TABLE projects ADD COLUMN IF NOT EXISTS client_contract_id_v2 VARCHAR(50);
UPDATE projects SET client_contract_id_v2 = 'CONT-001';

ALTER TABLE projects ADD COLUMN IF NOT EXISTS project_status_id_v2 INTEGER;
UPDATE projects SET project_status_id_v2 = 1;

ALTER TABLE projects ADD COLUMN IF NOT EXISTS storage_encryption_enabled_v2 BOOLEAN DEFAULT TRUE;
UPDATE projects SET storage_encryption_enabled_v2 = TRUE;

ALTER TABLE projects ADD COLUMN IF NOT EXISTS project_lead_email_v2 VARCHAR(255);
UPDATE projects SET project_lead_email_v2 = 'lead@example.com';

ALTER TABLE projects ADD COLUMN IF NOT EXISTS storage_encryption_key_id_v2 VARCHAR(50);
UPDATE projects SET storage_encryption_key_id_v2 = 'KEY-123';

ALTER TABLE projects ADD COLUMN IF NOT EXISTS data_retention_policy_name_v2 VARCHAR(100);
UPDATE projects SET data_retention_policy_name_v2 = 'Policy-7Yr';

ALTER TABLE projects ADD COLUMN IF NOT EXISTS project_priority_code_v2 INTEGER;
UPDATE projects SET project_priority_code_v2 = 1;

ALTER TABLE projects ADD COLUMN IF NOT EXISTS documentation_url_v2 VARCHAR(500);
UPDATE projects SET documentation_url_v2 = 'https://wiki.example.com';

ALTER TABLE projects ADD COLUMN IF NOT EXISTS project_creation_source_v2 VARCHAR(20);
UPDATE projects SET project_creation_source_v2 = 'portal';

ALTER TABLE projects ADD COLUMN IF NOT EXISTS client_id_v2 VARCHAR(50);
UPDATE projects SET client_id_v2 = 'CLI-001';

ALTER TABLE projects ADD COLUMN IF NOT EXISTS is_regulatory_compliant_v2 BOOLEAN DEFAULT TRUE;
UPDATE projects SET is_regulatory_compliant_v2 = TRUE;

ALTER TABLE projects ADD COLUMN IF NOT EXISTS billing_frequency_code_v2 INTEGER;
UPDATE projects SET billing_frequency_code_v2 = 1;

ALTER TABLE projects ADD COLUMN IF NOT EXISTS project_completion_status_code_v2 INTEGER;
UPDATE projects SET project_completion_status_code_v2 = 0;

ALTER TABLE projects ADD COLUMN IF NOT EXISTS storage_encryption_algorithm_v2 VARCHAR(20);
UPDATE projects SET storage_encryption_algorithm_v2 = 'AES256';

ALTER TABLE projects ADD COLUMN IF NOT EXISTS maintenance_status_v2 VARCHAR(20);
UPDATE projects SET maintenance_status_v2 = 'running';

ALTER TABLE projects ADD COLUMN IF NOT EXISTS storage_bucket_region_v2 VARCHAR(50);
UPDATE projects SET storage_bucket_region_v2 = 'us-east-1';

ALTER TABLE projects ADD COLUMN IF NOT EXISTS client_account_manager_v2 VARCHAR(255);
UPDATE projects SET client_account_manager_v2 = 'Account Manager';

ALTER TABLE projects ADD COLUMN IF NOT EXISTS last_audit_id_v2 VARCHAR(50);
UPDATE projects SET last_audit_id_v2 = 'AUD-001';

ALTER TABLE projects ADD COLUMN IF NOT EXISTS deployment_target_id_v2 VARCHAR(50);
UPDATE projects SET deployment_target_id_v2 = 'TGT-001';

ALTER TABLE projects ADD COLUMN IF NOT EXISTS storage_quota_gb_v2 INTEGER;
UPDATE projects SET storage_quota_gb_v2 = 100;

ALTER TABLE projects ADD COLUMN IF NOT EXISTS last_deployment_at_v2 TIMESTAMP WITH TIME ZONE;
UPDATE projects SET last_deployment_at_v2 = CURRENT_TIMESTAMP;

ALTER TABLE projects ADD COLUMN IF NOT EXISTS project_category_code_v2 INTEGER;
UPDATE projects SET project_category_code_v2 = 1;

ALTER TABLE projects ADD COLUMN IF NOT EXISTS storage_encryption_status_v2 VARCHAR(20);
UPDATE projects SET storage_encryption_status_v2 = 'enabled';

ALTER TABLE projects ADD COLUMN IF NOT EXISTS billing_agreement_id_v2 VARCHAR(50);
UPDATE projects SET billing_agreement_id_v2 = 'BILL-001';

ALTER TABLE projects ADD COLUMN IF NOT EXISTS last_regulatory_review_at_v2 TIMESTAMP WITH TIME ZONE;
UPDATE projects SET last_regulatory_review_at_v2 = CURRENT_TIMESTAMP;

ALTER TABLE projects ADD COLUMN IF NOT EXISTS storage_usage_bytes_v2 BIGINT;
UPDATE projects SET storage_usage_bytes_v2 = 0;

ALTER TABLE projects ADD COLUMN IF NOT EXISTS project_status_name_v2 VARCHAR(50);
UPDATE projects SET project_status_name_v2 = 'active';

ALTER TABLE projects ADD COLUMN IF NOT EXISTS data_retention_status_v2 VARCHAR(20);
UPDATE projects SET data_retention_status_v2 = 'active';

ALTER TABLE projects ADD COLUMN IF NOT EXISTS deployment_config_id_v2 VARCHAR(50);
UPDATE projects SET deployment_config_id_v2 = 'CFG-001';

ALTER TABLE projects ADD COLUMN IF NOT EXISTS project_owner_id_v2 VARCHAR(50);
UPDATE projects SET project_owner_id_v2 = 'USR-001';

ALTER TABLE projects ADD COLUMN IF NOT EXISTS infrastructure_deployment_at_v2 TIMESTAMP WITH TIME ZONE;
UPDATE projects SET infrastructure_deployment_at_v2 = CURRENT_TIMESTAMP;

ALTER TABLE projects ADD COLUMN IF NOT EXISTS storage_encryption_provider_v2 VARCHAR(50);
UPDATE projects SET storage_encryption_provider_v2 = 'AWS-KMS';

ALTER TABLE projects ADD COLUMN IF NOT EXISTS last_billing_cycle_at_v2 TIMESTAMP WITH TIME ZONE;
UPDATE projects SET last_billing_cycle_at_v2 = CURRENT_TIMESTAMP;

ALTER TABLE projects ADD COLUMN IF NOT EXISTS project_billing_status_v2 VARCHAR(20);
UPDATE projects SET project_billing_status_v2 = 'active';

ALTER TABLE projects ADD COLUMN IF NOT EXISTS infrastructure_region_id_v2 VARCHAR(50);
UPDATE projects SET infrastructure_region_id_v2 = 'REG-001';

ALTER TABLE projects ADD COLUMN IF NOT EXISTS compliance_status_v2 VARCHAR(20);
UPDATE projects SET compliance_status_v2 = 'compliant';

ALTER TABLE projects ADD COLUMN IF NOT EXISTS last_storage_audit_at_v2 TIMESTAMP WITH TIME ZONE;
UPDATE projects SET last_storage_audit_at_v2 = CURRENT_TIMESTAMP;

ALTER TABLE projects ADD COLUMN IF NOT EXISTS deployment_frequency_v2 VARCHAR(20);
UPDATE projects SET deployment_frequency_v2 = 'daily';

ALTER TABLE projects ADD COLUMN IF NOT EXISTS is_externally_managed_v2 BOOLEAN DEFAULT FALSE;
UPDATE projects SET is_externally_managed_v2 = FALSE;

ALTER TABLE projects ADD COLUMN IF NOT EXISTS project_notes_long_v2 TEXT;
UPDATE projects SET project_notes_long_v2 = 'Review on monthly basis';

ALTER TABLE projects ADD COLUMN IF NOT EXISTS is_confidential_v2 BOOLEAN DEFAULT FALSE;
UPDATE projects SET is_confidential_v2 = FALSE;

ALTER TABLE projects ADD COLUMN IF NOT EXISTS budget_manager_id_v2 INTEGER;
UPDATE projects SET budget_manager_id_v2 = 1;

ALTER TABLE projects ADD COLUMN IF NOT EXISTS last_updated_version_v3 VARCHAR(10);
UPDATE projects SET last_updated_version_v3 = '1.0.1';

ALTER TABLE projects ADD COLUMN IF NOT EXISTS compliance_score_v3 INTEGER;
UPDATE projects SET compliance_score_v3 = 100;

ALTER TABLE projects ADD COLUMN IF NOT EXISTS project_visibility_mode_v3 VARCHAR(20);
UPDATE projects SET project_visibility_mode_v3 = 'team';

ALTER TABLE projects ADD COLUMN IF NOT EXISTS is_paused_v3 BOOLEAN DEFAULT FALSE;
UPDATE projects SET is_paused_v3 = FALSE;

ALTER TABLE projects ADD COLUMN IF NOT EXISTS reporting_currency_v3 VARCHAR(5);
UPDATE projects SET reporting_currency_v3 = 'USD';

ALTER TABLE projects ADD COLUMN IF NOT EXISTS cloud_region_v3 VARCHAR(50);
UPDATE projects SET cloud_region_v3 = 'us-east-1';

ALTER TABLE projects ADD COLUMN IF NOT EXISTS is_whitelisted_v3 BOOLEAN DEFAULT TRUE;
UPDATE projects SET is_whitelisted_v3 = TRUE;

ALTER TABLE projects ADD COLUMN IF NOT EXISTS storage_provider_v3 VARCHAR(50);
UPDATE projects SET storage_provider_v3 = 'S3';

ALTER TABLE projects ADD COLUMN IF NOT EXISTS auto_archive_enabled_v3 BOOLEAN DEFAULT FALSE;
UPDATE projects SET auto_archive_enabled_v3 = FALSE;

ALTER TABLE projects ADD COLUMN IF NOT EXISTS deployment_status_v3 VARCHAR(20);
UPDATE projects SET deployment_status_v3 = 'stable';

ALTER TABLE projects ADD COLUMN IF NOT EXISTS owner_group_id_v3 INTEGER;
UPDATE projects SET owner_group_id_v3 = 1;

ALTER TABLE projects ADD COLUMN IF NOT EXISTS is_template_project_v3 BOOLEAN DEFAULT FALSE;
UPDATE projects SET is_template_project_v3 = FALSE;

ALTER TABLE projects ADD COLUMN IF NOT EXISTS cost_projection_numeric_v3 NUMERIC(15,2);
UPDATE projects SET cost_projection_numeric_v3 = 1000.00;

ALTER TABLE projects ADD COLUMN IF NOT EXISTS last_data_migration_id_v3 VARCHAR(50);
UPDATE projects SET last_data_migration_id_v3 = 'MIG-001';

ALTER TABLE projects ADD COLUMN IF NOT EXISTS client_manager_contact_v3 VARCHAR(255);
UPDATE projects SET client_manager_contact_v3 = 'manager@acme.com';

ALTER TABLE projects ADD COLUMN IF NOT EXISTS migration_status_v3 VARCHAR(20);
UPDATE projects SET migration_status_v3 = 'completed';

ALTER TABLE projects ADD COLUMN IF NOT EXISTS storage_bucket_name_v3 VARCHAR(255);
UPDATE projects SET storage_bucket_name_v3 = 'project-bucket-123';

ALTER TABLE projects ADD COLUMN IF NOT EXISTS cloud_provider_account_id_v3 VARCHAR(50);
UPDATE projects SET cloud_provider_account_id_v3 = 'ACC-999';

ALTER TABLE projects ADD COLUMN IF NOT EXISTS maintenance_frequency_v3 VARCHAR(20);
UPDATE projects SET maintenance_frequency_v3 = 'monthly';

ALTER TABLE projects ADD COLUMN IF NOT EXISTS integration_enabled_v3 BOOLEAN DEFAULT TRUE;
UPDATE projects SET integration_enabled_v3 = TRUE;

ALTER TABLE projects ADD COLUMN IF NOT EXISTS external_tracking_url_v3 VARCHAR(500);
UPDATE projects SET external_tracking_url_v3 = 'https://tracker.example.com';

ALTER TABLE projects ADD COLUMN IF NOT EXISTS data_classification_level_v3 VARCHAR(20);
UPDATE projects SET data_classification_level_v3 = 'internal';

ALTER TABLE projects ADD COLUMN IF NOT EXISTS is_billing_active_v3 BOOLEAN DEFAULT TRUE;
UPDATE projects SET is_billing_active_v3 = TRUE;

ALTER TABLE projects ADD COLUMN IF NOT EXISTS infrastructure_provider_id_v3 VARCHAR(50);
UPDATE projects SET infrastructure_provider_id_v3 = 'PROVIDER-01';

ALTER TABLE projects ADD COLUMN IF NOT EXISTS client_contract_id_v3 VARCHAR(50);
UPDATE projects SET client_contract_id_v3 = 'CONT-001';

ALTER TABLE projects ADD COLUMN IF NOT EXISTS project_status_id_v3 INTEGER;
UPDATE projects SET project_status_id_v3 = 1;

ALTER TABLE projects ADD COLUMN IF NOT EXISTS storage_encryption_enabled_v3 BOOLEAN DEFAULT TRUE;
UPDATE projects SET storage_encryption_enabled_v3 = TRUE;

ALTER TABLE projects ADD COLUMN IF NOT EXISTS project_lead_email_v3 VARCHAR(255);
UPDATE projects SET project_lead_email_v3 = 'lead@example.com';

ALTER TABLE projects ADD COLUMN IF NOT EXISTS storage_encryption_key_id_v3 VARCHAR(50);
UPDATE projects SET storage_encryption_key_id_v3 = 'KEY-123';

ALTER TABLE projects ADD COLUMN IF NOT EXISTS data_retention_policy_name_v3 VARCHAR(100);
UPDATE projects SET data_retention_policy_name_v3 = 'Policy-7Yr';

ALTER TABLE projects ADD COLUMN IF NOT EXISTS project_priority_code_v3 INTEGER;
UPDATE projects SET project_priority_code_v3 = 1;

ALTER TABLE projects ADD COLUMN IF NOT EXISTS documentation_url_v3 VARCHAR(500);
UPDATE projects SET documentation_url_v3 = 'https://wiki.example.com';

ALTER TABLE projects ADD COLUMN IF NOT EXISTS project_creation_source_v3 VARCHAR(20);
UPDATE projects SET project_creation_source_v3 = 'portal';

ALTER TABLE projects ADD COLUMN IF NOT EXISTS client_id_v3 VARCHAR(50);
UPDATE projects SET client_id_v3 = 'CLI-001';

ALTER TABLE projects ADD COLUMN IF NOT EXISTS is_regulatory_compliant_v3 BOOLEAN DEFAULT TRUE;
UPDATE projects SET is_regulatory_compliant_v3 = TRUE;

ALTER TABLE projects ADD COLUMN IF NOT EXISTS billing_frequency_code_v3 INTEGER;
UPDATE projects SET billing_frequency_code_v3 = 1;

ALTER TABLE projects ADD COLUMN IF NOT EXISTS project_completion_status_code_v3 INTEGER;
UPDATE projects SET project_completion_status_code_v3 = 0;

ALTER TABLE projects ADD COLUMN IF NOT EXISTS storage_encryption_algorithm_v3 VARCHAR(20);
UPDATE projects SET storage_encryption_algorithm_v3 = 'AES256';

ALTER TABLE projects ADD COLUMN IF NOT EXISTS maintenance_status_v3 VARCHAR(20);
UPDATE projects SET maintenance_status_v3 = 'running';

ALTER TABLE projects ADD COLUMN IF NOT EXISTS storage_bucket_region_v3 VARCHAR(50);
UPDATE projects SET storage_bucket_region_v3 = 'us-east-1';

ALTER TABLE projects ADD COLUMN IF NOT EXISTS client_account_manager_v3 VARCHAR(255);
UPDATE projects SET client_account_manager_v3 = 'Account Manager';

ALTER TABLE projects ADD COLUMN IF NOT EXISTS last_audit_id_v3 VARCHAR(50);
UPDATE projects SET last_audit_id_v3 = 'AUD-001';

ALTER TABLE projects ADD COLUMN IF NOT EXISTS deployment_target_id_v3 VARCHAR(50);
UPDATE projects SET deployment_target_id_v3 = 'TGT-001';

ALTER TABLE projects ADD COLUMN IF NOT EXISTS storage_quota_gb_v3 INTEGER;
UPDATE projects SET storage_quota_gb_v3 = 100;

ALTER TABLE projects ADD COLUMN IF NOT EXISTS last_deployment_at_v3 TIMESTAMP WITH TIME ZONE;
UPDATE projects SET last_deployment_at_v3 = CURRENT_TIMESTAMP;

ALTER TABLE projects ADD COLUMN IF NOT EXISTS project_category_code_v3 INTEGER;
UPDATE projects SET project_category_code_v3 = 1;

ALTER TABLE projects ADD COLUMN IF NOT EXISTS storage_encryption_status_v3 VARCHAR(20);
UPDATE projects SET storage_encryption_status_v3 = 'enabled';

ALTER TABLE projects ADD COLUMN IF NOT EXISTS billing_agreement_id_v3 VARCHAR(50);
UPDATE projects SET billing_agreement_id_v3 = 'BILL-001';

ALTER TABLE projects ADD COLUMN IF NOT EXISTS last_regulatory_review_at_v3 TIMESTAMP WITH TIME ZONE;
UPDATE projects SET last_regulatory_review_at_v3 = CURRENT_TIMESTAMP;

ALTER TABLE projects ADD COLUMN IF NOT EXISTS storage_usage_bytes_v3 BIGINT;
UPDATE projects SET storage_usage_bytes_v3 = 0;

ALTER TABLE projects ADD COLUMN IF NOT EXISTS project_status_name_v3 VARCHAR(50);
UPDATE projects SET project_status_name_v3 = 'active';

ALTER TABLE projects ADD COLUMN IF NOT EXISTS data_retention_status_v3 VARCHAR(20);
UPDATE projects SET data_retention_status_v3 = 'active';

ALTER TABLE projects ADD COLUMN IF NOT EXISTS deployment_config_id_v3 VARCHAR(50);
UPDATE projects SET deployment_config_id_v3 = 'CFG-001';

ALTER TABLE projects ADD COLUMN IF NOT EXISTS project_owner_id_v3 VARCHAR(50);
UPDATE projects SET project_owner_id_v3 = 'USR-001';

ALTER TABLE projects ADD COLUMN IF NOT EXISTS infrastructure_deployment_at_v3 TIMESTAMP WITH TIME ZONE;
UPDATE projects SET infrastructure_deployment_at_v3 = CURRENT_TIMESTAMP;

ALTER TABLE projects ADD COLUMN IF NOT EXISTS storage_encryption_provider_v3 VARCHAR(50);
UPDATE projects SET storage_encryption_provider_v3 = 'AWS-KMS';

ALTER TABLE projects ADD COLUMN IF NOT EXISTS last_billing_cycle_at_v3 TIMESTAMP WITH TIME ZONE;
UPDATE projects SET last_billing_cycle_at_v3 = CURRENT_TIMESTAMP;

ALTER TABLE projects ADD COLUMN IF NOT EXISTS project_billing_status_v3 VARCHAR(20);
UPDATE projects SET project_billing_status_v3 = 'active';

ALTER TABLE projects ADD COLUMN IF NOT EXISTS infrastructure_region_id_v3 VARCHAR(50);
UPDATE projects SET infrastructure_region_id_v3 = 'REG-001';

ALTER TABLE projects ADD COLUMN IF NOT EXISTS compliance_status_v3 VARCHAR(20);
UPDATE projects SET compliance_status_v3 = 'compliant';

ALTER TABLE projects ADD COLUMN IF NOT EXISTS last_storage_audit_at_v3 TIMESTAMP WITH TIME ZONE;
UPDATE projects SET last_storage_audit_at_v3 = CURRENT_TIMESTAMP;

ALTER TABLE projects ADD COLUMN IF NOT EXISTS deployment_frequency_v3 VARCHAR(20);
UPDATE projects SET deployment_frequency_v3 = 'daily';

ALTER TABLE projects ADD COLUMN IF NOT EXISTS is_externally_managed_v3 BOOLEAN DEFAULT FALSE;
UPDATE projects SET is_externally_managed_v3 = FALSE;

ALTER TABLE projects ADD COLUMN IF NOT EXISTS project_notes_long_v3 TEXT;
UPDATE projects SET project_notes_long_v3 = 'Review on monthly basis';

ALTER TABLE projects ADD COLUMN IF NOT EXISTS is_confidential_v3 BOOLEAN DEFAULT FALSE;
UPDATE projects SET is_confidential_v3 = FALSE;

ALTER TABLE projects ADD COLUMN IF NOT EXISTS budget_manager_id_v3 INTEGER;
UPDATE projects SET budget_manager_id_v3 = 1;

ALTER TABLE projects ADD COLUMN IF NOT EXISTS compliance_score_final_v3 INTEGER;
UPDATE projects SET compliance_score_final_v3 = 100;

ALTER TABLE projects ADD COLUMN IF NOT EXISTS project_visibility_mode_final_v3 VARCHAR(20);
UPDATE projects SET project_visibility_mode_final_v3 = 'team';

ALTER TABLE projects ADD COLUMN IF NOT EXISTS is_paused_final_v3 BOOLEAN DEFAULT FALSE;
UPDATE projects SET is_paused_final_v3 = FALSE;

ALTER TABLE projects ADD COLUMN IF NOT EXISTS reporting_currency_final_v3 VARCHAR(5);
UPDATE projects SET reporting_currency_final_v3 = 'USD';

ALTER TABLE projects ADD COLUMN IF NOT EXISTS cloud_region_final_v3 VARCHAR(50);
UPDATE projects SET cloud_region_final_v3 = 'us-east-1';

ALTER TABLE projects ADD COLUMN IF NOT EXISTS is_whitelisted_final_v3 BOOLEAN DEFAULT TRUE;
UPDATE projects SET is_whitelisted_final_v3 = TRUE;

ALTER TABLE projects ADD COLUMN IF NOT EXISTS storage_provider_final_v3 VARCHAR(50);
UPDATE projects SET storage_provider_final_v3 = 'S3';

ALTER TABLE projects ADD COLUMN IF NOT EXISTS auto_archive_enabled_final_v3 BOOLEAN DEFAULT FALSE;
UPDATE projects SET auto_archive_enabled_final_v3 = FALSE;

ALTER TABLE projects ADD COLUMN IF NOT EXISTS deployment_status_final_v3 VARCHAR(20);
UPDATE projects SET deployment_status_final_v3 = 'stable';

ALTER TABLE projects ADD COLUMN IF NOT EXISTS owner_group_id_final_v3 INTEGER;
UPDATE projects SET owner_group_id_final_v3 = 1;

ALTER TABLE projects ADD COLUMN IF NOT EXISTS is_template_project_final_v3 BOOLEAN DEFAULT FALSE;
UPDATE projects SET is_template_project_final_v3 = FALSE;

ALTER TABLE projects ADD COLUMN IF NOT EXISTS cost_projection_numeric_final_v3 NUMERIC(15,2);
UPDATE projects SET cost_projection_numeric_final_v3 = 1000.00;

ALTER TABLE projects ADD COLUMN IF NOT EXISTS last_data_migration_id_final_v3 VARCHAR(50);
UPDATE projects SET last_data_migration_id_final_v3 = 'MIG-001';

ALTER TABLE projects ADD COLUMN IF NOT EXISTS client_manager_contact_final_v3 VARCHAR(255);
UPDATE projects SET client_manager_contact_final_v3 = 'manager@acme.com';

ALTER TABLE projects ADD COLUMN IF NOT EXISTS migration_status_final_v3 VARCHAR(20);
UPDATE projects SET migration_status_final_v3 = 'completed';

ALTER TABLE projects ADD COLUMN IF NOT EXISTS storage_bucket_name_final_v3 VARCHAR(255);
UPDATE projects SET storage_bucket_name_final_v3 = 'project-bucket-123';

ALTER TABLE projects ADD COLUMN IF NOT EXISTS cloud_provider_account_id_final_v3 VARCHAR(50);
UPDATE projects SET cloud_provider_account_id_final_v3 = 'ACC-999';

ALTER TABLE projects ADD COLUMN IF NOT EXISTS maintenance_frequency_final_v3 VARCHAR(20);
UPDATE projects SET maintenance_frequency_final_v3 = 'monthly';

ALTER TABLE projects ADD COLUMN IF NOT EXISTS integration_enabled_final_v3 BOOLEAN DEFAULT TRUE;
UPDATE projects SET integration_enabled_final_v3 = TRUE;

ALTER TABLE projects ADD COLUMN IF NOT EXISTS external_tracking_url_final_v3 VARCHAR(500);
UPDATE projects SET external_tracking_url_final_v3 = 'https://tracker.example.com';

ALTER TABLE projects ADD COLUMN IF NOT EXISTS data_classification_level_final_v3 VARCHAR(20);
UPDATE projects SET data_classification_level_final_v3 = 'internal';

ALTER TABLE projects ADD COLUMN IF NOT EXISTS is_billing_active_final_v3 BOOLEAN DEFAULT TRUE;
UPDATE projects SET is_billing_active_final_v3 = TRUE;

ALTER TABLE projects ADD COLUMN IF NOT EXISTS infrastructure_provider_id_final_v3 VARCHAR(50);
UPDATE projects SET infrastructure_provider_id_final_v3 = 'PROVIDER-01';

ALTER TABLE projects ADD COLUMN IF NOT EXISTS client_contract_id_final_v3 VARCHAR(50);
UPDATE projects SET client_contract_id_final_v3 = 'CONT-001';

ALTER TABLE projects ADD COLUMN IF NOT EXISTS project_status_id_final_v3 INTEGER;
UPDATE projects SET project_status_id_final_v3 = 1;

ALTER TABLE projects ADD COLUMN IF NOT EXISTS storage_encryption_enabled_final_v3 BOOLEAN DEFAULT TRUE;
UPDATE projects SET storage_encryption_enabled_final_v3 = TRUE;

ALTER TABLE projects ADD COLUMN IF NOT EXISTS project_lead_email_final_v3 VARCHAR(255);
UPDATE projects SET project_lead_email_final_v3 = 'lead@example.com';

ALTER TABLE projects ADD COLUMN IF NOT EXISTS storage_encryption_key_id_final_v3 VARCHAR(50);
UPDATE projects SET storage_encryption_key_id_final_v3 = 'KEY-123';

ALTER TABLE projects ADD COLUMN IF NOT EXISTS data_retention_policy_name_final_v3 VARCHAR(100);
UPDATE projects SET data_retention_policy_name_final_v3 = 'Policy-7Yr';

ALTER TABLE projects ADD COLUMN IF NOT EXISTS project_priority_code_final_v3 INTEGER;
UPDATE projects SET project_priority_code_final_v3 = 1;

ALTER TABLE projects ADD COLUMN IF NOT EXISTS documentation_url_final_v3 VARCHAR(500);
UPDATE projects SET documentation_url_final_v3 = 'https://wiki.example.com';

ALTER TABLE projects ADD COLUMN IF NOT EXISTS project_creation_source_final_v3 VARCHAR(20);
UPDATE projects SET project_creation_source_final_v3 = 'portal';

ALTER TABLE projects ADD COLUMN IF NOT EXISTS client_id_final_v3 VARCHAR(50);
UPDATE projects SET client_id_final_v3 = 'CLI-001';

ALTER TABLE projects ADD COLUMN IF NOT EXISTS is_regulatory_compliant_final_v3 BOOLEAN DEFAULT TRUE;
UPDATE projects SET is_regulatory_compliant_final_v3 = TRUE;

ALTER TABLE projects ADD COLUMN IF NOT EXISTS billing_frequency_code_final_v3 INTEGER;
UPDATE projects SET billing_frequency_code_final_v3 = 1;

ALTER TABLE projects ADD COLUMN IF NOT EXISTS project_completion_status_code_final_v3 INTEGER;
UPDATE projects SET project_completion_status_code_final_v3 = 0;

ALTER TABLE projects ADD COLUMN IF NOT EXISTS storage_encryption_algorithm_final_v3 VARCHAR(20);
UPDATE projects SET storage_encryption_algorithm_final_v3 = 'AES256';

ALTER TABLE projects ADD COLUMN IF NOT EXISTS maintenance_status_final_v3 VARCHAR(20);
UPDATE projects SET maintenance_status_final_v3 = 'running';

ALTER TABLE projects ADD COLUMN IF NOT EXISTS storage_bucket_region_final_v3 VARCHAR(50);
UPDATE projects SET storage_bucket_region_final_v3 = 'us-east-1';

ALTER TABLE projects ADD COLUMN IF NOT EXISTS client_account_manager_final_v3 VARCHAR(255);
UPDATE projects SET client_account_manager_final_v3 = 'Account Manager';

ALTER TABLE projects ADD COLUMN IF NOT EXISTS last_audit_id_final_v3 VARCHAR(50);
UPDATE projects SET last_audit_id_final_v3 = 'AUD-001';

ALTER TABLE projects ADD COLUMN IF NOT EXISTS deployment_target_id_final_v3 VARCHAR(50);
UPDATE projects SET deployment_target_id_final_v3 = 'TGT-001';

ALTER TABLE projects ADD COLUMN IF NOT EXISTS storage_quota_gb_final_v3 INTEGER;
UPDATE projects SET storage_quota_gb_final_v3 = 100;

ALTER TABLE projects ADD COLUMN IF NOT EXISTS last_deployment_at_final_v3 TIMESTAMP WITH TIME ZONE;
UPDATE projects SET last_deployment_at_final_v3 = CURRENT_TIMESTAMP;

ALTER TABLE projects ADD COLUMN IF NOT EXISTS project_category_code_final_v3 INTEGER;
UPDATE projects SET project_category_code_final_v3 = 1;

ALTER TABLE projects ADD COLUMN IF NOT EXISTS storage_encryption_status_final_v3 VARCHAR(20);
UPDATE projects SET storage_encryption_status_final_v3 = 'enabled';

ALTER TABLE projects ADD COLUMN IF NOT EXISTS billing_agreement_id_final_v3 VARCHAR(50);
UPDATE projects SET billing_agreement_id_final_v3 = 'BILL-001';

ALTER TABLE projects ADD COLUMN IF NOT EXISTS last_regulatory_review_at_final_v3 TIMESTAMP WITH TIME ZONE;
UPDATE projects SET last_regulatory_review_at_final_v3 = CURRENT_TIMESTAMP;

ALTER TABLE projects ADD COLUMN IF NOT EXISTS storage_usage_bytes_final_v3 BIGINT;
UPDATE projects SET storage_usage_bytes_final_v3 = 0;

ALTER TABLE projects ADD COLUMN IF NOT EXISTS project_status_name_final_v3 VARCHAR(50);
UPDATE projects SET project_status_name_final_v3 = 'active';

ALTER TABLE projects ADD COLUMN IF NOT EXISTS data_retention_status_final_v3 VARCHAR(20);
UPDATE projects SET data_retention_status_final_v3 = 'active';

ALTER TABLE projects ADD COLUMN IF NOT EXISTS deployment_config_id_final_v3 VARCHAR(50);
UPDATE projects SET deployment_config_id_final_v3 = 'CFG-001';

ALTER TABLE projects ADD COLUMN IF NOT EXISTS project_owner_id_final_v3 VARCHAR(50);
UPDATE projects SET project_owner_id_final_v3 = 'USR-001';

ALTER TABLE projects ADD COLUMN IF NOT EXISTS infrastructure_deployment_at_final_v3 TIMESTAMP WITH TIME ZONE;
UPDATE projects SET infrastructure_deployment_at_final_v3 = CURRENT_TIMESTAMP;

ALTER TABLE projects ADD COLUMN IF NOT EXISTS storage_encryption_provider_final_v3 VARCHAR(50);
UPDATE projects SET storage_encryption_provider_final_v3 = 'AWS-KMS';

ALTER TABLE projects ADD COLUMN IF NOT EXISTS last_billing_cycle_at_final_v3 TIMESTAMP WITH TIME ZONE;
UPDATE projects SET last_billing_cycle_at_final_v3 = CURRENT_TIMESTAMP;

ALTER TABLE projects ADD COLUMN IF NOT EXISTS project_billing_status_final_v3 VARCHAR(20);
UPDATE projects SET project_billing_status_final_v3 = 'active';

ALTER TABLE projects ADD COLUMN IF NOT EXISTS infrastructure_region_id_final_v3 VARCHAR(50);
UPDATE projects SET infrastructure_region_id_final_v3 = 'REG-001';

ALTER TABLE projects ADD COLUMN IF NOT EXISTS compliance_status_final_v3 VARCHAR(20);
UPDATE projects SET compliance_status_final_v3 = 'compliant';

ALTER TABLE projects ADD COLUMN IF NOT EXISTS last_storage_audit_at_final_v3 TIMESTAMP WITH TIME ZONE;
UPDATE projects SET last_storage_audit_at_final_v3 = CURRENT_TIMESTAMP;

ALTER TABLE projects ADD COLUMN IF NOT EXISTS deployment_frequency_final_v3 VARCHAR(20);
UPDATE projects SET deployment_frequency_final_v3 = 'daily';

ALTER TABLE projects ADD COLUMN IF NOT EXISTS is_externally_managed_final_v3 BOOLEAN DEFAULT FALSE;
UPDATE projects SET is_externally_managed_final_v3 = FALSE;

ALTER TABLE projects ADD COLUMN IF NOT EXISTS project_notes_long_final_v3 TEXT;
UPDATE projects SET project_notes_long_final_v3 = 'Review on monthly basis';

ALTER TABLE projects ADD COLUMN IF NOT EXISTS is_confidential_final_v3 BOOLEAN DEFAULT FALSE;
UPDATE projects SET is_confidential_final_v3 = FALSE;

ALTER TABLE projects ADD COLUMN IF NOT EXISTS budget_manager_id_final_v3 INTEGER;
UPDATE projects SET budget_manager_id_final_v3 = 1;