-- ============================================================
-- メニュー入れ替え用 SQL（spec: menu-price-update）
-- 2026-12 受領のメニュー表（system / Shochu&Sake / Whiskey&Brandy / Champagne / Wine&Other）の内容。
--
-- 既存のメニューをすべて削除してから投入する（menu_items は ON DELETE CASCADE で削除される）。
-- トランザクションで実行するため、途中で失敗した場合は元の状態に戻る。何度実行しても同じ結果になる。
-- 管理画面で追加・編集したメニューも消える点に注意。
--
-- 実行: psql "$DATABASE_URL" -f packages/backend/migrations/menu_seed.sql
-- 本番 DB（シードは適用されない）と、旧シード投入済みの開発 DB の両方でこのファイルを使う。
-- 内容は seed.sql のメニュー部分と一致させること（frontend の menu-seed.test.ts で検証）。
-- 価格はすべて税・サービス料別（別途 消費税 10%・サービス料 10%）。
-- ============================================================
BEGIN;

DELETE FROM menu_categories;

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
('c1eebc99-9c0b-4ef8-bb6d-6bb9bd380a16', 'Shot', '', 16);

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
('c1eebc99-9c0b-4ef8-bb6d-6bb9bd380a16', 'クライナー', '¥2,500', '', 3);

COMMIT;
