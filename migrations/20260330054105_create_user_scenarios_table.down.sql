-- Drop user_scenarios table and indexes
DROP INDEX IF EXISTS idx_user_scenarios_persona_deleted;
DROP INDEX IF EXISTS idx_user_scenarios_persona_code;
DROP TABLE IF EXISTS user_scenarios;
