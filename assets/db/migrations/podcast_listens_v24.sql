CREATE TABLE IF NOT EXISTS PodcastListens (
    ServerId TEXT NOT NULL,
    UserId TEXT NOT NULL,
    EpisodeKey TEXT NOT NULL,
    ChannelKey TEXT NOT NULL,
    EpisodeTitle TEXT NOT NULL DEFAULT '',
    ChannelTitle TEXT NOT NULL DEFAULT '',
    HourStart INTEGER NOT NULL,
    ListenedMs INTEGER NOT NULL,
    PRIMARY KEY (ServerId, UserId, EpisodeKey, HourStart)
)
