-- ==========================================
-- جدول المتابعات (Follows Table)
-- ==========================================
-- هذا الجدول يخزن العلاقات بين المستخدمين (من يتابع من)
-- follower_id: المستخدم الذي يتابع (الشخص اللي عمل Follow)
-- following_id: المستخدم الذي يتم متابعته (الشخص اللي اتعمله Follow)
-- ==========================================

-- إنشاء جدول المتابعات
CREATE TABLE IF NOT EXISTS follows (
  id UUID DEFAULT uuid_generate_v4() PRIMARY KEY,
  follower_id UUID REFERENCES profiles(id) ON DELETE CASCADE NOT NULL,
  following_id UUID REFERENCES profiles(id) ON DELETE CASCADE NOT NULL,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
  UNIQUE(follower_id, following_id),
  CHECK (follower_id != following_id)
);

-- ==========================================
-- Indexes للأداء
-- ==========================================

-- Index لتسريع البحث عن المتابعين (Followers) لمستخدم معين
CREATE INDEX IF NOT EXISTS idx_follows_follower_id ON follows(follower_id);

-- Index لتسريع البحث عن المتابَعين (Following) لمستخدم معين
CREATE INDEX IF NOT EXISTS idx_follows_following_id ON follows(following_id);

-- ==========================================
-- Row Level Security (RLS) Policies
-- ==========================================

-- تفعيل Row Level Security
ALTER TABLE follows ENABLE ROW LEVEL SECURITY;

-- حذف الـ policies القديمة لو موجودة
DROP POLICY IF EXISTS "Follows are viewable by everyone" ON follows;
DROP POLICY IF EXISTS "Users can follow others" ON follows;
DROP POLICY IF EXISTS "Users can unfollow" ON follows;

-- Policy: السماح لجميع المستخدمين بمشاهدة علاقات المتابعة
CREATE POLICY "Follows are viewable by everyone" ON follows
  FOR SELECT USING (true);

-- Policy: السماح للمستخدم بمتابعة مستخدمين آخرين
-- (المستخدم يجب أن يكون هو follower_id)
CREATE POLICY "Users can follow others" ON follows
  FOR INSERT WITH CHECK (auth.uid() = follower_id);

-- Policy: السماح للمستخدم بإلغاء المتابعة
-- (المستخدم يجب أن يكون هو follower_id)
CREATE POLICY "Users can unfollow" ON follows
  FOR DELETE USING (auth.uid() = follower_id);

-- ==========================================
-- شرح البنية
-- ==========================================
-- مثال: إذا كان المستخدم A يتابع المستخدم B
-- follower_id = A.id (الشخص اللي بيتابع)
-- following_id = B.id (الشخص اللي بيتعمله متابعة)
--
-- للحصول على قائمة متابعي المستخدم B (Followers):
-- SELECT * FROM follows WHERE following_id = B.id
--
-- للحصول على قائمة المتابَعين للمستخدم A (Following):
-- SELECT * FROM follows WHERE follower_id = A.id
-- ==========================================

-- ==========================================
-- Triggers لتحديث العدادات تلقائياً
-- ==========================================

-- حذف الـ triggers القديمة لو موجودة
DROP TRIGGER IF EXISTS trigger_increment_followers_count ON follows;
DROP TRIGGER IF EXISTS trigger_decrement_followers_count ON follows;

-- Trigger لزيادة عدد المتابعين عند المتابعة
CREATE OR REPLACE FUNCTION increment_followers_count()
RETURNS TRIGGER AS $$
BEGIN
  UPDATE profiles 
  SET followers_count = followers_count + 1 
  WHERE id = NEW.following_id;
  
  UPDATE profiles 
  SET following_count = following_count + 1 
  WHERE id = NEW.follower_id;
  
  RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER trigger_increment_followers_count
AFTER INSERT ON follows
FOR EACH ROW
EXECUTE FUNCTION increment_followers_count();

-- Trigger لتقليل عدد المتابعين عند إلغاء المتابعة
CREATE OR REPLACE FUNCTION decrement_followers_count()
RETURNS TRIGGER AS $$
BEGIN
  UPDATE profiles 
  SET followers_count = GREATEST(0, followers_count - 1) 
  WHERE id = OLD.following_id;
  
  UPDATE profiles 
  SET following_count = GREATEST(0, following_count - 1) 
  WHERE id = OLD.follower_id;
  
  RETURN OLD;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER trigger_decrement_followers_count
AFTER DELETE ON follows
FOR EACH ROW
EXECUTE FUNCTION decrement_followers_count();
