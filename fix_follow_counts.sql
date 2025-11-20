-- Fix Follow Counts in Profiles Table
-- This script recalculates the correct follower and following counts from the follows table
-- Run this in Supabase SQL Editor to fix any incorrect counts

-- Fix followers_count for all profiles
UPDATE profiles p
SET followers_count = (
  SELECT COUNT(*)
  FROM follows f
  WHERE f.following_id = p.id
);

-- Fix following_count for all profiles
UPDATE profiles p
SET following_count = (
  SELECT COUNT(*)
  FROM follows f
  WHERE f.follower_id = p.id
);

-- Display the results
SELECT 
  id,
  username,
  followers_count,
  following_count
FROM profiles
WHERE followers_count > 0 OR following_count > 0
ORDER BY username;
