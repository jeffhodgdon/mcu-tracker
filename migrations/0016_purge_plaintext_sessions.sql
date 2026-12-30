-- Session ids are now stored as SHA-256 hashes (see hashSessionId in auth.js).
-- Rows written before that hold the raw cookie value and can no longer match
-- any request, so remove them rather than keep usable-looking ids around until
-- they expire. Everyone signs in again once; no other data is affected.

DELETE FROM sessions;
