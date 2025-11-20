-- Create RPC function to fix all follow counts
-- Add this to Supabase SQL Editor

CREATE OR REPLACE FUNCTION fix_all_follow_counts()
RETURNS TEXT AS $$
DECLARE
  affected_rows INTEGER;
BEGIN
  -- Fix followers_count
  UPDATE profiles p
  SET followers_count = (
    SELECT COUNT(*)
    FROM follows f
    WHERE f.following_id = p.id
  );
  
  GET DIAGNOSTICS affected_rows = ROW_COUNT;
  
  -- Fix following_count
  UPDATE profiles p
  SET following_count = (
    SELECT COUNT(*)
    FROM follows f
    WHERE f.follower_id = p.id
  );
  
  RETURN 'Successfully fixed follow counts for ' || affected_rows || ' profiles';
END;
$$ LANGUAGE plpgsql SECURITY DEFINER;
