-- ==========================================
-- استعلامات المتابَعين (Following Queries)
-- ==========================================
-- ⚠️ تحذير مهم: هذا الملف للمرجع فقط ولا يُشغّل مباشرة! ⚠️
-- 
-- هذا الملف يحتوي على أمثلة لاستعلامات SQL للحصول على
-- قائمة المتابَعين (الأشخاص اللي المستخدم بيتابعهم)
--
-- قبل تشغيل أي استعلام:
-- 1. استبدل 'USER_ID_HERE' بـ UUID حقيقي للمستخدم
-- 2. استبدل 'USER_A_ID', 'USER_B_ID' بـ UUIDs حقيقية
-- 3. استبدل 'SEARCH_TERM' بالنص المطلوب البحث عنه
--
-- ✅ استخدم هذا الملف كمرجع لفهم كيفية كتابة الاستعلامات
-- ❌ لا تقم بتشغيل الملف كاملاً في الـ database
-- ==========================================

-- ==========================================
-- الفرق بين Followers و Following
-- ==========================================
-- 
-- Followers (المتابعون):
--   هم الأشخاص اللي بيتابعوا المستخدم
--   Query: WHERE following_id = user_id
--   
-- Following (المتابَعون):
--   هم الأشخاص اللي المستخدم بيتابعهم
--   Query: WHERE follower_id = user_id
--
-- ==========================================

-- ==========================================
-- 1. الحصول على قائمة المتابَعين (Following List)
-- ==========================================
-- مثال: جلب قائمة الأشخاص اللي المستخدم بيتابعهم

-- استبدل 'USER_ID_HERE' بـ ID المستخدم الفعلي
SELECT 
  p.id,
  p.username,
  p.full_name,
  p.avatar_url,
  p.is_verified,
  p.followers_count,
  p.following_count,
  p.bio,
  f.created_at as followed_at
FROM follows f
INNER JOIN profiles p ON p.id = f.following_id
WHERE f.follower_id = 'USER_ID_HERE'
ORDER BY f.created_at DESC;

-- ==========================================
-- 2. عدد المتابَعين (Following Count)
-- ==========================================
-- مثال: الحصول على عدد الأشخاص اللي المستخدم بيتابعهم

SELECT COUNT(*) as following_count
FROM follows
WHERE follower_id = 'USER_ID_HERE';

-- ==========================================
-- 3. التحقق من المتابعة (Check if Following)
-- ==========================================
-- مثال: التحقق إذا كان المستخدم A يتابع المستخدم B

SELECT EXISTS (
  SELECT 1 
  FROM follows 
  WHERE follower_id = 'USER_A_ID' 
    AND following_id = 'USER_B_ID'
) as is_following;

-- ==========================================
-- 4. المتابعة المتبادلة (Mutual Following)
-- ==========================================
-- مثال: الحصول على قائمة الأشخاص اللي المستخدم بيتابعهم
-- وهم كمان بيتابعوه (متابعة متبادلة)

SELECT 
  p.id,
  p.username,
  p.full_name,
  p.avatar_url,
  p.is_verified
FROM follows f1
INNER JOIN profiles p ON p.id = f1.following_id
WHERE f1.follower_id = 'USER_ID_HERE'
  AND EXISTS (
    SELECT 1 
    FROM follows f2 
    WHERE f2.follower_id = f1.following_id 
      AND f2.following_id = 'USER_ID_HERE'
  )
ORDER BY p.username;

-- ==========================================
-- 5. قائمة المتابَعين مع حالة المتابعة للمستخدم الحالي
-- ==========================================
-- مثال: جلب قائمة المتابَعين للمستخدم A مع معرفة إذا كان
-- المستخدم الحالي (CURRENT_USER_ID) يتابعهم أم لا

SELECT 
  p.id,
  p.username,
  p.full_name,
  p.avatar_url,
  p.is_verified,
  p.followers_count,
  p.following_count,
  EXISTS (
    SELECT 1 
    FROM follows f2 
    WHERE f2.follower_id = 'CURRENT_USER_ID' 
      AND f2.following_id = p.id
  ) as is_following_by_current_user
FROM follows f
INNER JOIN profiles p ON p.id = f.following_id
WHERE f.follower_id = 'TARGET_USER_ID'
ORDER BY f.created_at DESC;

-- ==========================================
-- 6. إضافة متابعة جديدة (Follow User)
-- ==========================================
-- مثال: المستخدم A يتابع المستخدم B

INSERT INTO follows (follower_id, following_id)
VALUES ('USER_A_ID', 'USER_B_ID')
ON CONFLICT (follower_id, following_id) DO NOTHING;

-- ملحوظة: الـ Trigger سيقوم تلقائياً بتحديث العدادات:
-- - زيادة followers_count للمستخدم B
-- - زيادة following_count للمستخدم A

-- ==========================================
-- 7. إلغاء المتابعة (Unfollow User)
-- ==========================================
-- مثال: المستخدم A يلغي متابعة المستخدم B

DELETE FROM follows
WHERE follower_id = 'USER_A_ID' 
  AND following_id = 'USER_B_ID';

-- ملحوظة: الـ Trigger سيقوم تلقائياً بتحديث العدادات:
-- - تقليل followers_count للمستخدم B
-- - تقليل following_count للمستخدم A

-- ==========================================
-- 8. أحدث المتابعات (Recent Followings)
-- ==========================================
-- مثال: جلب آخر 10 أشخاص تابعهم المستخدم

SELECT 
  p.id,
  p.username,
  p.full_name,
  p.avatar_url,
  p.is_verified,
  f.created_at as followed_at
FROM follows f
INNER JOIN profiles p ON p.id = f.following_id
WHERE f.follower_id = 'USER_ID_HERE'
ORDER BY f.created_at DESC
LIMIT 10;

-- ==========================================
-- 9. البحث في قائمة المتابَعين (Search Following)
-- ==========================================
-- مثال: البحث عن مستخدم معين في قائمة المتابَعين

SELECT 
  p.id,
  p.username,
  p.full_name,
  p.avatar_url,
  p.is_verified
FROM follows f
INNER JOIN profiles p ON p.id = f.following_id
WHERE f.follower_id = 'USER_ID_HERE'
  AND (
    p.username ILIKE '%SEARCH_TERM%' 
    OR p.full_name ILIKE '%SEARCH_TERM%'
  )
ORDER BY p.username;

-- ==========================================
-- 10. الأصدقاء المشتركون (Common Following)
-- ==========================================
-- مثال: الحصول على قائمة الأشخاص اللي المستخدم A و B
-- كلاهما يتابعونهم (متابعة مشتركة)

SELECT 
  p.id,
  p.username,
  p.full_name,
  p.avatar_url,
  p.is_verified
FROM follows f1
INNER JOIN follows f2 ON f1.following_id = f2.following_id
INNER JOIN profiles p ON p.id = f1.following_id
WHERE f1.follower_id = 'USER_A_ID'
  AND f2.follower_id = 'USER_B_ID'
ORDER BY p.username;

-- ==========================================
-- 11. اقتراحات المتابعة (Follow Suggestions)
-- ==========================================
-- مثال: اقتراح مستخدمين للمتابعة بناءً على المتابعين المشتركين
-- (الأشخاص اللي أصدقائك بيتابعوهم ولكن أنت لا)

SELECT 
  p.id,
  p.username,
  p.full_name,
  p.avatar_url,
  p.is_verified,
  p.followers_count,
  COUNT(DISTINCT f2.follower_id) as mutual_followers_count
FROM follows f1
INNER JOIN follows f2 ON f2.follower_id = f1.following_id
INNER JOIN profiles p ON p.id = f2.following_id
WHERE f1.follower_id = 'USER_ID_HERE'
  AND f2.following_id != 'USER_ID_HERE'
  AND NOT EXISTS (
    SELECT 1 
    FROM follows f3 
    WHERE f3.follower_id = 'USER_ID_HERE' 
      AND f3.following_id = p.id
  )
GROUP BY p.id, p.username, p.full_name, p.avatar_url, p.is_verified, p.followers_count
ORDER BY mutual_followers_count DESC, p.followers_count DESC
LIMIT 20;

-- ==========================================
-- ملاحظات مهمة
-- ==========================================
-- 
-- 1. استخدم دائماً معاملات (Parameters) بدلاً من القيم المباشرة
--    لتجنب SQL Injection
--
-- 2. الـ Indexes الموجودة على follower_id و following_id
--    تجعل هذه الاستعلامات سريعة جداً
--
-- 3. استخدم LIMIT و OFFSET للـ Pagination في القوائم الطويلة
--
-- 4. الـ Triggers تتعامل تلقائياً مع تحديث العدادات
--    (followers_count و following_count)
--
-- ==========================================
