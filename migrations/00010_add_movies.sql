-- +goose Up
SELECT 'up SQL query';

CREATE TABLE IF NOT EXISTS movies (
	id UUID PRIMARY KEY DEFAULT uuidv7(),
	title VARCHAR(100) NOT NULL,
	slug VARCHAR(100) UNIQUE NOT NULL,
	synopsis TEXT NOT NULL,
	director TEXT[] NOT NULL,
	stars TEXT[] NOT NULL,
	poster_url VARCHAR(255) NOT NULL,
	genre TEXT[] NOT NULL,
	language VARCHAR(50) NOT NULL,
	duration_minutes INT NOT NULL,
	created_at TIMESTAMPTZ DEFAULT CURRENT_TIMESTAMP,
	updated_at TIMESTAMPTZ DEFAULT CURRENT_TIMESTAMP
);

-- +goose Down
SELECT 'down SQL query';

DROP TABLE IF EXISTS movies;
