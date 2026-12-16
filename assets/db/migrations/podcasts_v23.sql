CREATE TABLE IF NOT EXISTS PodcastFeeds (
    ServerId TEXT NOT NULL,
    UserId TEXT NOT NULL,
    FeedUrl TEXT NOT NULL,
    Title TEXT NOT NULL,
    Description TEXT,
    ImageUrl TEXT,
    AddedAt INTEGER NOT NULL,
    PRIMARY KEY (ServerId, UserId, FeedUrl)
)
