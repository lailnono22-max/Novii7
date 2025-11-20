-- Novii Bot Accounts Creation Script
-- This script creates 10 test bot accounts with complete data
-- Run this in your Supabase SQL Editor

-- ============================================
-- 1. Create Bot User Profiles
-- ============================================

INSERT INTO profiles (id, username, full_name, bio, avatar_url, location, is_verified, followers_count, following_count, posts_count, created_at)
VALUES
  ('550e8400-e29b-41d4-a716-446655440001', 'bot_aisha_', 'عائشة الروبوت', 'مهتمة بالفوتوغرافيا والسفر ✈️', 'https://api.dicebear.com/7.x/avataaars/svg?seed=aisha', 'الرياض، السعودية', true, 0, 0, 0, NOW()),
  ('550e8400-e29b-41d4-a716-446655440002', 'bot_omar_creative', 'عمر الإبداع', 'مصمم جرافيك وفنان ديجيتال 🎨', 'https://api.dicebear.com/7.x/avataaars/svg?seed=omar', 'جدة، السعودية', true, 0, 0, 0, NOW()),
  ('550e8400-e29b-41d4-a716-446655440003', 'bot_sara_tech', 'سارة تيك', 'مهندسة برمجيات وتقنية 💻', 'https://api.dicebear.com/7.x/avataaars/svg?seed=sara', 'الدمام، السعودية', false, 0, 0, 0, NOW()),
  ('550e8400-e29b-41d4-a716-446655440004', 'bot_fatima_fit', 'فاطمة فيتنس', 'مدربة رياضة واللياقة البدنية 💪', 'https://api.dicebear.com/7.x/avataaars/svg?seed=fatima', 'الكويت', true, 0, 0, 0, NOW()),
  ('550e8400-e29b-41d4-a716-446655440005', 'bot_ahmed_food', 'أحمد الطهي', 'طاهي ومحب للطعام الصحي 🍽️', 'https://api.dicebear.com/7.x/avataaars/svg?seed=ahmed', 'أبوظبي، الإمارات', true, 0, 0, 0, NOW()),
  ('550e8400-e29b-41d4-a716-446655440006', 'bot_leena_books', 'لينا الكتب', 'كاتبة وقارئة نهمة 📚', 'https://api.dicebear.com/7.x/avataaars/svg?seed=leena', 'بيروت، لبنان', false, 0, 0, 0, NOW()),
  ('550e8400-e29b-41d4-a716-446655440007', 'bot_karim_travel', 'كريم الرحلات', 'مغامر ومستكشف العالم 🌍', 'https://api.dicebear.com/7.x/avataaars/svg?seed=karim', 'دبي، الإمارات', true, 0, 0, 0, NOW()),
  ('550e8400-e29b-41d4-a716-446655440008', 'bot_hana_music', 'هناء موسيقى', 'موسيقارة وفنانة 🎵', 'https://api.dicebear.com/7.x/avataaars/svg?seed=hana', 'مصر', false, 0, 0, 0, NOW()),
  ('550e8400-e29b-41d4-a716-446655440009', 'bot_rashid_business', 'راشد أعمال', 'رائد أعمال وملهم 🚀', 'https://api.dicebear.com/7.x/avataaars/svg?seed=rashid', 'الدوحة، قطر', true, 0, 0, 0, NOW()),
  ('550e8400-e29b-41d4-a716-446655440010', 'bot_mona_nature', 'منى الطبيعة', 'مصورة طبيعة وبيئة 🌿', 'https://api.dicebear.com/7.x/avataaars/svg?seed=mona', 'عمّان، الأردن', false, 0, 0, 0, NOW());

-- ============================================
-- 2. Create Posts for Each Bot
-- ============================================

INSERT INTO posts (id, user_id, caption, image_url, likes_count, comments_count, created_at)
VALUES
  -- Aisha's posts
  ('660e8400-e29b-41d4-a716-446655440001', '550e8400-e29b-41d4-a716-446655440001', 'الغروب الجميل في الطريق! 🌅✨', 'https://images.unsplash.com/photo-1495567720989-cebda01913d7?w=500', 125, 18, NOW() - INTERVAL '5 days'),
  ('660e8400-e29b-41d4-a716-446655440002', '550e8400-e29b-41d4-a716-446655440001', 'يوم جميل في السفاري 🦁', 'https://images.unsplash.com/photo-1516426122078-c23e76319801?w=500', 89, 12, NOW() - INTERVAL '3 days'),

  -- Omar's posts
  ('660e8400-e29b-41d4-a716-446655440003', '550e8400-e29b-41d4-a716-446655440002', 'تصميم جديد انتهيت منه للتو 🎨💡', 'https://images.unsplash.com/photo-1561070791-2526d30994b5?w=500', 234, 45, NOW() - INTERVAL '4 days'),
  ('660e8400-e29b-41d4-a716-446655440004', '550e8400-e29b-41d4-a716-446655440002', 'الإبداع لا ينتهي أبداً! 🖌️✨', 'https://images.unsplash.com/photo-1561070791-2526d30994b5?w=500', 178, 32, NOW() - INTERVAL '2 days'),

  -- Sara's posts
  ('660e8400-e29b-41d4-a716-446655440005', '550e8400-e29b-41d4-a716-446655440003', 'الكود النظيف هو الحياة 💻🔧', 'https://images.unsplash.com/photo-1517694712202-14dd9538aa97?w=500', 156, 28, NOW() - INTERVAL '6 days'),
  ('660e8400-e29b-41d4-a716-446655440006', '550e8400-e29b-41d4-a716-446655440003', 'تحديث جديد تم إطلاقه! 🚀', 'https://images.unsplash.com/photo-1517694712202-14dd9538aa97?w=500', 203, 41, NOW() - INTERVAL '1 day'),

  -- Fatima's posts
  ('660e8400-e29b-41d4-a716-446655440007', '550e8400-e29b-41d4-a716-446655440004', 'تمرين الصباح الجديد 💪😤', 'https://images.unsplash.com/photo-1517836357463-d25ddfcbf042?w=500', 312, 67, NOW() - INTERVAL '3 days'),
  ('660e8400-e29b-41d4-a716-446655440008', '550e8400-e29b-41d4-a716-446655440004', 'اليوم بدايتي الجديدة! 🔥', 'https://images.unsplash.com/photo-1461896836934-ffe607ba8211?w=500', 198, 33, NOW() - INTERVAL '1 day'),

  -- Ahmed's posts
  ('660e8400-e29b-41d4-a716-446655440009', '550e8400-e29b-41d4-a716-446655440005', 'وجبة صحية لذيذة جداً! 🥗😋', 'https://images.unsplash.com/photo-1546069901-ba9599a7e63c?w=500', 267, 52, NOW() - INTERVAL '4 days'),
  ('660e8400-e29b-41d4-a716-446655440010', '550e8400-e29b-41d4-a716-446655440005', 'الطبخ فن وعشق 👨‍🍳❤️', 'https://images.unsplash.com/photo-1495521821757-a1efb6729352?w=500', 145, 24, NOW() - INTERVAL '2 days'),

  -- Leena's posts
  ('660e8400-e29b-41d4-a716-446655440011', '550e8400-e29b-41d4-a716-446655440006', 'انتهيت من قراءة كتاب رائع! 📖✨', 'https://images.unsplash.com/photo-1507842217343-583f20270319?w=500', 189, 38, NOW() - INTERVAL '5 days'),
  ('660e8400-e29b-41d4-a716-446655440012', '550e8400-e29b-41d4-a716-446655440006', 'اقرأ يومياً، فكر يومياً 🧠📚', 'https://images.unsplash.com/photo-1524995997946-a1c2e315a42f?w=500', 221, 44, NOW() - INTERVAL '3 days'),

  -- Karim's posts
  ('660e8400-e29b-41d4-a716-446655440013', '550e8400-e29b-41d4-a716-446655440007', 'مغامرة جديدة في الجبال! ⛰️🏕️', 'https://images.unsplash.com/photo-1506905925346-21bda4d32df4?w=500', 356, 71, NOW() - INTERVAL '4 days'),
  ('660e8400-e29b-41d4-a716-446655440014', '550e8400-e29b-41d4-a716-446655440007', 'العالم أجمل من قريب 🌎✨', 'https://images.unsplash.com/photo-1488646953014-85cb44e25828?w=500', 289, 56, NOW() - INTERVAL '2 days'),

  -- Hana's posts
  ('660e8400-e29b-41d4-a716-446655440015', '550e8400-e29b-41d4-a716-446655440008', 'تسجيل جديد للأغنية 🎤🎶', 'https://images.unsplash.com/photo-1514525253161-7a46d19cd819?w=500', 223, 42, NOW() - INTERVAL '3 days'),
  ('660e8400-e29b-41d4-a716-446655440016', '550e8400-e29b-41d4-a716-446655440008', 'الموسيقى هي لغة الروح 💫🎵', 'https://images.unsplash.com/photo-1470225620780-dba8ba36b745?w=500', 167, 31, NOW() - INTERVAL '1 day'),

  -- Rashid's posts
  ('660e8400-e29b-41d4-a716-446655440017', '550e8400-e29b-41d4-a716-446655440009', 'بدء مشروع جديد اليوم! 🚀💼', 'https://images.unsplash.com/photo-1552664730-d307ca884978?w=500', 445, 89, NOW() - INTERVAL '5 days'),
  ('660e8400-e29b-41d4-a716-446655440018', '550e8400-e29b-41d4-a716-446655440009', 'النجاح يبدأ بالتصميم والتنفيذ 💡', 'https://images.unsplash.com/photo-1552664730-d307ca884978?w=500', 312, 63, NOW() - INTERVAL '2 days'),

  -- Mona's posts
  ('660e8400-e29b-41d4-a716-446655440019', '550e8400-e29b-41d4-a716-446655440010', 'جمال الطبيعة في صورة واحدة 🌻📸', 'https://images.unsplash.com/photo-1441974231531-c6227db76b6e?w=500', 278, 51, NOW() - INTERVAL '4 days'),
  ('660e8400-e29b-41d4-a716-446655440020', '550e8400-e29b-41d4-a716-446655440010', 'الأرض أجملها ما نحافظ عليه 🌍💚', 'https://images.unsplash.com/photo-1441974231531-c6227db76b6e?w=500', 198, 35, NOW() - INTERVAL '1 day');

-- ============================================
-- 3. Create Follow Relationships
-- ============================================

INSERT INTO follows (follower_id, following_id, created_at)
VALUES
  -- Bot 1 follows others
  ('550e8400-e29b-41d4-a716-446655440001', '550e8400-e29b-41d4-a716-446655440002', NOW()),
  ('550e8400-e29b-41d4-a716-446655440001', '550e8400-e29b-41d4-a716-446655440004', NOW()),
  ('550e8400-e29b-41d4-a716-446655440001', '550e8400-e29b-41d4-a716-446655440007', NOW()),

  -- Bot 2 follows others
  ('550e8400-e29b-41d4-a716-446655440002', '550e8400-e29b-41d4-a716-446655440001', NOW()),
  ('550e8400-e29b-41d4-a716-446655440002', '550e8400-e29b-41d4-a716-446655440003', NOW()),
  ('550e8400-e29b-41d4-a716-446655440002', '550e8400-e29b-41d4-a716-446655440005', NOW()),

  -- Bot 3 follows others
  ('550e8400-e29b-41d4-a716-446655440003', '550e8400-e29b-41d4-a716-446655440002', NOW()),
  ('550e8400-e29b-41d4-a716-446655440003', '550e8400-e29b-41d4-a716-446655440004', NOW()),
  ('550e8400-e29b-41d4-a716-446655440003', '550e8400-e29b-41d4-a716-446655440009', NOW()),

  -- Bot 4 follows others
  ('550e8400-e29b-41d4-a716-446655440004', '550e8400-e29b-41d4-a716-446655440001', NOW()),
  ('550e8400-e29b-41d4-a716-446655440004', '550e8400-e29b-41d4-a716-446655440005', NOW()),
  ('550e8400-e29b-41d4-a716-446655440004', '550e8400-e29b-41d4-a716-446655440008', NOW()),

  -- Bot 5 follows others
  ('550e8400-e29b-41d4-a716-446655440005', '550e8400-e29b-41d4-a716-446655440002', NOW()),
  ('550e8400-e29b-41d4-a716-446655440005', '550e8400-e29b-41d4-a716-446655440004', NOW()),
  ('550e8400-e29b-41d4-a716-446655440005', '550e8400-e29b-41d4-a716-446655440006', NOW()),

  -- Bot 6 follows others
  ('550e8400-e29b-41d4-a716-446655440006', '550e8400-e29b-41d4-a716-446655440001', NOW()),
  ('550e8400-e29b-41d4-a716-446655440006', '550e8400-e29b-41d4-a716-446655440007', NOW()),
  ('550e8400-e29b-41d4-a716-446655440006', '550e8400-e29b-41d4-a716-446655440009', NOW()),

  -- Bot 7 follows others
  ('550e8400-e29b-41d4-a716-446655440007', '550e8400-e29b-41d4-a716-446655440002', NOW()),
  ('550e8400-e29b-41d4-a716-446655440007', '550e8400-e29b-41d4-a716-446655440003', NOW()),
  ('550e8400-e29b-41d4-a716-446655440007', '550e8400-e29b-41d4-a716-446655440010', NOW()),

  -- Bot 8 follows others
  ('550e8400-e29b-41d4-a716-446655440008', '550e8400-e29b-41d4-a716-446655440001', NOW()),
  ('550e8400-e29b-41d4-a716-446655440008', '550e8400-e29b-41d4-a716-446655440004', NOW()),
  ('550e8400-e29b-41d4-a716-446655440008', '550e8400-e29b-41d4-a716-446655440005', NOW()),

  -- Bot 9 follows others
  ('550e8400-e29b-41d4-a716-446655440009', '550e8400-e29b-41d4-a716-446655440002', NOW()),
  ('550e8400-e29b-41d4-a716-446655440009', '550e8400-e29b-41d4-a716-446655440007', NOW()),
  ('550e8400-e29b-41d4-a716-446655440009', '550e8400-e29b-41d4-a716-446655440008', NOW()),

  -- Bot 10 follows others
  ('550e8400-e29b-41d4-a716-446655440010', '550e8400-e29b-41d4-a716-446655440001', NOW()),
  ('550e8400-e29b-41d4-a716-446655440010', '550e8400-e29b-41d4-a716-446655440005', NOW()),
  ('550e8400-e29b-41d4-a716-446655440010', '550e8400-e29b-41d4-a716-446655440009', NOW());

-- ============================================
-- 4. Update Follower/Following Counts
-- ============================================

-- Update followers count for each profile
UPDATE profiles SET followers_count = (SELECT COUNT(*) FROM follows WHERE following_id = profiles.id);

-- Update following count for each profile
UPDATE profiles SET following_count = (SELECT COUNT(*) FROM follows WHERE follower_id = profiles.id);

-- Update posts count for each profile
UPDATE profiles SET posts_count = (SELECT COUNT(*) FROM posts WHERE user_id = profiles.id);

-- ============================================
-- Verification Queries
-- ============================================

-- View all bot accounts
SELECT username, full_name, followers_count, following_count, posts_count FROM profiles 
WHERE username LIKE 'bot_%' 
ORDER BY followers_count DESC;

-- View all bot posts
SELECT p.id, pr.username, p.caption, p.likes_count, p.comments_count, p.created_at 
FROM posts p
JOIN profiles pr ON p.user_id = pr.id
WHERE pr.username LIKE 'bot_%'
ORDER BY p.created_at DESC;

-- View all follow relationships
SELECT 
  f1.username as "من يتابع",
  f2.username as "يتابع",
  f.created_at
FROM follows
JOIN profiles f1 ON follows.follower_id = f1.id
JOIN profiles f2 ON follows.following_id = f2.id
WHERE f1.username LIKE 'bot_%'
ORDER BY f.created_at DESC;
