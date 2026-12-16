/*テストデータINSERT用クエリ*/

-- admins
INSERT INTO admins (admin_id,admin_name,admin_pass)
VALUES ('A0001','管理者','admin0123');

--users
INSERT INTO users (user_name,user_pass)
VALUES ('テストユーザー', 'test_password');

--buys
INSERT INTO buys (user_id,goods_id,pickup_point)
VALUES ('U0001','G0001','河川敷');

--deliveries
INSERT INTO deliveries (delivery_id,delivery_name)
VALUES ('1', 'ゆうパック');

--payments
INSERT INTO payments(pay_name)
VALUES('代引き');

--goods
INSERT INTO goods(goods_name,price,memo,category_id,user_id,condition_id,delivery_id)
VALUES ('魔女の粉','800','誰をも魅了する、魔法の粉','8','U0001','C0006','0');