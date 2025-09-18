#!/bin/bash

# Database migration runner for RealTimeChat app
# Usage: ./migrate.sh [dev|prod] [migrate|seed|reset]

set -e

# Load environment variables if .env exists
if [ -f "dev_database.env" ]; then
    source "dev_database.env"
fi

DB_NAME_DEV="realtimechat_dev"
DB_NAME_PROD="realtimechat_prod"
DB_USER="${DB_USER:-postgres}"
DB_HOST="${DB_HOST:-localhost}"
DB_PORT="${DB_PORT:-5432}"

ENV=${1:-dev}
ACTION=${2:-migrate}

if [ "$ENV" = "prod" ]; then
    DB_NAME=$DB_NAME_PROD
    SEED_FILE="production.sql"
else
    DB_NAME=$DB_NAME_DEV
    SEED_FILE="development.sql"
fi

PSQL_CMD="psql -h $DB_HOST -p $DB_PORT -U $DB_USER -d $DB_NAME"

run_migrations() {
    echo "Running migrations for $ENV environment..."
    for file in migrations/*.sql; do
        if [ -f "$file" ]; then
            echo "Running migration: $file"
            $PSQL_CMD -f "$file"
        fi
    done
    echo "Migrations completed!"
}

run_seeds() {
    echo "Running seeds for $ENV environment..."
    cd seeds
    $PSQL_CMD -f "$SEED_FILE"
    cd ..
    echo "Seeds completed!"
}

reset_database() {
    echo "Resetting database for $ENV environment..."
    $PSQL_CMD -c "DROP SCHEMA public CASCADE; CREATE SCHEMA public;"
    run_migrations
    run_seeds
    echo "Database reset completed!"
}

case $ACTION in
    migrate)
        run_migrations
        ;;
    seed)
        run_seeds
        ;;
    reset)
        reset_database
        ;;
    *)
        echo "Usage: $0 [dev|prod] [migrate|seed|reset]"
        echo "  dev/prod: Environment (default: dev)"
        echo "  migrate: Run migrations only"
        echo "  seed: Run seeds only"
        echo "  reset: Drop schema, run migrations and seeds"
        exit 1
        ;;
esac