CREATE TABLE role
(
    id   UUID PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    code VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE channel_user
(
    id         UUID PRIMARY KEY,
    channel_id UUID NOT NULL,
    user_id    UUID NOT NULL,
    role_id    UUID NOT NULL,
    CONSTRAINT fk_channel FOREIGN KEY (channel_id) REFERENCES channel (id),
    CONSTRAINT fk_user FOREIGN KEY (user_id) REFERENCES "user" (id),
    CONSTRAINT fk_role FOREIGN KEY (role_id) REFERENCES role (id),
    CONSTRAINT uk_channel_user UNIQUE (channel_id, user_id)
);


CREATE TABLE payment
(
    id           UUID PRIMARY KEY,
    amount       NUMERIC(19, 2) NOT NULL,
    currency     VARCHAR(3)     NOT NULL,
    status       VARCHAR(30)    NOT NULL,
    description  TEXT,
    client_email VARCHAR(100),
    metadata     JSONB,
    created_at   TIMESTAMP WITH TIME ZONE,
    updated_at   TIMESTAMP WITH TIME ZONE,
    paid_at      TIMESTAMP WITH TIME ZONE,
    cancelled_at TIMESTAMP WITH TIME ZONE
)