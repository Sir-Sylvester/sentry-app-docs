-- Add onboarding_submitted column to users table
ALTER TABLE public.users ADD COLUMN onboarding_submitted BOOLEAN DEFAULT FALSE;

-- Update existing users to have onboarding_submitted=true if they have is_verified=true
UPDATE public.users SET onboarding_submitted = TRUE WHERE is_verified = TRUE;

-- Add comment to the column
COMMENT ON COLUMN public.users.onboarding_submitted IS 'Indicates whether the user has submitted their onboarding information'; 