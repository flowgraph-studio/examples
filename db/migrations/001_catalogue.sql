CREATE TABLE authors (
  id   BIGSERIAL PRIMARY KEY,
  name TEXT NOT NULL
);

CREATE TABLE books (
  id          BIGSERIAL PRIMARY KEY,
  title       TEXT NOT NULL,
  author_id   BIGINT NOT NULL REFERENCES authors (id),
  isbn        TEXT UNIQUE,
  price_cents INTEGER NOT NULL,
  stock       INTEGER NOT NULL DEFAULT 0
);
