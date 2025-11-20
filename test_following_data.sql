-- ==========================================
-- ملف اختبار بيانات المتابعة (Test Following Data)
-- ==========================================
-- ✅ هذا الملف يمكن تشغيله مباشرة للاختبار
-- ==========================================

-- ==========================================
-- 1. عرض كل بيانات جدول follows
-- ==========================================
SELECT 
  f.id,
  f.follower_id,
  f.following_id,
  f.created_at,
  p1.username as follower_username,
  p2.username as following_username
FROM follows f
LEFT JOIN profiles p1 ON p1.id = f.follower_id
LEFT JOIN profiles p2 ON p2.id = f.following_id
ORDER BY f.created_at DESC;

-- ==========================================
-- 2. عرض إحصائيات المتابعة لكل مستخدم
-- ==========================================
SELECT 
  p.id,
  p.username,
  p.full_name,
  p.followers_count,
  p.following_count,
  (SELECT COUNT(*) FROM follows WHERE following_id = p.id) as actual_followers,
  (SELECT COUNT(*) FROM follows WHERE follower_id = p.id) as actual_following
FROM profiles p
ORDER BY p.followers_count DESC
LIMIT 20;

-- ==========================================
-- 3. البحث عن المستخدم الحالي
-- ==========================================
-- للحصول على user_id الخاص بك:
SELECT 
  id,
  username,
  email,
  full_name,
  followers_count,
  following_count
FROM profiles
WHERE id = auth.uid();

-- ==========================================
-- 4. عرض قائمة المتابَعين للمستخدم الحالي
-- ==========================================
SELECT 
  p.id,
  p.username,
  p.full_name,
  p.avatar_url,
  p.is_verified,
  p.followers_count,
  f.created_at as followed_at
FROM follows f
INNER JOIN profiles p ON p.id = f.following_id
WHERE f.follower_id = auth.uid()
ORDER BY f.created_at DESC;

-- ==========================================
-- 5. عرض قائمة المتابعين للمستخدم الحالي
-- ==========================================
SELECT 
  p.id,
  p.username,
  p.full_name,
  p.avatar_url,
  p.is_verified,
  p.followers_count,
  f.created_at as followed_at
FROM follows f
INNER JOIN profiles p ON p.id = f.follower_id
WHERE f.following_id = auth.uid()
ORDER BY f.created_at DESC;

-- ==========================================
-- 6. عرض المتابعة المتبادلة (من يتابعني وأتابعه)
-- ==========================================
SELECT 
  p.id,
  p.username,
  p.full_name,
  p.avatar_url,
  p.is_verified
FROM follows f1
INNER JOIN profiles p ON p.id = f1.following_id
WHERE f1.follower_id = auth.uid()
  AND EXISTS (
    SELECT 1 
    FROM follows f2 
    WHERE f2.follower_id = f1.following_id 
      AND f2.following_id = auth.uid()
  )
ORDER BY p.username;

-- ==========================================
-- 7. عرض أكثر المستخدمين متابعة
-- ==========================================
SELECT 
  p.id,
  p.username,
  p.full_name,
  p.avatar_url,
  p.is_verified,
  p.followers_count,
  p.following_count
FROM profiles p
WHERE p.followers_count > 0
ORDER BY p.followers_count DESC
LIMIT 10;

-- ==========================================
-- 8. التحقق من العلاقات (لأغراض debugging)
-- ==========================================
-- عرض كل العلاقات مع أسماء المستخدمين
SELECT 
  p1.username || ' يتابع ' || p2.username as relationship,
  f.created_at
FROM follows f
INNER JOIN profiles p1 ON p1.id = f.follower_id
INNER JOIN profiles p2 ON p2.id = f.following_id
ORDER BY f.created_at DESC;

-- ==========================================
-- 9. البحث عن مستخدم معين وعلاقاته
-- ==========================================
-- استبدل 'USERNAME_HERE' باسم المستخدم
SELECT 
  p.id,
  p.username,
  p.full_name,
  p.followers_count as followers_in_profile,
  p.following_count as following_in_profile,
  (SELECT COUNT(*) FROM follows WHERE following_id = p.id) as actual_followers,
  (SELECT COUNT(*) FROM follows WHERE follower_id = p.id) as actual_following
FROM profiles p
WHERE p.username ILIKE '%USERNAME_HERE%'
LIMIT 5;
