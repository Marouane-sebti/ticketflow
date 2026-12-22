--liquibase formatted sql

--changeset marouane:001-create-events
CREATE TABLE events (
                        id         UUID PRIMARY KEY,
                        name       VARCHAR(200) NOT NULL,
                        venue      VARCHAR(200) NOT NULL,
                        starts_at  TIMESTAMPTZ  NOT NULL,
                        created_at TIMESTAMPTZ  NOT NULL DEFAULT now()
);
--rollback DROP TABLE events;
