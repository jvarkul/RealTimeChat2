-- Production seed data for RealTimeChat app
-- Minimal data for production environment

-- Create admin user
INSERT INTO users (id, email, password_hash, display_name, is_online) VALUES
    ('550e8400-e29b-41d4-a716-446655440000', 'admin@realtimechat.com', '$2b$10$rOTfPHFWgVBzJgF2Z5F5KOzLQ6YjJ4XjH5V6L4L7H8J9K0L1M2N3X', 'System Admin', false);