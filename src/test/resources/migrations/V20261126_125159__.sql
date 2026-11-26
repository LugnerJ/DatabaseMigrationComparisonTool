DROP TABLE IF EXISTS "application_logs";
DROP TABLE IF EXISTS "user_profiles";
DROP TABLE IF EXISTS "system_configurations";
DROP TABLE IF EXISTS "audit_trail";
DROP TABLE IF EXISTS "data_imports";
DROP TABLE IF EXISTS "notification_queue";
DROP TABLE IF EXISTS "access_tokens";
DROP TABLE IF EXISTS "resource_metadata";
DROP TABLE IF EXISTS "performance_metrics";
DROP TABLE IF EXISTS "error_reports";
DROP TABLE IF EXISTS "category_mappings";
DROP TABLE IF EXISTS "session_store";
DROP TABLE IF EXISTS "feature_flags";
DROP ROLE IF EXISTS "service_worker_user";
DROP ROLE IF EXISTS "data_analyst_user";
CREATE TABLE "system_configurations" (
    "config_id" SERIAL PRIMARY KEY,
    "config_key" VARCHAR(255) NOT NULL,
    "config_value" TEXT,
    "is_active" BOOLEAN DEFAULT TRUE,
    "created_at" TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    "updated_at" TIMESTAMP WITH TIME ZONE
);
CREATE TABLE "user_profiles" (
    "user_id" SERIAL PRIMARY KEY,
    "username" VARCHAR(100) UNIQUE NOT NULL,
    "email" VARCHAR(255) UNIQUE NOT NULL,
    "bio" TEXT,
    "last_login" TIMESTAMP WITH TIME ZONE,
    "is_verified" BOOLEAN DEFAULT FALSE
);
CREATE TABLE "application_logs" (
    "log_id" BIGSERIAL PRIMARY KEY,
    "log_level" VARCHAR(20),
    "message" TEXT,
    "source" VARCHAR(100),
    "occurred_at" TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE "audit_trail" (
    "audit_id" BIGSERIAL PRIMARY KEY,
    "table_name" VARCHAR(100),
    "action" VARCHAR(50),
    "changed_by" INTEGER REFERENCES "user_profiles"("user_id"),
    "timestamp" TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE "data_imports" (
    "import_id" SERIAL PRIMARY KEY,
    "file_name" VARCHAR(255),
    "status" VARCHAR(50),
    "imported_by" INTEGER,
    "record_count" INTEGER DEFAULT 0
);
CREATE TABLE "notification_queue" (
    "queue_id" BIGSERIAL PRIMARY KEY,
    "user_id" INTEGER REFERENCES "user_profiles"("user_id"),
    "template_name" VARCHAR(100),
    "priority" INTEGER DEFAULT 1,
    "send_after" TIMESTAMP WITH TIME ZONE
);
CREATE TABLE "access_tokens" (
    "token_id" SERIAL PRIMARY KEY,
    "user_id" INTEGER REFERENCES "user_profiles"("user_id"),
    "token_hash" VARCHAR(512),
    "expires_at" TIMESTAMP WITH TIME ZONE
);
CREATE TABLE "resource_metadata" (
    "metadata_id" SERIAL PRIMARY KEY,
    "resource_type" VARCHAR(50),
    "attributes" TEXT
);
CREATE TABLE "performance_metrics" (
    "metric_id" BIGSERIAL PRIMARY KEY,
    "operation_name" VARCHAR(255),
    "duration_ms" INTEGER,
    "recorded_at" TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE "error_reports" (
    "error_id" BIGSERIAL PRIMARY KEY,
    "error_code" INTEGER,
    "stack_trace" TEXT,
    "reported_by" INTEGER
);
CREATE TABLE "category_mappings" (
    "mapping_id" SERIAL PRIMARY KEY,
    "source_category" VARCHAR(100),
    "target_category" VARCHAR(100),
    "weight" NUMERIC(5, 2)
);
CREATE TABLE "session_store" (
    "session_key" VARCHAR(255) PRIMARY KEY,
    "session_data" TEXT,
    "expires_at" TIMESTAMP WITH TIME ZONE
);
CREATE TABLE "feature_flags" (
    "flag_id" SERIAL PRIMARY KEY,
    "flag_name" VARCHAR(100) UNIQUE,
    "enabled" BOOLEAN DEFAULT FALSE
);
CREATE ROLE "service_worker_user" WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE "data_analyst_user" WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON "application_logs" TO "service_worker_user";
GRANT SELECT, INSERT, UPDATE ON "notification_queue" TO "service_worker_user";
GRANT SELECT, INSERT, UPDATE ON "performance_metrics" TO "service_worker_user";
GRANT SELECT ON "user_profiles" TO "data_analyst_user";
GRANT SELECT ON "audit_trail" TO "data_analyst_user";
GRANT SELECT ON "data_imports" TO "data_analyst_user";
GRANT SELECT ON "performance_metrics" TO "data_analyst_user";
ALTER TABLE "user_profiles" ADD COLUMN "theme_preference" VARCHAR(50) DEFAULT 'dark';
ALTER TABLE "system_configurations" ADD COLUMN "environment" VARCHAR(20) DEFAULT 'production';
ALTER TABLE "data_imports" ADD COLUMN "error_log" TEXT;
ALTER TABLE "resource_metadata" ADD COLUMN "is_public" BOOLEAN DEFAULT TRUE;
ALTER TABLE "application_logs" ADD COLUMN "ip_address" VARCHAR(45);
ALTER TABLE "audit_trail" ADD COLUMN "before_state" TEXT;
ALTER TABLE "audit_trail" ADD COLUMN "after_state" TEXT;
ALTER TABLE "error_reports" ADD COLUMN "is_resolved" BOOLEAN DEFAULT FALSE;
ALTER TABLE "category_mappings" ADD COLUMN "description" TEXT;
ALTER TABLE "session_store" ADD COLUMN "user_agent" TEXT;
ALTER TABLE "feature_flags" ADD COLUMN "environment_scope" VARCHAR(20);
ALTER TABLE "notification_queue" ADD COLUMN "retry_count" INTEGER DEFAULT 0;
ALTER TABLE "access_tokens" ADD COLUMN "device_id" VARCHAR(255);
ALTER TABLE "performance_metrics" ADD COLUMN "cpu_usage" NUMERIC(5, 2);
ALTER TABLE "performance_metrics" ADD COLUMN "memory_usage" NUMERIC(5, 2);
ALTER TABLE "system_configurations" ADD COLUMN "version" VARCHAR(10);
ALTER TABLE "user_profiles" ADD COLUMN "last_password_change" TIMESTAMP WITH TIME ZONE;
ALTER TABLE "data_imports" ADD COLUMN "processed_at" TIMESTAMP WITH TIME ZONE;
ALTER TABLE "resource_metadata" ADD COLUMN "owner_id" INTEGER;
ALTER TABLE "application_logs" ADD COLUMN "request_id" VARCHAR(100);
ALTER TABLE "audit_trail" ADD COLUMN "request_context" TEXT;
ALTER TABLE "error_reports" ADD COLUMN "severity" VARCHAR(20);
ALTER TABLE "category_mappings" ADD COLUMN "created_by" VARCHAR(50);
ALTER TABLE "session_store" ADD COLUMN "created_at" TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE "feature_flags" ADD COLUMN "created_at" TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE "notification_queue" ADD COLUMN "last_attempt" TIMESTAMP WITH TIME ZONE;
ALTER TABLE "access_tokens" ADD COLUMN "is_revoked" BOOLEAN DEFAULT FALSE;
ALTER TABLE "performance_metrics" ADD COLUMN "host_name" VARCHAR(255);
ALTER TABLE "system_configurations" ADD COLUMN "updated_by" VARCHAR(50);
ALTER TABLE "user_profiles" ADD COLUMN "mfa_enabled" BOOLEAN DEFAULT FALSE;
ALTER TABLE "data_imports" ADD COLUMN "source_system" VARCHAR(50);
ALTER TABLE "resource_metadata" ADD COLUMN "tags" TEXT;
ALTER TABLE "application_logs" ADD COLUMN "user_id" INTEGER;
ALTER TABLE "audit_trail" ADD COLUMN "transaction_id" VARCHAR(100);
ALTER TABLE "error_reports" ADD COLUMN "component" VARCHAR(100);
ALTER TABLE "category_mappings" ADD COLUMN "is_active" BOOLEAN DEFAULT TRUE;
ALTER TABLE "session_store" ADD COLUMN "is_persistent" BOOLEAN DEFAULT FALSE;
ALTER TABLE "feature_flags" ADD COLUMN "updated_at" TIMESTAMP WITH TIME ZONE;
ALTER TABLE "notification_queue" ADD COLUMN "status" VARCHAR(20);
ALTER TABLE "access_tokens" ADD COLUMN "token_type" VARCHAR(20);
ALTER TABLE "performance_metrics" ADD COLUMN "database_query_time" INTEGER;
ALTER TABLE "system_configurations" ADD COLUMN "min_value" NUMERIC(10, 2);
ALTER TABLE "user_profiles" ADD COLUMN "account_locked" BOOLEAN DEFAULT FALSE;
ALTER TABLE "data_imports" ADD COLUMN "file_size" INTEGER;
ALTER TABLE "resource_metadata" ADD COLUMN "storage_path" TEXT;
ALTER TABLE "application_logs" ADD COLUMN "browser" VARCHAR(255);
ALTER TABLE "audit_trail" ADD COLUMN "endpoint" VARCHAR(255);
ALTER TABLE "error_reports" ADD COLUMN "fix_version" VARCHAR(20);
ALTER TABLE "category_mappings" ADD COLUMN "validation_rules" TEXT;
ALTER TABLE "session_store" ADD COLUMN "last_accessed" TIMESTAMP WITH TIME ZONE;
ALTER TABLE "feature_flags" ADD COLUMN "description" TEXT;
ALTER TABLE "notification_queue" ADD COLUMN "email_subject" VARCHAR(255);
ALTER TABLE "access_tokens" ADD COLUMN "issued_at" TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE "performance_metrics" ADD COLUMN "active_threads" INTEGER;
ALTER TABLE "system_configurations" ADD COLUMN "max_value" NUMERIC(10, 2);
ALTER TABLE "user_profiles" ADD COLUMN "failed_login_attempts" INTEGER DEFAULT 0;
ALTER TABLE "data_imports" ADD COLUMN "batch_id" VARCHAR(50);
ALTER TABLE "resource_metadata" ADD COLUMN "mime_type" VARCHAR(100);
ALTER TABLE "application_logs" ADD COLUMN "os_type" VARCHAR(50);
ALTER TABLE "audit_trail" ADD COLUMN "ip_address" VARCHAR(45);
ALTER TABLE "error_reports" ADD COLUMN "assigned_to" VARCHAR(100);
ALTER TABLE "category_mappings" ADD COLUMN "rule_set" TEXT;
ALTER TABLE "session_store" ADD COLUMN "ip_address" VARCHAR(45);
ALTER TABLE "feature_flags" ADD COLUMN "rollout_percentage" INTEGER DEFAULT 100;
ALTER TABLE "notification_queue" ADD COLUMN "recipient" VARCHAR(255);
ALTER TABLE "access_tokens" ADD COLUMN "refresh_token_hash" VARCHAR(512);
ALTER TABLE "performance_metrics" ADD COLUMN "gc_count" INTEGER;
ALTER TABLE "system_configurations" ADD COLUMN "default_unit" VARCHAR(20);
ALTER TABLE "user_profiles" ADD COLUMN "password_reset_token" VARCHAR(255);
ALTER TABLE "data_imports" ADD COLUMN "data_format" VARCHAR(20);
ALTER TABLE "resource_metadata" ADD COLUMN "file_checksum" VARCHAR(128);
ALTER TABLE "application_logs" ADD COLUMN "device_model" VARCHAR(100);
ALTER TABLE "audit_trail" ADD COLUMN "request_url" TEXT;
ALTER TABLE "error_reports" ADD COLUMN "priority" INTEGER DEFAULT 0;
ALTER TABLE "category_mappings" ADD COLUMN "is_manual" BOOLEAN DEFAULT FALSE;
ALTER TABLE "session_store" ADD COLUMN "platform" VARCHAR(50);
ALTER TABLE "feature_flags" ADD COLUMN "owner_team" VARCHAR(100);
ALTER TABLE "notification_queue" ADD COLUMN "body_template" TEXT;
ALTER TABLE "access_tokens" ADD COLUMN "token_scope" VARCHAR(255);
ALTER TABLE "performance_metrics" ADD COLUMN "error_count" INTEGER DEFAULT 0;
ALTER TABLE "system_configurations" ADD COLUMN "category" VARCHAR(50);
ALTER TABLE "user_profiles" ADD COLUMN "timezone" VARCHAR(50);
ALTER TABLE "data_imports" ADD COLUMN "row_limit" INTEGER;
ALTER TABLE "resource_metadata" ADD COLUMN "is_archived" BOOLEAN DEFAULT FALSE;
ALTER TABLE "application_logs" ADD COLUMN "browser_version" VARCHAR(50);
ALTER TABLE "audit_trail" ADD COLUMN "session_id" VARCHAR(255);
ALTER TABLE "error_reports" ADD COLUMN "reported_date" TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE "category_mappings" ADD COLUMN "updated_at" TIMESTAMP WITH TIME ZONE;
ALTER TABLE "session_store" ADD COLUMN "device_os" VARCHAR(100);
ALTER TABLE "feature_flags" ADD COLUMN "is_locked" BOOLEAN DEFAULT FALSE;
ALTER TABLE "notification_queue" ADD COLUMN "created_at" TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE "access_tokens" ADD COLUMN "last_used_at" TIMESTAMP WITH TIME ZONE;
ALTER TABLE "performance_metrics" ADD COLUMN "memory_limit" INTEGER;
ALTER TABLE "system_configurations" ADD COLUMN "description" TEXT;
ALTER TABLE "user_profiles" ADD COLUMN "last_updated" TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE "data_imports" ADD COLUMN "created_at" TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE "resource_metadata" ADD COLUMN "created_at" TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE "application_logs" ADD COLUMN "session_id" VARCHAR(255);
ALTER TABLE "audit_trail" ADD COLUMN "user_agent" TEXT;
ALTER TABLE "error_reports" ADD COLUMN "resolved_at" TIMESTAMP WITH TIME ZONE;
ALTER TABLE "category_mappings" ADD COLUMN "created_at" TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE "session_store" ADD COLUMN "browser_info" TEXT;
ALTER TABLE "feature_flags" ADD COLUMN "test_group" VARCHAR(50);
ALTER TABLE "notification_queue" ADD COLUMN "processed_at" TIMESTAMP WITH TIME ZONE;
ALTER TABLE "access_tokens" ADD COLUMN "created_at" TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE "performance_metrics" ADD COLUMN "cpu_limit" INTEGER;
ALTER TABLE "system_configurations" ADD COLUMN "is_visible" BOOLEAN DEFAULT TRUE;
ALTER TABLE "user_profiles" ADD COLUMN "preferred_language" VARCHAR(10);
ALTER TABLE "data_imports" ADD COLUMN "updated_at" TIMESTAMP WITH TIME ZONE;
ALTER TABLE "resource_metadata" ADD COLUMN "updated_at" TIMESTAMP WITH TIME ZONE;
ALTER TABLE "application_logs" ADD COLUMN "is_error" BOOLEAN DEFAULT FALSE;
ALTER TABLE "audit_trail" ADD COLUMN "server_id" VARCHAR(50);
ALTER TABLE "error_reports" ADD COLUMN "is_critical" BOOLEAN DEFAULT FALSE;
ALTER TABLE "category_mappings" ADD COLUMN "priority_order" INTEGER DEFAULT 0;
ALTER TABLE "session_store" ADD COLUMN "version" INTEGER DEFAULT 1;
ALTER TABLE "feature_flags" ADD COLUMN "is_permanent" BOOLEAN DEFAULT FALSE;
ALTER TABLE "notification_queue" ADD COLUMN "error_log" TEXT;
ALTER TABLE "access_tokens" ADD COLUMN "expires_in" INTEGER;
ALTER TABLE "performance_metrics" ADD COLUMN "is_anomaly" BOOLEAN DEFAULT FALSE;
ALTER TABLE "system_configurations" ADD COLUMN "cache_ttl" INTEGER DEFAULT 3600;
ALTER TABLE "user_profiles" ADD COLUMN "is_active" BOOLEAN DEFAULT TRUE;
ALTER TABLE "data_imports" ADD COLUMN "is_complete" BOOLEAN DEFAULT FALSE;
ALTER TABLE "resource_metadata" ADD COLUMN "access_level" INTEGER DEFAULT 0;
ALTER TABLE "application_logs" ADD COLUMN "event_type" VARCHAR(50);
ALTER TABLE "audit_trail" ADD COLUMN "process_id" INTEGER;
ALTER TABLE "error_reports" ADD COLUMN "notes" TEXT;
ALTER TABLE "category_mappings" ADD COLUMN "version" INTEGER DEFAULT 1;
ALTER TABLE "session_store" ADD COLUMN "is_admin" BOOLEAN DEFAULT FALSE;
ALTER TABLE "feature_flags" ADD COLUMN "rule_config" TEXT;
ALTER TABLE "notification_queue" ADD COLUMN "attempts" INTEGER DEFAULT 0;
ALTER TABLE "access_tokens" ADD COLUMN "app_name" VARCHAR(100);
ALTER TABLE "performance_metrics" ADD COLUMN "cpu_cores" INTEGER;
ALTER TABLE "system_configurations" ADD COLUMN "owner_group" VARCHAR(100);
ALTER TABLE "user_profiles" ADD COLUMN "registration_date" TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE "data_imports" ADD COLUMN "import_type" VARCHAR(50);
ALTER TABLE "resource_metadata" ADD COLUMN "is_encrypted" BOOLEAN DEFAULT FALSE;
ALTER TABLE "application_logs" ADD COLUMN "severity_level" INTEGER DEFAULT 0;
ALTER TABLE "audit_trail" ADD COLUMN "action_details" TEXT;
ALTER TABLE "error_reports" ADD COLUMN "is_duplicate" BOOLEAN DEFAULT FALSE;
ALTER TABLE "category_mappings" ADD COLUMN "is_deprecated" BOOLEAN DEFAULT FALSE;
ALTER TABLE "session_store" ADD COLUMN "is_locked" BOOLEAN DEFAULT FALSE;
ALTER TABLE "feature_flags" ADD COLUMN "is_alpha" BOOLEAN DEFAULT FALSE;
ALTER TABLE "notification_queue" ADD COLUMN "is_sent" BOOLEAN DEFAULT FALSE;
ALTER TABLE "access_tokens" ADD COLUMN "is_active" BOOLEAN DEFAULT TRUE;
ALTER TABLE "performance_metrics" ADD COLUMN "threads_count" INTEGER;
ALTER TABLE "system_configurations" ADD COLUMN "config_schema" TEXT;
ALTER TABLE "user_profiles" ADD COLUMN "department" VARCHAR(100);
ALTER TABLE "data_imports" ADD COLUMN "user_id" INTEGER;
ALTER TABLE "resource_metadata" ADD COLUMN "license_info" TEXT;
ALTER TABLE "application_logs" ADD COLUMN "is_archived" BOOLEAN DEFAULT FALSE;
ALTER TABLE "audit_trail" ADD COLUMN "is_system_generated" BOOLEAN DEFAULT TRUE;
ALTER TABLE "error_reports" ADD COLUMN "environment" VARCHAR(20);
ALTER TABLE "category_mappings" ADD COLUMN "data_source" VARCHAR(100);
ALTER TABLE "session_store" ADD COLUMN "last_heartbeat" TIMESTAMP WITH TIME ZONE;
ALTER TABLE "feature_flags" ADD COLUMN "is_beta" BOOLEAN DEFAULT FALSE;
ALTER TABLE "notification_queue" ADD COLUMN "retry_limit" INTEGER DEFAULT 3;
ALTER TABLE "access_tokens" ADD COLUMN "permission_level" INTEGER DEFAULT 1;
ALTER TABLE "performance_metrics" ADD COLUMN "idle_time" INTEGER;
ALTER TABLE "system_configurations" ADD COLUMN "is_sensitive" BOOLEAN DEFAULT FALSE;
ALTER TABLE "user_profiles" ADD COLUMN "manager_id" INTEGER;
ALTER TABLE "data_imports" ADD COLUMN "is_deleted" BOOLEAN DEFAULT FALSE;
ALTER TABLE "resource_metadata" ADD COLUMN "is_indexed" BOOLEAN DEFAULT TRUE;
ALTER TABLE "application_logs" ADD COLUMN "is_debug" BOOLEAN DEFAULT FALSE;
ALTER TABLE "audit_trail" ADD COLUMN "is_verified" BOOLEAN DEFAULT TRUE;
ALTER TABLE "error_reports" ADD COLUMN "resolution_notes" TEXT;
ALTER TABLE "category_mappings" ADD COLUMN "is_custom" BOOLEAN DEFAULT FALSE;
ALTER TABLE "session_store" ADD COLUMN "device_type" VARCHAR(50);
ALTER TABLE "feature_flags" ADD COLUMN "is_prod_ready" BOOLEAN DEFAULT FALSE;
ALTER TABLE "notification_queue" ADD COLUMN "is_priority" BOOLEAN DEFAULT FALSE;
ALTER TABLE "access_tokens" ADD COLUMN "is_deleted" BOOLEAN DEFAULT FALSE;
ALTER TABLE "performance_metrics" ADD COLUMN "is_active" BOOLEAN DEFAULT TRUE;
ALTER TABLE "system_configurations" ADD COLUMN "is_locked" BOOLEAN DEFAULT FALSE;
ALTER TABLE "user_profiles" ADD COLUMN "is_remote" BOOLEAN DEFAULT TRUE;
ALTER TABLE "data_imports" ADD COLUMN "is_indexed" BOOLEAN DEFAULT TRUE;
ALTER TABLE "resource_metadata" ADD COLUMN "is_deleted" BOOLEAN DEFAULT FALSE;
ALTER TABLE "application_logs" ADD COLUMN "is_public" BOOLEAN DEFAULT FALSE;
ALTER TABLE "audit_trail" ADD COLUMN "is_deleted" BOOLEAN DEFAULT FALSE;
ALTER TABLE "error_reports" ADD COLUMN "is_deleted" BOOLEAN DEFAULT FALSE;
ALTER TABLE "category_mappings" ADD COLUMN "is_deleted" BOOLEAN DEFAULT FALSE;
ALTER TABLE "session_store" ADD COLUMN "is_deleted" BOOLEAN DEFAULT FALSE;
ALTER TABLE "feature_flags" ADD COLUMN "is_deleted" BOOLEAN DEFAULT FALSE;
ALTER TABLE "notification_queue" ADD COLUMN "is_deleted" BOOLEAN DEFAULT FALSE;
ALTER TABLE "access_tokens" ADD COLUMN "last_login" TIMESTAMP WITH TIME ZONE;
ALTER TABLE "performance_metrics" ADD COLUMN "is_deleted" BOOLEAN DEFAULT FALSE;
ALTER TABLE "system_configurations" ADD COLUMN "is_deleted" BOOLEAN DEFAULT FALSE;
ALTER TABLE "user_profiles" ADD COLUMN "is_deleted" BOOLEAN DEFAULT FALSE;
COMMIT;