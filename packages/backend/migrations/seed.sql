-- ============================================================
-- ⭐ 注意: このファイルは開発環境専用のテストデータです。
-- 本番環境では絶対に実行しないでください。
-- パスワードは平文で記載されており、セキュリティ上のリスクがあります。
-- ============================================================

-- 管理者データ（パスワード: admin123）
INSERT INTO admins (username, password_hash) VALUES
('admin', crypt('admin123', gen_salt('bf', 10)))
ON CONFLICT (username) DO NOTHING;

INSERT INTO shops (id, name, address, opening_time, closing_time) VALUES
('a0eebc99-9c0b-4ef8-bb6d-6bb9bd380a11', 'TEST New Club TIARA', '北海道函館市本町１－２８ 第５大栄ビル 1F 右', '20:00:00', '02:00:00')
ON CONFLICT (id) DO UPDATE SET
  name = EXCLUDED.name,
  address = EXCLUDED.address,
  opening_time = EXCLUDED.opening_time,
  closing_time = EXCLUDED.closing_time;

-- スタッフデータ
INSERT INTO staffs (id, shop_id, name, role, bio, image_url, sort_order) VALUES
('b1eebc99-9c0b-4ef8-bb6d-6bb9bd380a01', 'a0eebc99-9c0b-4ef8-bb6d-6bb9bd380a11', 'Yuki Tanaka', 'キャスト', '入店５年目のベテランキャスト。明るい笑顔と細やかな気配りで、お客様一人一人に対して特別なひとときをお届けします。', 'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=400&h=400&fit=crop&crop=face', 1),
('b1eebc99-9c0b-4ef8-bb6d-6bb9bd380a02', 'a0eebc99-9c0b-4ef8-bb6d-6bb9bd380a11', 'Rina Suzuki', 'チーフキャスト', '店内No.1の実力派。華やかな雰囲気と知的な会話で、多くのお客様から指名をいただいています。', 'https://images.unsplash.com/photo-1494790108377-be9c29b29330?w=400&h=400&fit=crop&crop=face', 2),
('b1eebc99-9c0b-4ef8-bb6d-6bb9bd380a03', 'a0eebc99-9c0b-4ef8-bb6d-6bb9bd380a11', 'Kenji Yamamoto', 'フロアスタッフ', 'ホール業務を担当。丁寧な接客とスムーズな案内で、お客様に快適な空間を提供します。', 'https://images.unsplash.com/photo-1472099645785-5658abf4ff4e?w=400&h=400&fit=crop&crop=face', 3)
ON CONFLICT (id) DO NOTHING;

-- スタッフ出勤スケジュール
-- Yuki Tanaka: 月・水・金・土
INSERT INTO staff_schedules (staff_id, day_of_week, start_time, end_time) VALUES
('b1eebc99-9c0b-4ef8-bb6d-6bb9bd380a01', 1, '20:00:00', '02:00:00'),
('b1eebc99-9c0b-4ef8-bb6d-6bb9bd380a01', 3, '20:00:00', '02:00:00'),
('b1eebc99-9c0b-4ef8-bb6d-6bb9bd380a01', 5, '20:00:00', '02:00:00'),
('b1eebc99-9c0b-4ef8-bb6d-6bb9bd380a01', 6, '20:00:00', '03:00:00')
ON CONFLICT (staff_id, day_of_week) DO NOTHING;

-- Rina Suzuki: 火・木・金・土
INSERT INTO staff_schedules (staff_id, day_of_week, start_time, end_time) VALUES
('b1eebc99-9c0b-4ef8-bb6d-6bb9bd380a02', 2, '20:00:00', '02:00:00'),
('b1eebc99-9c0b-4ef8-bb6d-6bb9bd380a02', 4, '20:00:00', '02:00:00'),
('b1eebc99-9c0b-4ef8-bb6d-6bb9bd380a02', 5, '20:00:00', '03:00:00'),
('b1eebc99-9c0b-4ef8-bb6d-6bb9bd380a02', 6, '20:00:00', '03:00:00')
ON CONFLICT (staff_id, day_of_week) DO NOTHING;

-- Kenji Yamamoto: 月・火・水・木・土
INSERT INTO staff_schedules (staff_id, day_of_week, start_time, end_time) VALUES
('b1eebc99-9c0b-4ef8-bb6d-6bb9bd380a03', 1, '20:00:00', '02:00:00'),
('b1eebc99-9c0b-4ef8-bb6d-6bb9bd380a03', 2, '20:00:00', '02:00:00'),
('b1eebc99-9c0b-4ef8-bb6d-6bb9bd380a03', 3, '20:00:00', '02:00:00'),
('b1eebc99-9c0b-4ef8-bb6d-6bb9bd380a03', 4, '20:00:00', '02:00:00'),
('b1eebc99-9c0b-4ef8-bb6d-6bb9bd380a03', 6, '20:00:00', '03:00:00')
ON CONFLICT (staff_id, day_of_week) DO NOTHING;

-- ==============================
-- メニューカテゴリとメニュー品目
-- ==============================
-- 内容は menu_seed.sql（入れ替え用）と一致させること。旧メニュー投入済みの DB は menu_seed.sql で入れ替える。
INSERT INTO menu_categories (id, name, description, sort_order) VALUES
('c1eebc99-9c0b-4ef8-bb6d-6bb9bd380a01', 'System', '1セット 60分 / ハーフ 30分', 1),
('c1eebc99-9c0b-4ef8-bb6d-6bb9bd380a02', '焼酎', '', 2),
('c1eebc99-9c0b-4ef8-bb6d-6bb9bd380a03', '日本酒', '', 3),
('c1eebc99-9c0b-4ef8-bb6d-6bb9bd380a04', 'ウイスキー', '', 4),
('c1eebc99-9c0b-4ef8-bb6d-6bb9bd380a05', 'ブランデー', '', 5),
('c1eebc99-9c0b-4ef8-bb6d-6bb9bd380a06', 'Champagne / MOET', '', 6),
('c1eebc99-9c0b-4ef8-bb6d-6bb9bd380a07', 'Champagne / Veuve Clicquot', '', 7),
('c1eebc99-9c0b-4ef8-bb6d-6bb9bd380a08', 'Champagne / Don Perignon', '', 8),
('c1eebc99-9c0b-4ef8-bb6d-6bb9bd380a09', 'Champagne / Soumei', '', 9),
('c1eebc99-9c0b-4ef8-bb6d-6bb9bd380a10', 'Champagne / Belle Epoque', '', 10),
('c1eebc99-9c0b-4ef8-bb6d-6bb9bd380a11', 'Champagne / Angel', '', 11),
('c1eebc99-9c0b-4ef8-bb6d-6bb9bd380a12', 'Champagne / Armand', '', 12),
('c1eebc99-9c0b-4ef8-bb6d-6bb9bd380a13', 'Champagne / MAVAM', '', 13),
('c1eebc99-9c0b-4ef8-bb6d-6bb9bd380a14', '白ワイン', '', 14),
('c1eebc99-9c0b-4ef8-bb6d-6bb9bd380a15', '赤ワイン', '', 15),
('c1eebc99-9c0b-4ef8-bb6d-6bb9bd380a16', 'Shot', '', 16)
ON CONFLICT (id) DO NOTHING;

INSERT INTO menu_items (category_id, name, price, description, sort_order) VALUES
-- System
('c1eebc99-9c0b-4ef8-bb6d-6bb9bd380a01', 'セット料金 20:00〜', '¥4,000', '', 1),
('c1eebc99-9c0b-4ef8-bb6d-6bb9bd380a01', 'セット料金 22:00〜LAST', '¥5,000', '', 2),
('c1eebc99-9c0b-4ef8-bb6d-6bb9bd380a01', '指名料', '¥1,500', '', 3),
('c1eebc99-9c0b-4ef8-bb6d-6bb9bd380a01', '場内指名', '¥2,000', '', 4),
('c1eebc99-9c0b-4ef8-bb6d-6bb9bd380a01', 'シングル料金', '¥1,000', '', 5),
('c1eebc99-9c0b-4ef8-bb6d-6bb9bd380a01', 'Lドリンク', '¥1,000〜', '', 6),
('c1eebc99-9c0b-4ef8-bb6d-6bb9bd380a01', '同伴料', '¥3,000', '', 7),
-- 焼酎
('c1eebc99-9c0b-4ef8-bb6d-6bb9bd380a02', '鏡月', '¥4,000', '', 1),
('c1eebc99-9c0b-4ef8-bb6d-6bb9bd380a02', '金宮', '¥4,000', '', 2),
('c1eebc99-9c0b-4ef8-bb6d-6bb9bd380a02', '黒霧島', '¥6,000', '', 3),
('c1eebc99-9c0b-4ef8-bb6d-6bb9bd380a02', '赤霧島', '¥7,000', '', 4),
('c1eebc99-9c0b-4ef8-bb6d-6bb9bd380a02', '吉四六', '¥10,000', '', 5),
('c1eebc99-9c0b-4ef8-bb6d-6bb9bd380a02', '鍛高譚しそ', '¥4,000', '', 6),
('c1eebc99-9c0b-4ef8-bb6d-6bb9bd380a02', '鍛高譚梅', '¥6,000', '', 7),
-- 日本酒
('c1eebc99-9c0b-4ef8-bb6d-6bb9bd380a03', '澪', '¥4,000', '', 1),
-- ウイスキー
('c1eebc99-9c0b-4ef8-bb6d-6bb9bd380a04', '角', '¥8,000', '', 1),
('c1eebc99-9c0b-4ef8-bb6d-6bb9bd380a04', '竹鶴', '¥45,000', '', 2),
('c1eebc99-9c0b-4ef8-bb6d-6bb9bd380a04', '白州', '¥45,000', '', 3),
('c1eebc99-9c0b-4ef8-bb6d-6bb9bd380a04', '山崎', '¥60,000', '', 4),
('c1eebc99-9c0b-4ef8-bb6d-6bb9bd380a04', 'バランタイン', '¥20,000', '', 5),
('c1eebc99-9c0b-4ef8-bb6d-6bb9bd380a04', 'マッカランシェリーオーク', '¥30,000', '', 6),
('c1eebc99-9c0b-4ef8-bb6d-6bb9bd380a04', 'マッカランダブルカスク', '¥40,000', '', 7),
('c1eebc99-9c0b-4ef8-bb6d-6bb9bd380a04', 'ジャックダニエル', '¥9,000', '', 8),
-- ブランデー
('c1eebc99-9c0b-4ef8-bb6d-6bb9bd380a05', 'ヘネシーVSOP', '¥40,000', '', 1),
('c1eebc99-9c0b-4ef8-bb6d-6bb9bd380a05', 'ヘネシーXO', '¥80,000', '', 2),
-- Champagne / MOET
('c1eebc99-9c0b-4ef8-bb6d-6bb9bd380a06', 'モエ白', '¥23,000', '', 1),
('c1eebc99-9c0b-4ef8-bb6d-6bb9bd380a06', 'モエロゼ', '¥28,000', '', 2),
('c1eebc99-9c0b-4ef8-bb6d-6bb9bd380a06', 'モエネク', '¥33,000', '', 3),
('c1eebc99-9c0b-4ef8-bb6d-6bb9bd380a06', 'モエアイス', '¥38,000', '', 4),
('c1eebc99-9c0b-4ef8-bb6d-6bb9bd380a06', 'モエアイスロゼ', '¥45,000', '', 5),
('c1eebc99-9c0b-4ef8-bb6d-6bb9bd380a06', 'モエNIR', '¥50,000', '', 6),
-- Champagne / Veuve Clicquot
('c1eebc99-9c0b-4ef8-bb6d-6bb9bd380a07', 'ヴーヴイエロー', '¥25,000', '', 1),
('c1eebc99-9c0b-4ef8-bb6d-6bb9bd380a07', 'ヴーヴホワイト', '¥30,000', '', 2),
('c1eebc99-9c0b-4ef8-bb6d-6bb9bd380a07', 'ヴーヴロゼ', '¥33,000', '', 3),
('c1eebc99-9c0b-4ef8-bb6d-6bb9bd380a07', 'ヴーヴリッチ', '¥35,000', '', 4),
('c1eebc99-9c0b-4ef8-bb6d-6bb9bd380a07', 'ヴーヴリッチロゼ', '¥40,000', '', 5),
-- Champagne / Don Perignon
('c1eebc99-9c0b-4ef8-bb6d-6bb9bd380a08', 'ドンペリ白', '¥100,000', '', 1),
('c1eebc99-9c0b-4ef8-bb6d-6bb9bd380a08', 'ドンペリロゼ', '¥160,000', '', 2),
('c1eebc99-9c0b-4ef8-bb6d-6bb9bd380a08', 'P2', '¥180,000', '', 3),
('c1eebc99-9c0b-4ef8-bb6d-6bb9bd380a08', 'ラベイ', 'ASK', '', 4),
-- Champagne / Soumei
('c1eebc99-9c0b-4ef8-bb6d-6bb9bd380a09', 'ブリュット', '¥90,000', '', 1),
('c1eebc99-9c0b-4ef8-bb6d-6bb9bd380a09', 'ナチュール', '¥130,000', '', 2),
('c1eebc99-9c0b-4ef8-bb6d-6bb9bd380a09', 'ロゼ', '¥160,000', '', 3),
-- Champagne / Belle Epoque
('c1eebc99-9c0b-4ef8-bb6d-6bb9bd380a10', '白', '¥130,000', '', 1),
('c1eebc99-9c0b-4ef8-bb6d-6bb9bd380a10', 'ロゼ', '¥230,000', '', 2),
-- Champagne / Angel
('c1eebc99-9c0b-4ef8-bb6d-6bb9bd380a11', 'ブラック', '¥140,000', '', 1),
('c1eebc99-9c0b-4ef8-bb6d-6bb9bd380a11', 'その他各種', 'ASK', '', 2),
-- Champagne / Armand
('c1eebc99-9c0b-4ef8-bb6d-6bb9bd380a12', 'ゴールド', '¥150,000', '', 1),
('c1eebc99-9c0b-4ef8-bb6d-6bb9bd380a12', 'ロゼ', '¥230,000', '', 2),
('c1eebc99-9c0b-4ef8-bb6d-6bb9bd380a12', 'グリーン', '¥300,000', '', 3),
('c1eebc99-9c0b-4ef8-bb6d-6bb9bd380a12', 'シルバー', '¥500,000', '', 4),
-- Champagne / MAVAM
('c1eebc99-9c0b-4ef8-bb6d-6bb9bd380a13', '各種', '¥12,000', '', 1),
-- 白ワイン
('c1eebc99-9c0b-4ef8-bb6d-6bb9bd380a14', 'シャブリ', '¥15,000', '', 1),
-- 赤ワイン
('c1eebc99-9c0b-4ef8-bb6d-6bb9bd380a15', 'シャトーモンペラ', '¥15,000', '', 1),
('c1eebc99-9c0b-4ef8-bb6d-6bb9bd380a15', 'オーパスワン', '¥250,000', '', 2),
-- Shot
('c1eebc99-9c0b-4ef8-bb6d-6bb9bd380a16', 'テキーラ', '¥2,500', '', 1),
('c1eebc99-9c0b-4ef8-bb6d-6bb9bd380a16', 'コカボム', '¥3,500', '', 2),
('c1eebc99-9c0b-4ef8-bb6d-6bb9bd380a16', 'クライナー', '¥2,500', '', 3)
ON CONFLICT (category_id, name) DO NOTHING;

-- ==============================
-- スタッフアカウント（パスワード: staff123）
-- ==============================
INSERT INTO staff_accounts (staff_id, username, password_hash) VALUES
('b1eebc99-9c0b-4ef8-bb6d-6bb9bd380a01', 'yuki', crypt('staff123', gen_salt('bf', 10))),
('b1eebc99-9c0b-4ef8-bb6d-6bb9bd380a02', 'rina', crypt('staff123', gen_salt('bf', 10))),
('b1eebc99-9c0b-4ef8-bb6d-6bb9bd380a03', 'kenji', crypt('staff123', gen_salt('bf', 10)))
ON CONFLICT (staff_id) DO NOTHING;
