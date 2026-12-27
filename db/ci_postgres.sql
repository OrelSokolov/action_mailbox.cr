-- CI test schema (PostgreSQL): the tables the spec suite assumes in the
-- test database, matching db/schema.yml. The local dev database is
-- crails_as_test (see README "Testing"); CI applies this file to a
-- fresh database (service container on Linux, brew install on macOS).
CREATE TABLE IF NOT EXISTS active_storage_blobs (
  id           bigserial PRIMARY KEY,
  key          varchar NOT NULL,
  filename     varchar NOT NULL,
  content_type varchar,
  metadata     text,
  service_name varchar NOT NULL,
  byte_size    int8 NOT NULL,
  checksum     varchar,
  created_at   timestamp NOT NULL DEFAULT now(),
  updated_at   timestamp
);

CREATE TABLE IF NOT EXISTS active_storage_attachments (
  id          bigserial PRIMARY KEY,
  name        varchar NOT NULL,
  record_type varchar NOT NULL,
  record_id   int8 NOT NULL,
  blob_id     int8 NOT NULL,
  created_at  timestamp NOT NULL DEFAULT now(),
  updated_at  timestamp
);

CREATE TABLE IF NOT EXISTS action_mailbox_inbound_emails (
  id               bigserial PRIMARY KEY,
  status           int4 NOT NULL DEFAULT 0,
  message_id       varchar NOT NULL,
  message_checksum varchar NOT NULL,
  created_at       timestamp NOT NULL DEFAULT now(),
  updated_at       timestamp
);
