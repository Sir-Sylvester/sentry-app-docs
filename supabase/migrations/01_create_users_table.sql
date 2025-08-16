-- Create users table
CREATE TABLE IF NOT EXISTS users (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  email TEXT UNIQUE NOT NULL,
  user_type TEXT NOT NULL,
  is_verified BOOLEAN DEFAULT FALSE,
  onboarding_submitted BOOLEAN DEFAULT FALSE,
  verification_status TEXT DEFAULT 'pending',
  onboarding_step TEXT DEFAULT 'personalInfo',
  first_name TEXT,
  last_name TEXT,
  phone_number TEXT,
  ghana_card_id TEXT,
  ghana_card_front_url TEXT,
  ghana_card_back_url TEXT,
  selfie_photo_url TEXT,
  service_number TEXT,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- Create index on email for faster lookups
CREATE INDEX IF NOT EXISTS users_email_idx ON users(email);

-- Create index on user_type for filtering
CREATE INDEX IF NOT EXISTS users_user_type_idx ON users(user_type);

-- Create index on verification_status for filtering
CREATE INDEX IF NOT EXISTS users_verification_status_idx ON users(verification_status);

-- Add RLS (Row Level Security) policies
ALTER TABLE users ENABLE ROW LEVEL SECURITY;

-- Policy to allow users to read/update only their own data
CREATE POLICY users_individual_access ON users 
  FOR ALL 
  USING (auth.uid() = id)
  WITH CHECK (auth.uid() = id);

-- Policy to allow service role to access all records
CREATE POLICY users_service_role ON users 
  FOR ALL 
  USING (auth.role() = 'service_role');

-- Comment on table
COMMENT ON TABLE users IS 'Stores user profile information and verification status'; 