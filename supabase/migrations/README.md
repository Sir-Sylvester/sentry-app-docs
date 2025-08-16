# Database Migrations

This directory contains SQL migration files for the Supabase database.

## Migration Files

### 20240720000000_replace_fullname_with_firstname_lastname.sql
- Adds `first_name` and `last_name` columns to the `users` table
- Migrates data from the `full_name` column to the new columns
- Drops the `full_name` column
- Renames `onboarding_progress` to `onboarding_step` if it exists

### 20240720000001_update_rls_policies_for_name_fields.sql
- Updates any Row Level Security (RLS) policies that reference `full_name`
- Replaces `full_name` with `first_name || ' ' || last_name` in policy definitions

### 20240720000002_update_functions_for_name_fields.sql
- Updates any database functions that reference `full_name`
- Updates any views that reference `full_name`
- Replaces `full_name` with `first_name || ' ' || last_name` in function bodies and view definitions

## Running Migrations

To apply these migrations to your local development database:

```bash
supabase db reset
```

To apply migrations to a remote database:

```bash
supabase db push
```

## Notes

- The `first_name` and `last_name` columns are nullable to handle cases where the original `full_name` data might be incomplete
- The migration scripts handle cases where `full_name` might not contain a space 