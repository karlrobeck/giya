-- Create user_scenarios table
CREATE TABLE IF NOT EXISTS user_scenarios (
    code TEXT PRIMARY KEY NOT NULL,
    persona_code TEXT NOT NULL,
    title TEXT NOT NULL,
    flow_description TEXT,
    created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    deleted_at DATETIME,
    UNIQUE(code),
    FOREIGN KEY (persona_code) REFERENCES user_personas(code) ON DELETE CASCADE ON UPDATE CASCADE
);

-- Create indexes for efficient querying
CREATE INDEX idx_user_scenarios_persona_code ON user_scenarios(persona_code) WHERE deleted_at IS NULL;
-- Composite index for filtering scenarios by persona
CREATE INDEX idx_user_scenarios_persona_deleted ON user_scenarios(persona_code, deleted_at);
