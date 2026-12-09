-- Ummeed Database Initialization
-- Run this on first startup

-- Users table
CREATE TABLE IF NOT EXISTS users (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    phone_hash CHAR(64) NOT NULL UNIQUE, -- SHA-256 hash of phone number
    name VARCHAR(100) NOT NULL,
    password_hash TEXT NOT NULL, -- bcrypt hash
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    last_active TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    trust_level VARCHAR(20) NOT NULL DEFAULT 'unverified' -- unverified, verified, family
);

-- Emergency messages table
CREATE TABLE IF NOT EXISTS messages (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    sender_id UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    content TEXT NOT NULL,
    priority VARCHAR(20) NOT NULL CHECK (priority IN ('medical', 'trapped', 'water_food', 'safe', 'info')),
    status VARCHAR(20) NOT NULL DEFAULT 'pending' CHECK (status IN ('pending', 'relayed', 'delivered', 'failed', 'expired')),
    location_hash TEXT, -- SHA-256 hash of location if provided
    encrypted BOOLEAN NOT NULL DEFAULT TRUE,
    expires_at TIMESTAMPTZ NOT NULL DEFAULT (NOW() + INTERVAL '48 hours'),
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    relay_path JSONB DEFAULT '[]', -- Track relay path
    hmac TEXT -- Message authentication
);

-- Family links table
CREATE TABLE IF NOT EXISTS family_links (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    owner_id UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    member_id UUID REFERENCES users(id) ON DELETE SET NULL,
    member_phone_hash CHAR(64) NOT NULL, -- SHA-256 hash
    status VARCHAR(20) NOT NULL DEFAULT 'pending' CHECK (status IN ('pending', 'accepted', 'revoked')),
    invite_code CHAR(6) NOT NULL, -- 6-character alphanumeric
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    last_notified TIMESTAMPTZ
);

-- SOS statuses table
CREATE TABLE IF NOT EXISTS sos_statuses (
    user_id UUID PRIMARY KEY REFERENCES users(id) ON DELETE CASCADE,
    status VARCHAR(20) NOT NULL DEFAULT 'normal' CHECK (status IN ('normal', 'alert', 'help', 'safe')),
    last_update TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    location_lat DOUBLE PRECISION,
    location_lng DOUBLE PRECISION,
    location_accuracy DOUBLE PRECISION,
    battery_level INTEGER,
    signal_strength VARCHAR(10) CHECK (signal_strength IN ('none', 'poor', 'fair', 'good')),
    active_message_ids UUID[] DEFAULT '{}'
);

-- Peer connections table
CREATE TABLE IF NOT EXISTS peer_connections (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    local_id TEXT NOT NULL,
    remote_id TEXT NOT NULL,
    connection_state INTEGER NOT NULL DEFAULT 0, -- 0=disconnected, 1=connecting, 2=connected, 3=failed
    last_connected TIMESTAMPTZ,
    rtt_ms INTEGER,
    bandwidth_mbps REAL
);

-- Indexes for performance
CREATE INDEX IF NOT EXISTS idx_messages_sender ON messages(sender_id);
CREATE INDEX IF NOT EXISTS idx_messages_status ON messages(status);
CREATE INDEX IF NOT EXISTS idx_messages_priority ON messages(priority);
CREATE INDEX IF NOT EXISTS idx_messages_expires ON messages(expires_at);
CREATE INDEX IF NOT EXISTS idx_messages_timestamp ON messages(created_at DESC);
CREATE INDEX IF NOT EXISTS idx_family_links_owner ON family_links(owner_id);
CREATE INDEX IF NOT EXISTS idx_family_links_member ON family_links(member_phone_hash);
CREATE INDEX IF NOT EXISTS idx_sos_status_user ON sos_statuses(user_id);

-- Row Level Security (RLS) policies
ALTER TABLE users ENABLE ROW LEVEL SECURITY;
ALTER TABLE messages ENABLE ROW LEVEL SECURITY;
ALTER TABLE family_links ENABLE ROW LEVEL SECURITY;
ALTER TABLE sos_statuses ENABLE ROW LEVEL SECURITY;

-- Users can only see their own data
CREATE POLICY user_own_data ON users
    FOR ALL
    USING (auth.uid() = id);

-- Messages - users can only see their own sent messages
CREATE POLICY message_own_data ON messages
    FOR SELECT
    USING (auth.uid() = sender_id);

-- Family links - owner can see their links, members can see their own
CREATE POLICY family_link_owner ON family_links
    FOR ALL
    USING (auth.uid() = owner_id);

CREATE POLICY family_link_member ON family_links
    FOR SELECT
    USING (auth.uid() = member_id);

-- SOS status - user can see/update their own
CREATE POLICY sos_status_own ON sos_statuses
    FOR ALL
    USING (auth.uid() = user_id);

-- Auto-expiry cleanup function
CREATE OR REPLACE FUNCTION cleanup_expired_messages()
RETURNS trigger LANGUAGE plpgsql AS $$
BEGIN
    DELETE FROM messages WHERE expires_at < NOW();
    RETURN NULL;
END;
$$;

-- Create cron job for cleanup (requires pg_cron extension)
-- SELECT cron.schedule('cleanup-expired-messages', '0 * * * *', 'SELECT cleanup_expired_messages();');

-- Grant permissions
GRANT USAGE ON SCHEMA public TO ummeed;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO ummeed;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO ummeed;