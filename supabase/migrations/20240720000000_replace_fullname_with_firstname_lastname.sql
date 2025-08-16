-- Add first_name and last_name columns to users table
ALTER TABLE public.users ADD COLUMN first_name TEXT;
ALTER TABLE public.users ADD COLUMN last_name TEXT;

-- Copy data from full_name to first_name and last_name
-- This splits the full_name at the first space, putting everything before into first_name
-- and everything after into last_name
UPDATE public.users 
SET 
    first_name = SPLIT_PART(full_name, ' ', 1),
    last_name = SUBSTRING(full_name FROM POSITION(' ' IN full_name) + 1);

-- Handle case where full_name doesn't contain a space
UPDATE public.users 
SET last_name = first_name
WHERE full_name = first_name AND last_name = '';

-- Add comments to the new columns
COMMENT ON COLUMN public.users.first_name IS 'User''s first name';
COMMENT ON COLUMN public.users.last_name IS 'User''s last name';

-- Drop the full_name column
ALTER TABLE public.users DROP COLUMN full_name;

-- Update onboarding_step column name (if it exists)
DO $$
BEGIN
    IF EXISTS (SELECT 1 FROM information_schema.columns 
               WHERE table_schema = 'public' 
               AND table_name = 'users' 
               AND column_name = 'onboarding_progress') THEN
        ALTER TABLE public.users RENAME COLUMN onboarding_progress TO onboarding_step;
        COMMENT ON COLUMN public.users.onboarding_step IS 'Tracks the current step in the onboarding process';
    END IF;
END $$; 