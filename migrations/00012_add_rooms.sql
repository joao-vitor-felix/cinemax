-- +goose Up
SELECT 'up SQL query';

CREATE TYPE room_type AS ENUM ('standard', '3d', 'imax');

CREATE TABLE IF NOT EXISTS rooms (
	id UUID PRIMARY KEY DEFAULT uuidv7(),
	name VARCHAR(50) NOT NULL,
	type room_type NOT NULL DEFAULT 'standard',
	capacity INT NOT NULL,
	seat_layout JSONB NOT NULL,
	theater_id UUID NOT NULL REFERENCES theaters(id),
	created_at TIMESTAMPTZ DEFAULT CURRENT_TIMESTAMP,
	updated_at TIMESTAMPTZ DEFAULT CURRENT_TIMESTAMP
);

-- +goose Down
SELECT 'down SQL query';

DROP TYPE IF EXISTS room_type CASCADE;
DROP TABLE IF EXISTS rooms;

