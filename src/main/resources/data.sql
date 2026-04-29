-- rolesテーブル
INSERT INTO roles (id, name) VALUES (1, 'ROLE_GENERAL') ON CONFLICT (id) DO NOTHING;
INSERT INTO roles (id, name) VALUES (2, 'ROLE_MEMBER') ON CONFLICT (id) DO NOTHING;
INSERT INTO roles (id, name) VALUES (3, 'ROLE_ADMIN') ON CONFLICT (id) DO NOTHING;

-- usersテーブル（パスワードはすべて "password" をBCryptエンコードしたもの）
INSERT INTO users (id, name, furigana, postal_code, address, phone_number, email, password, role_id, enabled) VALUES (1, '侍 太郎', 'サムライ タロウ', '101-0022', '東京都千代田区神田練塀町300番地', '090-1234-5678', 'taro.samurai@example.com', '$2a$10$2JNjTwZBwo7fprL2X4sv.OEKqxnVtsVQvuXDkI8xVGix.U3W5B7CO', 1, true) ON CONFLICT (id) DO NOTHING;
INSERT INTO users (id, name, furigana, postal_code, address, phone_number, email, password, role_id, enabled) VALUES (2, '侍 花子', 'サムライ ハナコ', '101-0022', '東京都千代田区神田練塀町300番地', '090-1234-5678', 'hanako.samurai@example.com', '$2a$10$2JNjTwZBwo7fprL2X4sv.OEKqxnVtsVQvuXDkI8xVGix.U3W5B7CO', 2, true) ON CONFLICT (id) DO NOTHING;
INSERT INTO users (id, name, furigana, postal_code, address, phone_number, email, password, role_id, enabled) VALUES (3, '侍 次郎', 'サムライ ジロウ', '101-0022', '東京都千代田区神田練塀町300番地', '090-1234-5678', 'jiro.samurai@example.com', '$2a$10$2JNjTwZBwo7fprL2X4sv.OEKqxnVtsVQvuXDkI8xVGix.U3W5B7CO', 3, true) ON CONFLICT (id) DO NOTHING;
INSERT INTO users (id, name, furigana, postal_code, address, phone_number, email, password, role_id, enabled) VALUES (4, '侍 義勝', 'サムライ ヨシカツ', '638-0644', '奈良県五條市西吉野町湯川X-XX-XX', '090-1234-5678', 'yoshikatsu.samurai@example.com', '$2a$10$2JNjTwZBwo7fprL2X4sv.OEKqxnVtsVQvuXDkI8xVGix.U3W5B7CO', 1, true) ON CONFLICT (id) DO NOTHING;
INSERT INTO users (id, name, furigana, postal_code, address, phone_number, email, password, role_id, enabled) VALUES (5, '侍 幸美', 'サムライ サチミ', '342-0006', '埼玉県吉川市南広島X-XX-XX', '090-1234-5678', 'sachimi.samurai@example.com', '$2a$10$2JNjTwZBwo7fprL2X4sv.OEKqxnVtsVQvuXDkI8xVGix.U3W5B7CO', 1, true) ON CONFLICT (id) DO NOTHING;
INSERT INTO users (id, name, furigana, postal_code, address, phone_number, email, password, role_id, enabled) VALUES (6, '侍 雅', 'サムライ ミヤビ', '527-0209', '滋賀県東近江市佐目町X-XX-XX', '090-1234-5678', 'miyabi.samurai@example.com', '$2a$10$2JNjTwZBwo7fprL2X4sv.OEKqxnVtsVQvuXDkI8xVGix.U3W5B7CO', 1, true) ON CONFLICT (id) DO NOTHING;
INSERT INTO users (id, name, furigana, postal_code, address, phone_number, email, password, role_id, enabled) VALUES (7, '侍 正保', 'サムライ マサヤス', '989-1203', '宮城県柴田郡大河原町旭町X-XX-XX', '090-1234-5678', 'masayasu.samurai@example.com', '$2a$10$2JNjTwZBwo7fprL2X4sv.OEKqxnVtsVQvuXDkI8xVGix.U3W5B7CO', 1, true) ON CONFLICT (id) DO NOTHING;
INSERT INTO users (id, name, furigana, postal_code, address, phone_number, email, password, role_id, enabled) VALUES (8, '侍 真由美', 'サムライ マユミ', '951-8015', '新潟県新潟市松岡町X-XX-XX', '090-1234-5678', 'mayumi.samurai@example.com', '$2a$10$2JNjTwZBwo7fprL2X4sv.OEKqxnVtsVQvuXDkI8xVGix.U3W5B7CO', 1, true) ON CONFLICT (id) DO NOTHING;
INSERT INTO users (id, name, furigana, postal_code, address, phone_number, email, password, role_id, enabled) VALUES (9, '侍 安民', 'サムライ ヤスタミ', '241-0033', '神奈川県横浜市旭区今川町X-XX-XX', '090-1234-5678', 'yasutami.samurai@example.com', '$2a$10$2JNjTwZBwo7fprL2X4sv.OEKqxnVtsVQvuXDkI8xVGix.U3W5B7CO', 1, true) ON CONFLICT (id) DO NOTHING;
INSERT INTO users (id, name, furigana, postal_code, address, phone_number, email, password, role_id, enabled) VALUES (10, '侍 章緒', 'サムライ アキオ', '739-2103', '広島県東広島市高屋町宮領X-XX-XX', '090-1234-5678', 'akio.samurai@example.com', '$2a$10$2JNjTwZBwo7fprL2X4sv.OEKqxnVtsVQvuXDkI8xVGix.U3W5B7CO', 1, true) ON CONFLICT (id) DO NOTHING;
INSERT INTO users (id, name, furigana, postal_code, address, phone_number, email, password, role_id, enabled) VALUES (11, '侍 祐子', 'サムライ ユウコ', '601-0761', '京都府南丹市美山町高野X-XX-XX', '090-1234-5678', 'yuko.samurai@example.com', '$2a$10$2JNjTwZBwo7fprL2X4sv.OEKqxnVtsVQvuXDkI8xVGix.U3W5B7CO', 1, true) ON CONFLICT (id) DO NOTHING;
INSERT INTO users (id, name, furigana, postal_code, address, phone_number, email, password, role_id, enabled) VALUES (12, '侍 秋美', 'サムライ アキミ', '606-8235', '京都府京都市左京区田中西春菜町X-XX-XX', '090-1234-5678', 'akimi.samurai@example.com', '$2a$10$2JNjTwZBwo7fprL2X4sv.OEKqxnVtsVQvuXDkI8xVGix.U3W5B7CO', 1, true) ON CONFLICT (id) DO NOTHING;

-- categoriesテーブル
INSERT INTO categories (id, name) VALUES (1, '和食') ON CONFLICT (id) DO NOTHING;
INSERT INTO categories (id, name) VALUES (2, '洋食') ON CONFLICT (id) DO NOTHING;
INSERT INTO categories (id, name) VALUES (3, '中華') ON CONFLICT (id) DO NOTHING;
INSERT INTO categories (id, name) VALUES (4, 'ラーメン') ON CONFLICT (id) DO NOTHING;
INSERT INTO categories (id, name) VALUES (5, '居酒屋') ON CONFLICT (id) DO NOTHING;

-- shopsテーブル
INSERT INTO shops (id, category_id, name, image, description, business_hours, price, postal_code, address, phone_number, regular_holiday) VALUES
(1, 1, 'ひつまぶし本店', 'house01.jpg', '名古屋名物のひつまぶしを提供する老舗。香ばしく焼き上げた鰻が絶品。', '11:00-21:00', 3000, '460-0008', '愛知県名古屋市中区栄X-XX-XX', '052-123-4567', '水曜') ON CONFLICT (id) DO NOTHING;
INSERT INTO shops (id, category_id, name, image, description, business_hours, price, postal_code, address, phone_number, regular_holiday) VALUES
(2, 1, '味噌カツ亭', 'house02.jpg', '八丁味噌を使った秘伝のタレが自慢の味噌カツ専門店。', '10:30-22:00', 1500, '450-0002', '愛知県名古屋市中村区名駅X-XX-XX', '052-234-5678', '火曜') ON CONFLICT (id) DO NOTHING;
INSERT INTO shops (id, category_id, name, image, description, business_hours, price, postal_code, address, phone_number, regular_holiday) VALUES
(3, 3, '手羽先唐揚げの店', 'house03.jpg', 'スパイシーなタレで味付けされた名古屋名物の手羽先唐揚げが人気。', '16:00-24:00', 1200, '460-0011', '愛知県名古屋市中区大須X-XX-XX', '052-345-6789', '月曜') ON CONFLICT (id) DO NOTHING;
INSERT INTO shops (id, category_id, name, image, description, business_hours, price, postal_code, address, phone_number, regular_holiday) VALUES
(4, 1, '味噌煮込みうどん処', 'house04.jpg', 'コシのあるうどんと濃厚な味噌スープが特徴の味噌煮込みうどん専門店。', '11:00-20:30', 1300, '464-0850', '愛知県名古屋市千種区今池X-XX-XX', '052-456-7890', '木曜') ON CONFLICT (id) DO NOTHING;
INSERT INTO shops (id, category_id, name, image, description, business_hours, price, postal_code, address, phone_number, regular_holiday) VALUES
(5, 1, 'きしめん亭', 'house05.jpg', 'つるっとしたのど越しの良いきしめんを提供する名店。', '10:00-20:00', 1100, '450-0003', '愛知県名古屋市中村区名駅南X-XX-XX', '052-567-8901', '金曜') ON CONFLICT (id) DO NOTHING;
INSERT INTO shops (id, category_id, name, image, description, business_hours, price, postal_code, address, phone_number, regular_holiday) VALUES
(6, 4, '台湾ラーメン店', 'house06.jpg', '辛さがクセになる名古屋名物の台湾ラーメンを提供。', '18:00-2:00', 800, '460-0021', '愛知県名古屋市中区大須X-XX-XX', '052-901-2345', 'なし') ON CONFLICT (id) DO NOTHING;
INSERT INTO shops (id, category_id, name, image, description, business_hours, price, postal_code, address, phone_number, regular_holiday) VALUES
(7, 5, 'どて煮屋', 'house07.jpg', '濃厚な味噌でじっくり煮込んだどて煮が名物の居酒屋。', '17:00-23:30', 900, '460-0022', '愛知県名古屋市中区金山X-XX-XX', '052-890-1234', '月曜') ON CONFLICT (id) DO NOTHING;
INSERT INTO shops (id, category_id, name, image, description, business_hours, price, postal_code, address, phone_number, regular_holiday) VALUES
(8, 5, 'エビフライ専門店', 'house08.jpg', '名古屋名物のジャンボエビフライが味わえる専門店。', '11:00-22:00', 2500, '460-0012', '愛知県名古屋市中区新栄X-XX-XX', '052-789-0123', '火曜') ON CONFLICT (id) DO NOTHING;
INSERT INTO shops (id, category_id, name, image, description, business_hours, price, postal_code, address, phone_number, regular_holiday) VALUES
(9, 5, '天むすの里', 'house09.jpg', '名古屋名物の天むすを提供。サクサクの天ぷらとご飯の絶妙なバランス。', '9:00-18:00', 1000, '460-0003', '愛知県名古屋市中区錦X-XX-XX', '052-678-9012', '日曜') ON CONFLICT (id) DO NOTHING;
INSERT INTO shops (id, category_id, name, image, description, business_hours, price, postal_code, address, phone_number, regular_holiday) VALUES
(10, 1, '名古屋コーチン料理店', 'house10.jpg', '地鶏「名古屋コーチン」を使った料理が堪能できる専門店。', '11:30-21:00', 3500, '460-0005', '愛知県名古屋市中区丸の内X-XX-XX', '052-012-3456', '水曜') ON CONFLICT (id) DO NOTHING;

-- reviewsテーブル
INSERT INTO reviews (id, shop_id, user_id, comment) VALUES (1, 1, 1, 'ひつまぶしが絶品でした！また食べに来たいです。') ON CONFLICT (id) DO NOTHING;
INSERT INTO reviews (id, shop_id, user_id, comment) VALUES (2, 1, 2, '味噌カツがジューシーでご飯が進みました。') ON CONFLICT (id) DO NOTHING;
INSERT INTO reviews (id, shop_id, user_id, comment) VALUES (3, 2, 4, '名古屋コーチンの親子丼がふわとろで最高でした！') ON CONFLICT (id) DO NOTHING;
INSERT INTO reviews (id, shop_id, user_id, comment) VALUES (4, 3, 5, 'スタッフさんのおすすめ、手羽先がピリ辛でお酒にぴったりでした。') ON CONFLICT (id) DO NOTHING;
INSERT INTO reviews (id, shop_id, user_id, comment) VALUES (5, 4, 6, 'モーニングサービスの小倉トーストが甘くて美味しかったです。') ON CONFLICT (id) DO NOTHING;
INSERT INTO reviews (id, shop_id, user_id, comment) VALUES (6, 5, 7, 'きしめんの出汁が絶妙で、つるっと食べられました。') ON CONFLICT (id) DO NOTHING;

-- favoritesテーブル
INSERT INTO favorites (id, shop_id, user_id) VALUES (1, 1, 1) ON CONFLICT (id) DO NOTHING;
INSERT INTO favorites (id, shop_id, user_id) VALUES (2, 2, 1) ON CONFLICT (id) DO NOTHING;
INSERT INTO favorites (id, shop_id, user_id) VALUES (3, 3, 1) ON CONFLICT (id) DO NOTHING;
INSERT INTO favorites (id, shop_id, user_id) VALUES (4, 4, 2) ON CONFLICT (id) DO NOTHING;
INSERT INTO favorites (id, shop_id, user_id) VALUES (5, 5, 2) ON CONFLICT (id) DO NOTHING;

-- シーケンスをリセット（IDの自動採番が既存データと衝突しないように）
SELECT setval('roles_id_seq', (SELECT MAX(id) FROM roles));
SELECT setval('users_id_seq', (SELECT MAX(id) FROM users));
SELECT setval('categories_id_seq', (SELECT MAX(id) FROM categories));
SELECT setval('shops_id_seq', (SELECT MAX(id) FROM shops));
SELECT setval('reviews_id_seq', (SELECT MAX(id) FROM reviews));
SELECT setval('favorites_id_seq', (SELECT MAX(id) FROM favorites));
