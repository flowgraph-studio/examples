CREATE TABLE reviews (
  id          BIGSERIAL PRIMARY KEY,
  book_id     BIGINT NOT NULL REFERENCES books (id),
  customer_id BIGINT NOT NULL REFERENCES customers (id),
  rating      SMALLINT NOT NULL CHECK (rating BETWEEN 1 AND 5),
  body        TEXT
);
