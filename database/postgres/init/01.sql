CREATE TABLE IF NOT EXISTS users (
    id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    public_id uuid NOT NULL DEFAULT uuidv7() UNIQUE,
    username VARCHAR(255) NOT NULL,
    email text NOT NULL,
    password_hash TEXT,
    is_active boolean NOT NULL DEFAULT true
);

CREATE TABLE IF NOT EXISTS decks (
    id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    public_id uuid NOT NULL DEFAULT uuidv7() UNIQUE,
    title VARCHAR(255) NOT NULL,
    description TEXT
);

CREATE TABLE IF NOT EXISTS card_types (
    author_id bigint REFERENCES users(id) ON DELETE SET NULL,
    id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    public_id uuid NOT NULL DEFAULT uuidv7() UNIQUE,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    static_template VARCHAR(512) NOT NULL,
    static_js VARCHAR(512) NOT NULL,
    static_css VARCHAR(512) NOT NULL,
    static_html VARCHAR(512) NOT NULL,
    static_lua VARCHAR(512) NOT NULL
);

CREATE TABLE IF NOT EXISTS cards (
    id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    public_id uuid NOT NULL DEFAULT uuidv7() UNIQUE,
    author_id bigint REFERENCES users(id) ON DELETE SET CASCADE,
    cardtype_id bigint REFERENCES cardtypes(id) ON DELETE SET CASCADE,
    static_card_config VARCHAR(512) NOT NULL,
    title VARCHAR(255) NOT NULL
);
