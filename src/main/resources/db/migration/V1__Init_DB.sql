CREATE TABLE "user"
(
    id         UUID PRIMARY KEY,
    phone      VARCHAR(30),
    login      VARCHAR(64)  NOT NULL UNIQUE,
    password   VARCHAR(255) NOT NULL,
    email      VARCHAR(255),
    first_name VARCHAR(100),
    last_name  VARCHAR(100),
    created_at TIMESTAMP WITH TIME ZONE
);

CREATE TABLE channel
(
    id             UUID PRIMARY KEY,
    name           VARCHAR(100),
    description    TEXT,
    owner_id       UUID,
    is_private     BOOLEAN,
    password       VARCHAR(255),
    age_restricted BOOLEAN,
    created_at     TIMESTAMP WITH TIME ZONE,
    updated_at     TIMESTAMP WITH TIME ZONE,
    CONSTRAINT fk_channel_owner FOREIGN KEY (owner_id) REFERENCES "user" (id)
);

CREATE TABLE "group"
(
    id         UUID PRIMARY KEY,
    name       VARCHAR(100),
    owner_id   UUID,
    parent_id  UUID,
    created_at TIMESTAMP WITH TIME ZONE
);

CREATE TABLE group_user
(
    group_id UUID,
    user_id  UUID,
    PRIMARY KEY (group_id, user_id)
);

CREATE TABLE choice
(
    id          UUID PRIMARY KEY,
    creator_id  UUID,
    channel_id  UUID,
    title       VARCHAR(300),
    description TEXT,
    is_personal BOOLEAN,
    status      VARCHAR(30),
    deadline    TIMESTAMP WITH TIME ZONE,
    created_at  TIMESTAMP WITH TIME ZONE
);

CREATE TABLE choice_option
(
    id        UUID PRIMARY KEY,
    choice_id UUID,
    text      TEXT,
    position  INTEGER,
    CONSTRAINT fk_option_choice FOREIGN KEY (choice_id) REFERENCES choice (id)
);

CREATE TABLE vote
(
    id        UUID PRIMARY KEY,
    choice_id UUID,
    option_id UUID,
    user_id   UUID,
    voted_at  TIMESTAMP WITH TIME ZONE
);

CREATE TABLE expert_application
(
    id           UUID PRIMARY KEY,
    user_id      UUID,
    motivation   TEXT,
    status       VARCHAR(30),
    submitted_at TIMESTAMP WITH TIME ZONE
);


CREATE TABLE expert_profile
(
    id           UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    user_id      UUID,
    is_incognito BOOLEAN,
    price        INTEGER,
    rating       REAL
);

CREATE TABLE stack
(
    id          UUID PRIMARY KEY,
    title       VARCHAR(255),
    description TEXT,
    creator_id  UUID,
    is_quiz     BOOLEAN,
    published   BOOLEAN,
    created_at  TIMESTAMP WITH TIME ZONE
);

CREATE TABLE stack_item
(
    id        UUID PRIMARY KEY,
    stack_id  UUID,
    choice_id UUID,
    position  INTEGER
)







