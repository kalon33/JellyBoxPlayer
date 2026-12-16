CREATE TABLE IF NOT EXISTS PodcastProgress (
    ServerId TEXT NOT NULL,
    UserId TEXT NOT NULL,
    EpisodeKey TEXT NOT NULL,
    ChannelKey TEXT NOT NULL,
    PositionMs INTEGER NOT NULL,
    DurationMs INTEGER NOT NULL DEFAULT 0,
    Played INTEGER NOT NULL DEFAULT 0,
    UpdatedAt INTEGER NOT NULL,
    PRIMARY KEY (ServerId, UserId, EpisodeKey)
)
