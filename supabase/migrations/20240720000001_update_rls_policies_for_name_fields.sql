-- Check for any RLS policies that might reference full_name
DO $$
DECLARE
    policy_record RECORD;
    new_definition TEXT;
BEGIN
    -- Get all policies for the users table
    FOR policy_record IN 
        SELECT policyname, tablename, definition 
        FROM pg_policies 
        WHERE tablename = 'users' AND schemaname = 'public'
    LOOP
        -- Check if the policy definition contains 'full_name'
        IF position('full_name' in policy_record.definition) > 0 THEN
            -- Replace full_name with first_name || ' ' || last_name in the policy definition
            new_definition := replace(
                policy_record.definition, 
                'full_name', 
                'first_name || '' '' || last_name'
            );
            
            -- Drop the old policy
            EXECUTE format('DROP POLICY %I ON public.%I', 
                policy_record.policyname, 
                policy_record.tablename
            );
            
            -- Create the new policy with the updated definition
            EXECUTE format('CREATE POLICY %I ON public.%I USING (%s)', 
                policy_record.policyname, 
                policy_record.tablename,
                new_definition
            );
        END IF;
    END LOOP;
END $$; 