-- Up Migration

CREATE TABLE posts (
    id uuid PRIMARY KEY DEFAULT uuidv7(),
    content varchar(400) NOT NULL,
    user_id uuid NOT NULL REFERENCES users (id) ON DELETE CASCADE,
    created_at timestamptz NOT NULL DEFAULT now()
);

CREATE INDEX posts_user_id_idx ON posts (user_id);

-- Down Migration

DROP IF NOT EXISTS posts;