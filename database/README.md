# Database Setup and Management

This directory contains all database-related files for the RealTimeChat application.

## Structure

```
database/
├── migrations/           # Database schema migrations
│   ├── 001_create_users_table.sql
│   ├── 002_create_conversations_table.sql
│   └── 003_create_messages_table.sql
├── seeds/               # Database seed files
│   ├── 001_users_seed.sql
│   ├── 002_conversations_seed.sql
│   ├── 003_messages_seed.sql
│   ├── development.sql
│   └── production.sql
├── migrate.sh          # Migration runner script
└── README.md           # This file
```

## Prerequisites

- PostgreSQL 12+ installed and running
- Database user with CREATE/DROP privileges
- Environment variables (optional):
  - `DB_USER` (default: postgres)
  - `DB_HOST` (default: localhost)
  - `DB_PORT` (default: 5432)

## Database Schema

### Tables

**users**
- Primary table for user accounts
- Includes authentication, display info, and online status
- Auto-generated UUID primary key

**conversations**
- Stores chat conversations (direct or group)
- Links to creator via foreign key

**conversation_participants**
- Junction table for users in conversations
- Tracks admin status and join/leave times

**messages**
- Stores all chat messages
- Links to conversation and sender
- Includes edit tracking

**message_queue**
- Handles message delivery status
- Tracks delivery states per recipient

## Usage

### Quick Start

```bash
# Create and setup development database
createdb realtimechat_dev
./migrate.sh dev reset

# Create and setup production database
createdb realtimechat_prod
./migrate.sh prod reset
```

### Migration Commands

```bash
# Run migrations only
./migrate.sh dev migrate
./migrate.sh prod migrate

# Run seeds only
./migrate.sh dev seed
./migrate.sh prod seed

# Reset everything (drop schema, migrate, seed)
./migrate.sh dev reset
./migrate.sh prod reset
```

### Manual Database Operations

```bash
# Connect to development database
psql -d realtimechat_dev

# Connect to production database
psql -d realtimechat_prod

# Run individual migration
psql -d realtimechat_dev -f migrations/001_create_users_table.sql

# Run individual seed
cd seeds && psql -d realtimechat_dev -f 001_users_seed.sql
```

## Development Data

The development seeds create:
- 4 test users (Alice, Bob, Charlie, Diana)
- 3 conversations (2 direct, 1 group)
- Sample messages and delivery statuses
- All with predictable UUIDs for testing

## Production Data

The production seeds create:
- 1 admin user only
- Minimal data for production environment

## Environment Configuration

Set these environment variables for custom database connection:

```bash
export DB_USER=myuser
export DB_HOST=myhost.com
export DB_PORT=5433
```

## Troubleshooting

**Permission errors:**
```bash
chmod +x migrate.sh
```

**Database doesn't exist:**
```bash
createdb realtimechat_dev
createdb realtimechat_prod
```

**Connection refused:**
- Ensure PostgreSQL is running
- Check connection parameters
- Verify user permissions