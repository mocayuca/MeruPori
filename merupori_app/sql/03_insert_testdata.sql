/*テストデータINSERT用クエリ*/

-- admins
INSERT INTO admins (admin_id,admin_name,admin_pass)
VALUES ('A0001','管理者','admin0123');

--users
INSERT INTO users (user_name,user_pass)
VALUES ('マイケル','testpass'),
('ニコラス','testpass'),
('ゆか','abc123456');

--buys
INSERT INTO buys (user_id,goods_id,pickup_point)
VALUES ('U0001','G0003','河川敷');

--deliveries
INSERT INTO deliveries (delivery_id,delivery_name)
VALUES ('D0001', 'ゆうパック'),
('D0002', '空便'),
('D0003', '船便'),
('D0004', '遠投'),
('D0005', 'ルーラ'),
('D0006', '手渡し');

--payments
INSERT INTO payments(pay_name)
VALUES('代引き');

--goods
INSERT INTO goods(goods_name,price,memo,category_id,user_id,condition_id,delivery_id)
VALUES ('雷親父の盆栽','200','野球ボールも付属してます','7','U0001','C0005','D0006'),
('鬼の金棒','1500','破壊力抜群です','1','U0002','C0004','D0001'),
('チョコレート工場の招待券','10000','あのチョコレート工場の招待券','9','U0002','C0000','D0002'),
('人魚の涙','100000','いのちｎ','1','U0002','C0004','D0001');