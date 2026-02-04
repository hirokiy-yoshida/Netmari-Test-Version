/*
  # サンプルデータ追加

  ## 概要
  デモンストレーション用のサンプルデータを追加します。

  ## 追加データ
  - 車両情報（3台）
  - 協力店（5店舗）
  - サンプル体験記（2件）※ユーザー登録後に使用可能

  ## 注意
  本番環境では削除してください
*/

-- Sample Vehicles
INSERT INTO vehicles (name, type, manufacturer, year, price, description, status) VALUES
('キャンパー デラックス', 'キャブコン', 'トヨタ', 2023, 8500000, '広々とした車内空間で快適な車中泊が楽しめます。家族での旅行に最適なモデルです。', 'Available'),
('コンパクト キャンパー', 'バンコン', '日産', 2024, 4200000, '街乗りもしやすいコンパクトサイズ。初めてのキャンピングカーにおすすめです。', 'Available'),
('ラグジュアリー RV', 'キャブコン', 'フィアット', 2023, 12000000, '最高級の設備を備えた贅沢なキャンピングカー。長期旅行も快適に過ごせます。', 'Available');

-- Sample Rental Vehicles
INSERT INTO rental_vehicles (vehicle_id, location, price_per_day, status) 
SELECT id, '東京都渋谷区', 25000, 'Available' 
FROM vehicles 
WHERE name = 'キャンパー デラックス'
LIMIT 1;

INSERT INTO rental_vehicles (vehicle_id, location, price_per_day, status) 
SELECT id, '大阪府大阪市', 15000, 'Available' 
FROM vehicles 
WHERE name = 'コンパクト キャンパー'
LIMIT 1;

-- Sample Partners
INSERT INTO partners (name, type, description, address, latitude, longitude, rating, review_count) VALUES
('道の駅 富士', 'RVPark', '富士山の麓にある道の駅。広い駐車場と充実した設備で車中泊に最適です。', '静岡県富士市', 35.1617, 138.6765, 4.5, 128),
('温泉の里 湯けむり', 'RVPark', '天然温泉が楽しめるRVパーク。24時間利用可能な温泉施設が魅力です。', '長野県松本市', 36.2048, 137.9723, 4.8, 95),
('海辺のカフェ マリン', 'Restaurant', '新鮮な海の幸が味わえるカフェレストラン。テラス席からの眺めが最高です。', '神奈川県鎌倉市', 35.3192, 139.5466, 4.3, 67),
('給油ステーション サンライズ', 'GasStation', 'キャンピングカーにも対応した大型給油ステーション。24時間営業で便利です。', '埼玉県さいたま市', 35.8617, 139.6455, 4.0, 42),
('絶景展望台 スカイビュー', 'Tourist', '標高1200mの展望台から360度のパノラマビュー。日の出・日の入りが絶景です。', '山梨県南都留郡', 35.4825, 138.9288, 4.7, 213);

-- Note: Stories require a user_id, so they should be created after user registration
-- The following is a template for adding sample stories after authentication is set up

/*
-- Sample Stories (to be added after user creation)
INSERT INTO stories (author_id, title, content, excerpt, location, latitude, longitude, status, likes, views, published_at) VALUES
('[USER_ID]', '初めての車中泊体験記', '念願のキャンピングカーで初めての車中泊に挑戦しました。道の駅での一泊は想像以上に快適で、朝日を見ながらのコーヒーが最高でした。準備していったアウトドアギアも大活躍。次回は温泉付きのRVパークに泊まってみたいです。', '初めての車中泊は道の駅で。快適な一夜を過ごすことができました。', '静岡県富士市', 35.1617, 138.6765, 'Published', 24, 156, NOW()),
('[USER_ID]', '富士山一周の旅', '4日間かけて富士山を一周する旅に出ました。各地の協力店や道の駅を巡りながら、様々な角度から富士山を楽しむことができました。特に本栖湖からの眺めは息を呑む美しさでした。', '富士山一周4日間の旅。各地から見る富士山の表情の違いを楽しみました。', '山梨県南都留郡', 35.4825, 138.9288, 'Published', 42, 289, NOW());
*/
