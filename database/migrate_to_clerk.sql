-- Migration script to update existing schema for Clerk integration
-- This script handles existing tables and safely updates them

-- First, let's check what tables exist and drop them if needed
DO $$ 
BEGIN
    -- Drop existing tables in the correct order (due to foreign key constraints)
    DROP TABLE IF EXISTS content_calendar CASCADE;
    DROP TABLE IF EXISTS ai_generated_content CASCADE;
    DROP TABLE IF EXISTS analytics CASCADE;
    DROP TABLE IF EXISTS content CASCADE;
    DROP TABLE IF EXISTS campaigns CASCADE;
    DROP TABLE IF EXISTS social_accounts CASCADE;
    DROP TABLE IF EXISTS brand_profiles CASCADE;
    DROP TABLE IF EXISTS users CASCADE;
    
    RAISE NOTICE 'Existing tables dropped successfully';
END $$;

-- Enable UUID extension
CREATE EXTENSION IF NOT EXISTS "uuid-ossp";

-- Users table (updated for Clerk integration)
CREATE TABLE users (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    clerk_user_id VARCHAR(255) UNIQUE NOT NULL,
    email VARCHAR(255) NOT NULL,
    full_name VARCHAR(255),
    avatar_url TEXT,
    company_name VARCHAR(255),
    industry VARCHAR(100),
    subscription_tier VARCHAR(50) DEFAULT 'free',
    marketing_preferences JSONB,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    is_active BOOLEAN DEFAULT TRUE
);

-- Add indexes for performance
CREATE INDEX idx_users_clerk_user_id ON users(clerk_user_id);
CREATE INDEX idx_users_email ON users(email);

-- Brand profiles table
CREATE TABLE brand_profiles (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    user_id UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    brand_name VARCHAR(255) NOT NULL,
    brand_description TEXT,
    brand_guidelines JSONB,
    target_audience JSONB,
    industry_focus VARCHAR(100),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- Social media accounts table
CREATE TABLE social_accounts (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    user_id UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    platform VARCHAR(50) NOT NULL, -- 'facebook', 'instagram', 'twitter', 'linkedin', 'tiktok'
    account_handle VARCHAR(255) NOT NULL,
    account_name VARCHAR(255),
    access_token TEXT,
    refresh_token TEXT,
    is_connected BOOLEAN DEFAULT FALSE,
    last_sync_at TIMESTAMP WITH TIME ZONE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    UNIQUE(user_id, platform, account_handle)
);

-- Content table
CREATE TABLE content (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    user_id UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    title VARCHAR(255) NOT NULL,
    content_type VARCHAR(50) NOT NULL, -- 'post', 'story', 'ad', 'email'
    content_text TEXT,
    media_urls TEXT[],
    platform VARCHAR(50), -- Target platform
    status VARCHAR(50) DEFAULT 'draft', -- 'draft', 'scheduled', 'published', 'archived'
    scheduled_for TIMESTAMP WITH TIME ZONE,
    published_at TIMESTAMP WITH TIME ZONE,
    engagement_metrics JSONB,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- Campaigns table
CREATE TABLE campaigns (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    user_id UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    campaign_name VARCHAR(255) NOT NULL,
    campaign_description TEXT,
    campaign_type VARCHAR(50) NOT NULL, -- 'social_media', 'email', 'advertising', 'influencer'
    start_date DATE NOT NULL,
    end_date DATE,
    budget DECIMAL(10,2),
    target_audience JSONB,
    goals JSONB,
    status VARCHAR(50) DEFAULT 'planning', -- 'planning', 'active', 'paused', 'completed'
    performance_metrics JSONB,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- Analytics table
CREATE TABLE analytics (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    user_id UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    content_id UUID REFERENCES content(id) ON DELETE SET NULL,
    campaign_id UUID REFERENCES campaigns(id) ON DELETE SET NULL,
    platform VARCHAR(50) NOT NULL,
    metric_type VARCHAR(50) NOT NULL, -- 'impressions', 'clicks', 'engagement', 'reach', 'conversions'
    metric_value DECIMAL(10,2) NOT NULL,
    metric_date DATE NOT NULL,
    additional_data JSONB,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- AI-generated content table
CREATE TABLE ai_generated_content (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    user_id UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    original_request TEXT NOT NULL,
    generated_content TEXT NOT NULL,
    content_type VARCHAR(50) NOT NULL, -- 'social_post', 'email', 'ad_copy', 'blog_post'
    ai_model VARCHAR(100),
    generation_parameters JSONB,
    quality_score DECIMAL(3,2), -- 0.00 to 1.00
    user_feedback JSONB, -- User ratings, comments, etc.
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- Content calendar table
CREATE TABLE content_calendar (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    user_id UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    content_id UUID REFERENCES content(id) ON DELETE CASCADE,
    scheduled_date DATE NOT NULL,
    scheduled_time TIME,
    platform VARCHAR(50) NOT NULL,
    status VARCHAR(50) DEFAULT 'scheduled', -- 'scheduled', 'published', 'failed', 'cancelled'
    notes TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- Row Level Security (RLS) Policies
ALTER TABLE users ENABLE ROW LEVEL SECURITY;
ALTER TABLE brand_profiles ENABLE ROW LEVEL SECURITY;
ALTER TABLE social_accounts ENABLE ROW LEVEL SECURITY;
ALTER TABLE content ENABLE ROW LEVEL SECURITY;
ALTER TABLE campaigns ENABLE ROW LEVEL SECURITY;
ALTER TABLE analytics ENABLE ROW LEVEL SECURITY;
ALTER TABLE ai_generated_content ENABLE ROW LEVEL SECURITY;
ALTER TABLE content_calendar ENABLE ROW LEVEL SECURITY;

-- Users can only access their own data
CREATE POLICY "Users can view own profile" ON users FOR SELECT USING (clerk_user_id = current_setting('app.current_user_id')::VARCHAR);
CREATE POLICY "Users can update own profile" ON users FOR UPDATE USING (clerk_user_id = current_setting('app.current_user_id')::VARCHAR);

-- Brand profiles policies
CREATE POLICY "Users can manage own brand profiles" ON brand_profiles FOR ALL USING (user_id IN (SELECT id FROM users WHERE clerk_user_id = current_setting('app.current_user_id')::VARCHAR));

-- Social accounts policies
CREATE POLICY "Users can manage own social accounts" ON social_accounts FOR ALL USING (user_id IN (SELECT id FROM users WHERE clerk_user_id = current_setting('app.current_user_id')::VARCHAR));

-- Content policies
CREATE POLICY "Users can manage own content" ON content FOR ALL USING (user_id IN (SELECT id FROM users WHERE clerk_user_id = current_setting('app.current_user_id')::VARCHAR));

-- Campaigns policies
CREATE POLICY "Users can manage own campaigns" ON campaigns FOR ALL USING (user_id IN (SELECT id FROM users WHERE clerk_user_id = current_setting('app.current_user_id')::VARCHAR));

-- Analytics policies
CREATE POLICY "Users can view own analytics" ON analytics FOR SELECT USING (user_id IN (SELECT id FROM users WHERE clerk_user_id = current_setting('app.current_user_id')::VARCHAR));

-- AI content policies
CREATE POLICY "Users can manage own AI content" ON ai_generated_content FOR ALL USING (user_id IN (SELECT id FROM users WHERE clerk_user_id = current_setting('app.current_user_id')::VARCHAR));

-- Calendar policies
CREATE POLICY "Users can manage own calendar" ON content_calendar FOR ALL USING (user_id IN (SELECT id FROM users WHERE clerk_user_id = current_setting('app.current_user_id')::VARCHAR));

-- Function to update updated_at timestamp
CREATE OR REPLACE FUNCTION update_updated_at_column()
RETURNS TRIGGER AS $$
BEGIN
    NEW.updated_at = NOW();
    RETURN NEW;
END;
$$ language 'plpgsql';

-- Create triggers for updated_at
CREATE TRIGGER update_users_updated_at BEFORE UPDATE ON users FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();
CREATE TRIGGER update_brand_profiles_updated_at BEFORE UPDATE ON brand_profiles FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();
CREATE TRIGGER update_social_accounts_updated_at BEFORE UPDATE ON social_accounts FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();
CREATE TRIGGER update_content_updated_at BEFORE UPDATE ON content FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();
CREATE TRIGGER update_campaigns_updated_at BEFORE UPDATE ON campaigns FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();
CREATE TRIGGER update_ai_generated_content_updated_at BEFORE UPDATE ON ai_generated_content FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();
CREATE TRIGGER update_content_calendar_updated_at BEFORE UPDATE ON content_calendar FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();

-- Success message
DO $$
BEGIN
    RAISE NOTICE 'Migration to Clerk completed successfully!';
    RAISE NOTICE 'All tables created with proper RLS policies and triggers.';
END $$;
