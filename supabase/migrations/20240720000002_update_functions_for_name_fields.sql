-- Update any functions that might reference full_name
DO $$
DECLARE
    func_record RECORD;
    func_body TEXT;
    new_func_body TEXT;
    func_args TEXT;
    func_lang TEXT;
    func_ret TEXT;
BEGIN
    -- Get all functions in the public schema
    FOR func_record IN 
        SELECT 
            p.proname as function_name,
            p.prosrc as function_body,
            pg_get_function_arguments(p.oid) as function_args,
            pg_get_function_result(p.oid) as function_result,
            l.lanname as function_language
        FROM pg_proc p
        JOIN pg_namespace n ON p.pronamespace = n.oid
        JOIN pg_language l ON p.prolang = l.oid
        WHERE n.nspname = 'public'
    LOOP
        func_body := func_record.function_body;
        
        -- Check if the function body contains 'full_name'
        IF position('full_name' in func_body) > 0 THEN
            -- Replace full_name with first_name || ' ' || last_name in the function body
            new_func_body := replace(
                func_body, 
                'full_name', 
                'first_name || '' '' || last_name'
            );
            
            -- Update the function with the new body
            EXECUTE format('
                CREATE OR REPLACE FUNCTION public.%I(%s)
                RETURNS %s AS
                $func$
                %s
                $func$
                LANGUAGE %s;
            ', 
            func_record.function_name, 
            func_record.function_args,
            func_record.function_result,
            new_func_body,
            func_record.function_language);
        END IF;
    END LOOP;
END $$;

-- Update any views that might reference full_name
DO $$
DECLARE
    view_record RECORD;
    view_definition TEXT;
    new_view_definition TEXT;
BEGIN
    -- Get all views in the public schema
    FOR view_record IN 
        SELECT viewname, definition
        FROM pg_views
        WHERE schemaname = 'public'
    LOOP
        view_definition := view_record.definition;
        
        -- Check if the view definition contains 'full_name'
        IF position('full_name' in view_definition) > 0 THEN
            -- Replace full_name with first_name || ' ' || last_name in the view definition
            new_view_definition := replace(
                view_definition, 
                'full_name', 
                'first_name || '' '' || last_name'
            );
            
            -- Drop the old view
            EXECUTE format('DROP VIEW IF EXISTS public.%I CASCADE', view_record.viewname);
            
            -- Create the new view with the updated definition
            EXECUTE new_view_definition;
        END IF;
    END LOOP;
END $$; 