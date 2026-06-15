CREATE TABLE IF NOT EXISTS preferences (
  session_id TEXT PRIMARY KEY,
  favorite_genres TEXT[],
  favorite_books TEXT[],
  goodreads_data JSONB,
  created_at TIMESTAMP DEFAULT NOW(),
  updated_at TIMESTAMP DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS book_cache (
    isbn TEXT PRIMARY KEY,
    title TEXT,
    author TEXT,
    description TEXT,
    cover_url TEXT,
    metadata JSONB,
    cached_at TIMESTAMP DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS saved_books (
    id SERIAL PRIMARY KEY,
    session_id TEXT,
    book_data JSONB,
    saved_at TIMESTAMP DEFAULT NOW()
);