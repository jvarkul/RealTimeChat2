-- Seed data for users table (migration 001)

INSERT INTO users (id, email, password_hash, display_name, is_online) VALUES
    ('550e8400-e29b-41d4-a716-446655440001', 'alice@example.com', '$2b$10$rOTfPHFWgVBzJgF2Z5F5KOzLQ6YjJ4XjH5V6L4L7H8J9K0L1M2N3O', 'Alice Johnson', true),
    ('550e8400-e29b-41d4-a716-446655440002', 'bob@example.com', '$2b$10$rOTfPHFWgVBzJgF2Z5F5KOzLQ6YjJ4XjH5V6L4L7H8J9K0L1M2N3P', 'Bob Smith', false),
    ('550e8400-e29b-41d4-a716-446655440003', 'charlie@example.com', '$2b$10$rOTfPHFWgVBzJgF2Z5F5KOzLQ6YjJ4XjH5V6L4L7H8J9K0L1M2N3Q', 'Charlie Brown', true),
    ('550e8400-e29b-41d4-a716-446655440004', 'diana@example.com', '$2b$10$rOTfPHFWgVBzJgF2Z5F5KOzLQ6YjJ4XjH5V6L4L7H8J9K0L1M2N3R', 'Diana Prince', true);