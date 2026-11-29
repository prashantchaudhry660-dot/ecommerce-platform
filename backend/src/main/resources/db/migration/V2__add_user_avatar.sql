-- Adds an optional profile photo URL for every user (buyer, seller, admin)
ALTER TABLE users ADD COLUMN avatar_url TEXT NULL;
