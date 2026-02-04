/*
  # Netomari システム - コアスキーマ作成

  ## 概要
  車中泊キャンピングカーコミュニティサイトの基本スキーマを作成します。

  ## 新規テーブル

  ### 1. users（ユーザー）
  - `id` (uuid, primary key) - Supabase Auth UIDと連携
  - `email` (text, unique) - メールアドレス
  - `first_name` (text) - 名
  - `last_name` (text) - 姓
  - `phone_number` (text) - 電話番号
  - `date_of_birth` (date) - 生年月日
  - `postal_code` (text) - 郵便番号
  - `prefecture` (text) - 都道府県
  - `city` (text) - 市区町村
  - `address_line` (text) - 番地
  - `building` (text) - 建物名
  - `role` (text) - ユーザー種別（Admin/Staff/Partners/Members）
  - `rank` (text) - 会員ランク（Bronze/Silver/Gold/Platinum）
  - `created_at` (timestamptz)
  - `updated_at` (timestamptz)

  ### 2. vehicles（車両マスタ）
  - `id` (uuid, primary key)
  - `name` (text) - 車両名
  - `type` (text) - 車両タイプ
  - `manufacturer` (text) - メーカー
  - `year` (int) - 年式
  - `price` (decimal) - 価格
  - `description` (text) - 説明
  - `specs` (jsonb) - 仕様
  - `features` (jsonb) - 特徴
  - `images` (jsonb) - 画像
  - `status` (text) - ステータス
  - `created_at` (timestamptz)
  - `updated_at` (timestamptz)

  ### 3. rental_vehicles（レンタル車両）
  - `id` (uuid, primary key)
  - `vehicle_id` (uuid, foreign key) - 車両ID
  - `location` (text) - 場所
  - `price_per_day` (decimal) - 1日あたり料金
  - `available_dates` (jsonb) - 利用可能日
  - `unavailable_dates` (jsonb) - 利用不可日
  - `maintenance_dates` (jsonb) - メンテナンス日
  - `status` (text) - ステータス（Available/OnRent/Returned/Maintenance）
  - `options` (jsonb) - オプション
  - `created_at` (timestamptz)
  - `updated_at` (timestamptz)

  ### 4. reservations（予約）
  - `id` (uuid, primary key)
  - `user_id` (uuid, foreign key) - ユーザーID
  - `rental_vehicle_id` (uuid, foreign key) - レンタル車両ID
  - `start_date` (date) - 開始日
  - `end_date` (date) - 終了日
  - `days` (int) - 日数
  - `status` (text) - ステータス（Pending/Confirmed/Cancelled/Completed）
  - `subtotal` (decimal) - 小計
  - `tax` (decimal) - 税
  - `total` (decimal) - 合計
  - `options` (jsonb) - オプション
  - `payment_method` (text) - 支払い方法
  - `payment_status` (text) - 支払いステータス
  - `created_at` (timestamptz)
  - `updated_at` (timestamptz)

  ### 5. stories（投稿・体験記）
  - `id` (uuid, primary key)
  - `author_id` (uuid, foreign key) - 投稿者ID
  - `title` (text) - タイトル
  - `content` (text) - 本文
  - `excerpt` (text) - 抜粋
  - `cover_image` (text) - カバー画像URL
  - `location` (text) - 場所
  - `latitude` (decimal) - 緯度（寄り道ルート用）
  - `longitude` (decimal) - 経度（寄り道ルート用）
  - `tags` (jsonb) - タグ
  - `status` (text) - ステータス（Draft/Published/Archived）
  - `likes` (int, default 0) - いいね数
  - `views` (int, default 0) - 閲覧数
  - `published_at` (timestamptz) - 公開日時
  - `created_at` (timestamptz)
  - `updated_at` (timestamptz)

  ### 6. story_likes（いいね）
  - `id` (uuid, primary key)
  - `story_id` (uuid, foreign key) - 投稿ID
  - `user_id` (uuid, foreign key) - ユーザーID
  - `created_at` (timestamptz)
  - unique(story_id, user_id) - 1投稿1ユーザー1回

  ### 7. story_questions（投稿への質問）
  - `id` (uuid, primary key)
  - `story_id` (uuid, foreign key) - 投稿ID
  - `user_id` (uuid, foreign key) - 質問者ID
  - `content` (text) - 質問内容
  - `created_at` (timestamptz)
  - `updated_at` (timestamptz)

  ### 8. story_answers（質問への回答）
  - `id` (uuid, primary key)
  - `question_id` (uuid, foreign key) - 質問ID
  - `user_id` (uuid, foreign key) - 回答者ID
  - `content` (text) - 回答内容
  - `created_at` (timestamptz)
  - `updated_at` (timestamptz)

  ### 9. partners（協力店）
  - `id` (uuid, primary key)
  - `name` (text) - 店舗名
  - `type` (text) - タイプ（RVPark/Restaurant/GasStation/Tourist/Other）
  - `description` (text) - 説明
  - `address` (text) - 住所
  - `latitude` (decimal) - 緯度
  - `longitude` (decimal) - 経度
  - `contact` (jsonb) - 連絡先
  - `images` (jsonb) - 画像
  - `facilities` (jsonb) - 設備
  - `pricing` (jsonb) - 料金
  - `rating` (decimal) - 評価
  - `review_count` (int, default 0) - レビュー数
  - `opening_hours` (jsonb) - 営業時間
  - `created_at` (timestamptz)
  - `updated_at` (timestamptz)

  ### 10. partner_favorites（お気に入り）
  - `id` (uuid, primary key)
  - `user_id` (uuid, foreign key) - ユーザーID
  - `partner_id` (uuid, foreign key) - 協力店ID
  - `created_at` (timestamptz)
  - unique(user_id, partner_id)

  ### 11. reviews（レビュー）
  - `id` (uuid, primary key)
  - `target_type` (text) - 対象タイプ（Vehicle/RentalVehicle/Partner/Activity）
  - `target_id` (uuid) - 対象ID
  - `author_id` (uuid, foreign key) - 投稿者ID
  - `rating` (int) - 評価（1-5）
  - `title` (text) - タイトル
  - `content` (text) - 内容
  - `pros` (jsonb) - 良い点
  - `cons` (jsonb) - 悪い点
  - `images` (jsonb) - 画像
  - `helpful` (int, default 0) - 参考になった数
  - `created_at` (timestamptz)
  - `updated_at` (timestamptz)

  ### 12. review_helpfuls（参考になった）
  - `id` (uuid, primary key)
  - `review_id` (uuid, foreign key) - レビューID
  - `user_id` (uuid, foreign key) - ユーザーID
  - `created_at` (timestamptz)
  - unique(review_id, user_id)

  ### 13. notifications（通知）
  - `id` (uuid, primary key)
  - `user_id` (uuid, foreign key) - ユーザーID
  - `type` (text) - 通知タイプ
  - `message` (text) - メッセージ
  - `read_at` (timestamptz) - 既読日時
  - `story_id` (uuid) - 投稿ID（任意）
  - `question_id` (uuid) - 質問ID（任意）
  - `answer_id` (uuid) - 回答ID（任意）
  - `created_at` (timestamptz)

  ### 14. activities（アクティビティ）
  - `id` (uuid, primary key)
  - `name` (text) - アクティビティ名
  - `description` (text) - 説明
  - `price` (decimal) - 価格
  - `price_type` (text) - 価格タイプ（PerPerson/PerGroup等）
  - `duration` (text) - 所要時間
  - `location` (text) - 場所
  - `provider` (text) - 提供者
  - `start_date` (date) - 開始日
  - `end_date` (date) - 終了日
  - `min_participants` (int) - 最少参加人数
  - `max_participants` (int) - 最大参加人数
  - `images` (jsonb) - 画像
  - `tags` (jsonb) - タグ
  - `included` (jsonb) - 含まれるもの
  - `requirements` (jsonb) - 必要条件
  - `status` (text) - ステータス
  - `created_at` (timestamptz)
  - `updated_at` (timestamptz)

  ## セキュリティ
  - 全テーブルにRLSを有効化
  - 認証済みユーザーのみアクセス可能（公開データは個別にポリシー設定）
*/

-- Users table
CREATE TABLE IF NOT EXISTS users (
  id uuid PRIMARY KEY DEFAULT auth.uid(),
  email text UNIQUE NOT NULL,
  first_name text,
  last_name text,
  phone_number text,
  date_of_birth date,
  postal_code text,
  prefecture text,
  city text,
  address_line text,
  building text,
  role text NOT NULL DEFAULT 'Members' CHECK (role IN ('Admin', 'Staff', 'Partners', 'Members')),
  rank text NOT NULL DEFAULT 'Bronze' CHECK (rank IN ('Bronze', 'Silver', 'Gold', 'Platinum')),
  created_at timestamptz DEFAULT now(),
  updated_at timestamptz DEFAULT now()
);

ALTER TABLE users ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Users can read own data"
  ON users FOR SELECT
  TO authenticated
  USING (auth.uid() = id);

CREATE POLICY "Users can update own data"
  ON users FOR UPDATE
  TO authenticated
  USING (auth.uid() = id)
  WITH CHECK (auth.uid() = id);

CREATE POLICY "Admins can read all users"
  ON users FOR SELECT
  TO authenticated
  USING (
    EXISTS (
      SELECT 1 FROM users
      WHERE id = auth.uid() AND role = 'Admin'
    )
  );

-- Vehicles table
CREATE TABLE IF NOT EXISTS vehicles (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  name text NOT NULL,
  type text,
  manufacturer text,
  year int,
  price decimal(10,2),
  description text,
  specs jsonb DEFAULT '{}'::jsonb,
  features jsonb DEFAULT '{}'::jsonb,
  images jsonb DEFAULT '[]'::jsonb,
  status text DEFAULT 'Available',
  created_at timestamptz DEFAULT now(),
  updated_at timestamptz DEFAULT now()
);

ALTER TABLE vehicles ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Anyone can read vehicles"
  ON vehicles FOR SELECT
  TO authenticated
  USING (true);

CREATE POLICY "Admins and Staff can manage vehicles"
  ON vehicles FOR ALL
  TO authenticated
  USING (
    EXISTS (
      SELECT 1 FROM users
      WHERE id = auth.uid() AND role IN ('Admin', 'Staff')
    )
  );

-- Rental Vehicles table
CREATE TABLE IF NOT EXISTS rental_vehicles (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  vehicle_id uuid REFERENCES vehicles(id) ON DELETE CASCADE,
  location text,
  price_per_day decimal(10,2) NOT NULL,
  available_dates jsonb DEFAULT '[]'::jsonb,
  unavailable_dates jsonb DEFAULT '[]'::jsonb,
  maintenance_dates jsonb DEFAULT '[]'::jsonb,
  status text DEFAULT 'Available' CHECK (status IN ('Available', 'OnRent', 'Returned', 'Maintenance')),
  options jsonb DEFAULT '{}'::jsonb,
  created_at timestamptz DEFAULT now(),
  updated_at timestamptz DEFAULT now()
);

ALTER TABLE rental_vehicles ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Anyone can read rental vehicles"
  ON rental_vehicles FOR SELECT
  TO authenticated
  USING (true);

CREATE POLICY "Admins and Staff can manage rental vehicles"
  ON rental_vehicles FOR ALL
  TO authenticated
  USING (
    EXISTS (
      SELECT 1 FROM users
      WHERE id = auth.uid() AND role IN ('Admin', 'Staff')
    )
  );

-- Reservations table
CREATE TABLE IF NOT EXISTS reservations (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id uuid REFERENCES users(id) ON DELETE CASCADE,
  rental_vehicle_id uuid REFERENCES rental_vehicles(id) ON DELETE CASCADE,
  start_date date NOT NULL,
  end_date date NOT NULL,
  days int NOT NULL,
  status text DEFAULT 'Pending' CHECK (status IN ('Pending', 'Confirmed', 'Cancelled', 'Completed')),
  subtotal decimal(10,2) NOT NULL,
  tax decimal(10,2) DEFAULT 0,
  total decimal(10,2) NOT NULL,
  options jsonb DEFAULT '{}'::jsonb,
  payment_method text,
  payment_status text,
  created_at timestamptz DEFAULT now(),
  updated_at timestamptz DEFAULT now()
);

ALTER TABLE reservations ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Users can read own reservations"
  ON reservations FOR SELECT
  TO authenticated
  USING (auth.uid() = user_id);

CREATE POLICY "Users can create reservations"
  ON reservations FOR INSERT
  TO authenticated
  WITH CHECK (auth.uid() = user_id);

CREATE POLICY "Users can update own reservations"
  ON reservations FOR UPDATE
  TO authenticated
  USING (auth.uid() = user_id)
  WITH CHECK (auth.uid() = user_id);

CREATE POLICY "Admins and Staff can manage all reservations"
  ON reservations FOR ALL
  TO authenticated
  USING (
    EXISTS (
      SELECT 1 FROM users
      WHERE id = auth.uid() AND role IN ('Admin', 'Staff')
    )
  );

-- Stories table
CREATE TABLE IF NOT EXISTS stories (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  author_id uuid REFERENCES users(id) ON DELETE CASCADE,
  title text NOT NULL,
  content text NOT NULL,
  excerpt text,
  cover_image text,
  location text,
  latitude decimal(10,7),
  longitude decimal(10,7),
  tags jsonb DEFAULT '[]'::jsonb,
  status text DEFAULT 'Draft' CHECK (status IN ('Draft', 'Published', 'Archived')),
  likes int DEFAULT 0,
  views int DEFAULT 0,
  published_at timestamptz,
  created_at timestamptz DEFAULT now(),
  updated_at timestamptz DEFAULT now()
);

ALTER TABLE stories ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Anyone can read published stories"
  ON stories FOR SELECT
  TO authenticated
  USING (status = 'Published' OR author_id = auth.uid());

CREATE POLICY "Users can create own stories"
  ON stories FOR INSERT
  TO authenticated
  WITH CHECK (auth.uid() = author_id);

CREATE POLICY "Users can update own stories"
  ON stories FOR UPDATE
  TO authenticated
  USING (auth.uid() = author_id)
  WITH CHECK (auth.uid() = author_id);

CREATE POLICY "Users can delete own stories"
  ON stories FOR DELETE
  TO authenticated
  USING (auth.uid() = author_id);

CREATE POLICY "Admins and Staff can manage all stories"
  ON stories FOR ALL
  TO authenticated
  USING (
    EXISTS (
      SELECT 1 FROM users
      WHERE id = auth.uid() AND role IN ('Admin', 'Staff')
    )
  );

-- Story Likes table
CREATE TABLE IF NOT EXISTS story_likes (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  story_id uuid REFERENCES stories(id) ON DELETE CASCADE,
  user_id uuid REFERENCES users(id) ON DELETE CASCADE,
  created_at timestamptz DEFAULT now(),
  UNIQUE(story_id, user_id)
);

ALTER TABLE story_likes ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Anyone can read likes"
  ON story_likes FOR SELECT
  TO authenticated
  USING (true);

CREATE POLICY "Users can create likes"
  ON story_likes FOR INSERT
  TO authenticated
  WITH CHECK (auth.uid() = user_id);

CREATE POLICY "Users can delete own likes"
  ON story_likes FOR DELETE
  TO authenticated
  USING (auth.uid() = user_id);

-- Story Questions table
CREATE TABLE IF NOT EXISTS story_questions (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  story_id uuid REFERENCES stories(id) ON DELETE CASCADE,
  user_id uuid REFERENCES users(id) ON DELETE CASCADE,
  content text NOT NULL,
  created_at timestamptz DEFAULT now(),
  updated_at timestamptz DEFAULT now()
);

ALTER TABLE story_questions ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Anyone can read questions"
  ON story_questions FOR SELECT
  TO authenticated
  USING (true);

CREATE POLICY "Users can create questions"
  ON story_questions FOR INSERT
  TO authenticated
  WITH CHECK (auth.uid() = user_id);

CREATE POLICY "Users can update own questions"
  ON story_questions FOR UPDATE
  TO authenticated
  USING (auth.uid() = user_id)
  WITH CHECK (auth.uid() = user_id);

CREATE POLICY "Users can delete own questions"
  ON story_questions FOR DELETE
  TO authenticated
  USING (auth.uid() = user_id);

-- Story Answers table
CREATE TABLE IF NOT EXISTS story_answers (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  question_id uuid REFERENCES story_questions(id) ON DELETE CASCADE,
  user_id uuid REFERENCES users(id) ON DELETE CASCADE,
  content text NOT NULL,
  created_at timestamptz DEFAULT now(),
  updated_at timestamptz DEFAULT now()
);

ALTER TABLE story_answers ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Anyone can read answers"
  ON story_answers FOR SELECT
  TO authenticated
  USING (true);

CREATE POLICY "Users can create answers"
  ON story_answers FOR INSERT
  TO authenticated
  WITH CHECK (auth.uid() = user_id);

CREATE POLICY "Users can update own answers"
  ON story_answers FOR UPDATE
  TO authenticated
  USING (auth.uid() = user_id)
  WITH CHECK (auth.uid() = user_id);

CREATE POLICY "Users can delete own answers"
  ON story_answers FOR DELETE
  TO authenticated
  USING (auth.uid() = user_id);

-- Partners table
CREATE TABLE IF NOT EXISTS partners (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  name text NOT NULL,
  type text CHECK (type IN ('RVPark', 'Restaurant', 'GasStation', 'Tourist', 'Other')),
  description text,
  address text,
  latitude decimal(10,7),
  longitude decimal(10,7),
  contact jsonb DEFAULT '{}'::jsonb,
  images jsonb DEFAULT '[]'::jsonb,
  facilities jsonb DEFAULT '{}'::jsonb,
  pricing jsonb DEFAULT '{}'::jsonb,
  rating decimal(3,2) DEFAULT 0,
  review_count int DEFAULT 0,
  opening_hours jsonb DEFAULT '{}'::jsonb,
  created_at timestamptz DEFAULT now(),
  updated_at timestamptz DEFAULT now()
);

ALTER TABLE partners ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Anyone can read partners"
  ON partners FOR SELECT
  TO authenticated
  USING (true);

CREATE POLICY "Admins and Staff can manage partners"
  ON partners FOR ALL
  TO authenticated
  USING (
    EXISTS (
      SELECT 1 FROM users
      WHERE id = auth.uid() AND role IN ('Admin', 'Staff')
    )
  );

-- Partner Favorites table
CREATE TABLE IF NOT EXISTS partner_favorites (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id uuid REFERENCES users(id) ON DELETE CASCADE,
  partner_id uuid REFERENCES partners(id) ON DELETE CASCADE,
  created_at timestamptz DEFAULT now(),
  UNIQUE(user_id, partner_id)
);

ALTER TABLE partner_favorites ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Users can read own favorites"
  ON partner_favorites FOR SELECT
  TO authenticated
  USING (auth.uid() = user_id);

CREATE POLICY "Users can create favorites"
  ON partner_favorites FOR INSERT
  TO authenticated
  WITH CHECK (auth.uid() = user_id);

CREATE POLICY "Users can delete own favorites"
  ON partner_favorites FOR DELETE
  TO authenticated
  USING (auth.uid() = user_id);

-- Reviews table
CREATE TABLE IF NOT EXISTS reviews (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  target_type text NOT NULL CHECK (target_type IN ('Vehicle', 'RentalVehicle', 'Partner', 'Activity')),
  target_id uuid NOT NULL,
  author_id uuid REFERENCES users(id) ON DELETE CASCADE,
  rating int NOT NULL CHECK (rating >= 1 AND rating <= 5),
  title text,
  content text NOT NULL,
  pros jsonb DEFAULT '[]'::jsonb,
  cons jsonb DEFAULT '[]'::jsonb,
  images jsonb DEFAULT '[]'::jsonb,
  helpful int DEFAULT 0,
  created_at timestamptz DEFAULT now(),
  updated_at timestamptz DEFAULT now()
);

ALTER TABLE reviews ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Anyone can read reviews"
  ON reviews FOR SELECT
  TO authenticated
  USING (true);

CREATE POLICY "Users can create reviews"
  ON reviews FOR INSERT
  TO authenticated
  WITH CHECK (auth.uid() = author_id);

CREATE POLICY "Users can update own reviews"
  ON reviews FOR UPDATE
  TO authenticated
  USING (auth.uid() = author_id)
  WITH CHECK (auth.uid() = author_id);

CREATE POLICY "Users can delete own reviews"
  ON reviews FOR DELETE
  TO authenticated
  USING (auth.uid() = author_id);

-- Review Helpfuls table
CREATE TABLE IF NOT EXISTS review_helpfuls (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  review_id uuid REFERENCES reviews(id) ON DELETE CASCADE,
  user_id uuid REFERENCES users(id) ON DELETE CASCADE,
  created_at timestamptz DEFAULT now(),
  UNIQUE(review_id, user_id)
);

ALTER TABLE review_helpfuls ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Anyone can read helpfuls"
  ON review_helpfuls FOR SELECT
  TO authenticated
  USING (true);

CREATE POLICY "Users can create helpfuls"
  ON review_helpfuls FOR INSERT
  TO authenticated
  WITH CHECK (auth.uid() = user_id);

CREATE POLICY "Users can delete own helpfuls"
  ON review_helpfuls FOR DELETE
  TO authenticated
  USING (auth.uid() = user_id);

-- Notifications table
CREATE TABLE IF NOT EXISTS notifications (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id uuid REFERENCES users(id) ON DELETE CASCADE,
  type text NOT NULL,
  message text NOT NULL,
  read_at timestamptz,
  story_id uuid,
  question_id uuid,
  answer_id uuid,
  created_at timestamptz DEFAULT now()
);

ALTER TABLE notifications ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Users can read own notifications"
  ON notifications FOR SELECT
  TO authenticated
  USING (auth.uid() = user_id);

CREATE POLICY "Users can update own notifications"
  ON notifications FOR UPDATE
  TO authenticated
  USING (auth.uid() = user_id)
  WITH CHECK (auth.uid() = user_id);

-- Activities table
CREATE TABLE IF NOT EXISTS activities (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  name text NOT NULL,
  description text,
  price decimal(10,2),
  price_type text,
  duration text,
  location text,
  provider text,
  start_date date,
  end_date date,
  min_participants int,
  max_participants int,
  images jsonb DEFAULT '[]'::jsonb,
  tags jsonb DEFAULT '[]'::jsonb,
  included jsonb DEFAULT '[]'::jsonb,
  requirements jsonb DEFAULT '[]'::jsonb,
  status text DEFAULT 'Active',
  created_at timestamptz DEFAULT now(),
  updated_at timestamptz DEFAULT now()
);

ALTER TABLE activities ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Anyone can read activities"
  ON activities FOR SELECT
  TO authenticated
  USING (true);

CREATE POLICY "Admins and Staff can manage activities"
  ON activities FOR ALL
  TO authenticated
  USING (
    EXISTS (
      SELECT 1 FROM users
      WHERE id = auth.uid() AND role IN ('Admin', 'Staff')
    )
  );

-- Create indexes for better query performance
CREATE INDEX IF NOT EXISTS idx_stories_author ON stories(author_id);
CREATE INDEX IF NOT EXISTS idx_stories_status ON stories(status);
CREATE INDEX IF NOT EXISTS idx_stories_published ON stories(published_at DESC);
CREATE INDEX IF NOT EXISTS idx_stories_location ON stories(latitude, longitude) WHERE latitude IS NOT NULL AND longitude IS NOT NULL;
CREATE INDEX IF NOT EXISTS idx_story_likes_story ON story_likes(story_id);
CREATE INDEX IF NOT EXISTS idx_story_questions_story ON story_questions(story_id);
CREATE INDEX IF NOT EXISTS idx_story_answers_question ON story_answers(question_id);
CREATE INDEX IF NOT EXISTS idx_reservations_user ON reservations(user_id);
CREATE INDEX IF NOT EXISTS idx_reservations_rental ON reservations(rental_vehicle_id);
CREATE INDEX IF NOT EXISTS idx_partners_location ON partners(latitude, longitude);
CREATE INDEX IF NOT EXISTS idx_reviews_target ON reviews(target_type, target_id);
CREATE INDEX IF NOT EXISTS idx_notifications_user ON notifications(user_id, created_at DESC);