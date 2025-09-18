CREATE TABLE conversations(
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    conversation_type VARCHAR(20) DEFAULT 'direct',
    created_by UUID references users(id),
    created_at TIMESTAMP with time zone default now(),
    updated_at timestamp with time zone default now()
);

create table conversation_participants(
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    conversation_id UUID references conversations(id) ON DELETE CASCADE,
    user_id UUID references users(id) ON DELETE CASCADE,
    joined_at timestamp with time zone default now(),
    left_at timestamp with time zone,
    is_admin BOOLEAN DEFAULT FALSE,
    UNIQUE(conversation_id, user_id)
);