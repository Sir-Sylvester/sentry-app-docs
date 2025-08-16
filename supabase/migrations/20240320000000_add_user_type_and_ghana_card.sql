-- Add user_type and ghana_card columns to users table
ALTER TABLE users
ADD COLUMN user_type TEXT NOT NULL DEFAULT 'citizen',
ADD COLUMN ghana_card TEXT NOT NULL;

-- Add unique constraint on ghana_card
ALTER TABLE users
ADD CONSTRAINT unique_ghana_card UNIQUE (ghana_card);

-- Add check constraint for user_type
ALTER TABLE users
ADD CONSTRAINT valid_user_type CHECK (user_type IN ('citizen', 'police_officer'));

-- Create index on ghana_card for faster lookups
CREATE INDEX idx_users_ghana_card ON users(ghana_card); 