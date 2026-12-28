-- +goose Up
SELECT 'up SQL query';

CREATE TYPE showtime_status AS ENUM ('scheduled', 'cancelled', 'completed');

CREATE TABLE IF NOT EXISTS showtimes (
	id UUID PRIMARY KEY DEFAULT uuidv7(),
	movie_id UUID NOT NULL REFERENCES movies(id),
	room_id UUID NOT NULL REFERENCES rooms(id),
	start_time TIMESTAMPTZ NOT NULL,
	end_time TIMESTAMPTZ NOT NULL,
	price_standard DECIMAL (10,2) NOT NULL,
	price_3d DECIMAL (10,2) NOT NULL,
	price_imax DECIMAL (10,2) NOT NULL,
	status showtime_status NOT NULL DEFAULT 'scheduled',
	created_at TIMESTAMPTZ DEFAULT CURRENT_TIMESTAMP,
	updated_at TIMESTAMPTZ DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX IF NOT EXISTS idx_showtime_movie_start_time ON showtimes (movie_id, start_time);
CREATE INDEX IF NOT EXISTS idx_showtime_room_start_time ON showtimes (room_id, start_time);
CREATE INDEX IF NOT EXISTS idx_showtime_start_time ON showtimes (start_time);

-- +goose Down
SELECT 'down SQL query';

DROP TYPE IF EXISTS showtime_status CASCADE;
DROP TABLE IF EXISTS showtimes;
