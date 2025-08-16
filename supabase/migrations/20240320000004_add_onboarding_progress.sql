-- Add onboarding_progress column to users table
ALTER TABLE public.users ADD COLUMN onboarding_progress TEXT DEFAULT 'personal_info';

-- Add comment to the column
COMMENT ON COLUMN public.users.onboarding_progress IS 'Tracks the current step in the onboarding process'; 