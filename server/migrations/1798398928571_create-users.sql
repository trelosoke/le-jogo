-- Up Migration
CREATE TABLE users (
    id uuid PRIMARY KEY DEFAULT uuidv7(),
    display_name text NOT NULL,
    user_name text NOT NULL,
    email text NOT NULL,
    created_at timestamptz NOT NULL DEFAULT now()
);

CREATE UNIQUE INDEX user_user_name_lower_uidx ON users (lower(user_name));
CREATE UNIQUE INDEX user_email_lower_uidx ON users (lower(email));

-- Down Migration

DROP TABLE IF EXISTS users;