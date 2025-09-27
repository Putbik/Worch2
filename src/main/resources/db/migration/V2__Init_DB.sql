CREATE TABLE channel_user
(
    id         UUID PRIMARY KEY,
    channel_id UUID NOT NULL,
    user_id    UUID NOT NULL,
    role_id    UUID NOT NULL,
);

CREATE TABLE role
(
    id   UUID PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    code VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE payment
(
    id UUID PRIMARY KEY,
    amount NUMERIC(10, 2) NOT NULL,
    currency VARCHAR(3) NOT NULL,
    status        VARCHAR(30) NOT NULL DEFAULT 'PENDING',
    description   TEXT,
    client_email  VARCHAR(100),
    metadata      JSONB,
    created_at    TIMESTAMP WITH TIME ZONE,
    updated_at    TIMESTAMP WITH TIME ZONE,
    paid_at       TIMESTAMP WITH TIME ZONE,
    cancelled_at  TIMESTAMP WITH TIME ZONE
)