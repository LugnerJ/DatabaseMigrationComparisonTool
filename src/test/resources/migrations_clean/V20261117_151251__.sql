DROP TABLE IF EXISTS "application_logs";
DROP TABLE IF EXISTS "user_permissions";
DROP TABLE IF EXISTS "user_profiles";
DROP TABLE IF EXISTS "system_users";
DROP TABLE IF EXISTS "access_tokens";
DROP USER IF EXISTS "web_app_user";
CREATE USER "web_app_user" WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE "system_users" (
    "user_id" SERIAL PRIMARY KEY,
    "username" VARCHAR(255) NOT NULL,
    "email" VARCHAR(255) NOT NULL,
    "is_active" BOOLEAN DEFAULT TRUE,
    "created_at" TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    "last_login" TIMESTAMP,
    "failed_attempts" INTEGER DEFAULT 0,
    "account_locked" BOOLEAN DEFAULT FALSE
);
CREATE TABLE "user_profiles" (
    "profile_id" SERIAL PRIMARY KEY,
    "user_id" INTEGER NOT NULL REFERENCES "system_users"("user_id"),
    "first_name" VARCHAR(100),
    "last_name" VARCHAR(100),
    "bio" TEXT,
    "phone_number" VARCHAR(20),
    "updated_at" TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE "access_tokens" (
    "token_id" SERIAL PRIMARY KEY,
    "user_id" INTEGER NOT NULL REFERENCES "system_users"("user_id"),
    "token_value" VARCHAR(512) NOT NULL,
    "issued_at" TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    "expires_at" TIMESTAMP NOT NULL,
    "revoked" BOOLEAN DEFAULT FALSE
);
CREATE TABLE "user_permissions" (
    "permission_id" SERIAL PRIMARY KEY,
    "user_id" INTEGER NOT NULL REFERENCES "system_users"("user_id"),
    "permission_name" VARCHAR(50) NOT NULL,
    "granted_by" VARCHAR(100),
    "grant_date" TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE "application_logs" (
    "log_id" SERIAL PRIMARY KEY,
    "user_id" INTEGER REFERENCES "system_users"("user_id"),
    "event_type" VARCHAR(50),
    "event_description" TEXT,
    "ip_address" VARCHAR(45),
    "severity_level" INTEGER,
    "log_timestamp" TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
ALTER TABLE "system_users" ADD COLUMN "middle_name" VARCHAR(100);
ALTER TABLE "system_users" ADD COLUMN "birth_date" DATE;
ALTER TABLE "system_users" ADD COLUMN "department" VARCHAR(100);
ALTER TABLE "system_users" ADD COLUMN "office_location" VARCHAR(100);
ALTER TABLE "system_users" ADD COLUMN "job_title" VARCHAR(100);
ALTER TABLE "system_users" ADD COLUMN "manager_id" INTEGER;
ALTER TABLE "system_users" ADD COLUMN "employee_id" VARCHAR(50);
ALTER TABLE "system_users" ADD COLUMN "social_security_number" VARCHAR(20);
ALTER TABLE "system_users" ADD COLUMN "tax_id" VARCHAR(20);
ALTER TABLE "system_users" ADD COLUMN "emergency_contact_name" VARCHAR(100);
ALTER TABLE "system_users" ADD COLUMN "emergency_contact_phone" VARCHAR(20);
ALTER TABLE "user_profiles" ADD COLUMN "profile_image_url" VARCHAR(500);
ALTER TABLE "user_profiles" ADD COLUMN "personal_website" VARCHAR(255);
ALTER TABLE "user_profiles" ADD COLUMN "github_handle" VARCHAR(100);
ALTER TABLE "user_profiles" ADD COLUMN "linkedin_url" VARCHAR(255);
ALTER TABLE "user_profiles" ADD COLUMN "timezone" VARCHAR(50);
ALTER TABLE "user_profiles" ADD COLUMN "preferred_language" VARCHAR(10);
ALTER TABLE "user_profiles" ADD COLUMN "marketing_opt_in" BOOLEAN DEFAULT FALSE;
ALTER TABLE "user_profiles" ADD COLUMN "two_factor_enabled" BOOLEAN DEFAULT FALSE;
ALTER TABLE "user_profiles" ADD COLUMN "recovery_email" VARCHAR(255);
ALTER TABLE "user_profiles" ADD COLUMN "address_street" VARCHAR(255);
ALTER TABLE "user_profiles" ADD COLUMN "address_city" VARCHAR(100);
ALTER TABLE "user_profiles" ADD COLUMN "address_state" VARCHAR(100);
ALTER TABLE "user_profiles" ADD COLUMN "address_zip" VARCHAR(20);
ALTER TABLE "user_profiles" ADD COLUMN "address_country" VARCHAR(100);
ALTER TABLE "access_tokens" ADD COLUMN "device_name" VARCHAR(255);
ALTER TABLE "access_tokens" ADD COLUMN "browser_info" VARCHAR(255);
ALTER TABLE "access_tokens" ADD COLUMN "os_info" VARCHAR(255);
ALTER TABLE "access_tokens" ADD COLUMN "session_id" VARCHAR(255);
ALTER TABLE "access_tokens" ADD COLUMN "last_used_at" TIMESTAMP;
ALTER TABLE "access_tokens" ADD COLUMN "remote_port" INTEGER;
ALTER TABLE "access_tokens" ADD COLUMN "is_trusted_device" BOOLEAN DEFAULT FALSE;
ALTER TABLE "access_tokens" ADD COLUMN "token_version" INTEGER DEFAULT 1;
ALTER TABLE "access_tokens" ADD COLUMN "scope_flags" VARCHAR(255);
ALTER TABLE "access_tokens" ADD COLUMN "app_id" VARCHAR(100);
ALTER TABLE "user_permissions" ADD COLUMN "access_level" INTEGER DEFAULT 1;
ALTER TABLE "user_permissions" ADD COLUMN "is_inherited" BOOLEAN DEFAULT FALSE;
ALTER TABLE "user_permissions" ADD COLUMN "expiration_date" TIMESTAMP;
ALTER TABLE "user_permissions" ADD COLUMN "resource_id" INTEGER;
ALTER TABLE "user_permissions" ADD COLUMN "resource_type" VARCHAR(50);
ALTER TABLE "user_permissions" ADD COLUMN "description" TEXT;
ALTER TABLE "user_permissions" ADD COLUMN "policy_id" INTEGER;
ALTER TABLE "user_permissions" ADD COLUMN "environment" VARCHAR(50);
ALTER TABLE "user_permissions" ADD COLUMN "audit_id" VARCHAR(100);
ALTER TABLE "user_permissions" ADD COLUMN "request_context" VARCHAR(255);
ALTER TABLE "application_logs" ADD COLUMN "process_id" INTEGER;
ALTER TABLE "application_logs" ADD COLUMN "thread_id" INTEGER;
ALTER TABLE "application_logs" ADD COLUMN "module_name" VARCHAR(100);
ALTER TABLE "application_logs" ADD COLUMN "trace_id" VARCHAR(100);
ALTER TABLE "application_logs" ADD COLUMN "span_id" VARCHAR(100);
ALTER TABLE "application_logs" ADD COLUMN "request_id" VARCHAR(100);
ALTER TABLE "application_logs" ADD COLUMN "http_method" VARCHAR(10);
ALTER TABLE "application_logs" ADD COLUMN "http_path" VARCHAR(500);
ALTER TABLE "application_logs" ADD COLUMN "response_status" INTEGER;
ALTER TABLE "application_logs" ADD COLUMN "duration_ms" BIGINT;
GRANT SELECT, INSERT, UPDATE ON "system_users" TO "web_app_user";
GRANT SELECT, INSERT, UPDATE ON "user_profiles" TO "web_app_user";
GRANT SELECT, INSERT, UPDATE ON "access_tokens" TO "web_app_user";
GRANT SELECT, INSERT, UPDATE ON "user_permissions" TO "web_app_user";
GRANT SELECT, INSERT, UPDATE ON "application_logs" TO "web_app_user";
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO "web_app_user"