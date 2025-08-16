-- Create police_credentials table
CREATE TABLE police_credentials (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    service_number TEXT NOT NULL UNIQUE,
    ghana_card TEXT NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT TIMEZONE('utc'::text, NOW()) NOT NULL,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT TIMEZONE('utc'::text, NOW()) NOT NULL
);

-- Create index on service_number for faster lookups
CREATE INDEX idx_police_credentials_service_number ON police_credentials(service_number);

-- Create index on ghana_card for faster lookups
CREATE INDEX idx_police_credentials_ghana_card ON police_credentials(ghana_card);

-- Create function to update updated_at timestamp
CREATE OR REPLACE FUNCTION update_updated_at_column()
RETURNS TRIGGER AS $$
BEGIN
    NEW.updated_at = TIMEZONE('utc'::text, NOW());
    RETURN NEW;
END;
$$ language 'plpgsql';

-- Create trigger to automatically update updated_at
CREATE TRIGGER update_police_credentials_updated_at
    BEFORE UPDATE ON police_credentials
    FOR EACH ROW
    EXECUTE FUNCTION update_updated_at_column();

-- Insert some sample data
INSERT INTO police_credentials (service_number, ghana_card) VALUES
    ('12345', 'GHA-123456789-X'),
    ('67890', 'GHA-987654321-Y'),
    ('54321', 'GHA-456789123-Z'); 