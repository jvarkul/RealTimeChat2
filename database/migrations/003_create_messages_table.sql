create table messages(
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    conversation_id UUID references conversations(id) ON DELETE CASCADE,
    sender_id UUID references users(id) ON DELETE SET NULL,
    content TEXT NOT NULL,
    created_at TIMESTAMP with time zone default now(),
    updated_at TIMESTAMP with time zone default now(),
    is_edited BOOLEAN DEFAULT FALSE
);

create index idx_messages_conversation_id on messages(conversation_id);
create index idx_messages_sender_id on messages(sender_id);
create index idx_messages_created_at on messages(created_at);

create table message_queue(
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    message_id UUID references messages(id) ON DELETE CASCADE,
    recipient_id UUID references users(id) ON DELETE CASCADE,
    queue_status VARCHAR(20) DEFAULT 'queued',
    delivered_at TIMESTAMP with time zone,
    expires_at TIMESTAMP with time zone,
    created_at TIMESTAMP with time zone default now(),
    UNIQUE(message_id, recipient_id)    
);

CREATE INDEX idx_queue_user_status ON message_queue(recipient_id, queue_status);
CREATE INDEX idx_queue_expires ON message_queue(expires_at);

