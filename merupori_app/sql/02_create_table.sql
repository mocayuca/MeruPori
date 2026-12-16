/*テーブル作成用クエリ*/

-- =========================================
-- カテゴリー
-- ID：0～9
-- =========================================
CREATE TABLE categories
(
    category_id integer PRIMARY KEY,
    category_name varchar(50) NOT NULL
);

ALTER TABLE categories
    OWNER TO merupori_admin;
    
    INSERT INTO categories (category_id, category_name)
VALUES
    (0, 'デジタル・ガジェット'),
    (1, 'アンダーグラウンド・ファッション'),
    (2, 'アクセサリー・宝飾品'),
    (3, 'ゲーム・エンタメ'),
    (4, 'アート・クリエイティブ'),
    (5, 'ビューティー・コスメ'),
    (6, 'サウンド・ミュージック'),
    (7, 'インテリア・雑貨'),
    (8, 'ホビー・カスタム'),
    (9, 'ヴィンテージ・レアアイテム');

-- =========================================
-- users（ユーザー）
-- ID：U0001～（自動採番）
-- =========================================

CREATE SEQUENCE users_id_seq
    START WITH 1
    MINVALUE 1
    MAXVALUE 9999
    NO CYCLE;

CREATE TABLE users
(
    user_id CHAR(5) NOT NULL
        DEFAULT ('U' || LPAD(NEXTVAL('users_id_seq')::TEXT, 4, '0')),
    user_name VARCHAR(50) NOT NULL,
    user_pass VARCHAR(255) NOT NULL,

    PRIMARY KEY (user_id)
);

ALTER TABLE users OWNER TO merupori_admin;
ALTER SEQUENCE users_id_seq OWNER TO merupori_admin;
ALTER SEQUENCE users_id_seq OWNED BY users.user_id;


-- =========================================
-- admins（管理者）
-- ID：A0001～
-- =========================================

CREATE TABLE admins
(
    admin_id CHAR(5) NOT NULL,
    admin_name VARCHAR(50) NOT NULL,
    admin_pass VARCHAR(50) NOT NULL,

    PRIMARY KEY (admin_id)
);

ALTER TABLE admins OWNER TO merupori_admin;

-- =========================================
-- conditions（商品状態）
-- ID：C0001～
-- =========================================
CREATE TABLE conditions
(
    condition_id CHAR(5) NOT NULL,
    condition_name VARCHAR(50) NOT NULL,

    PRIMARY KEY (condition_id),
    UNIQUE (condition_name)
);

ALTER TABLE conditions OWNER TO merupori_admin;


INSERT INTO conditions
    (condition_id, condition_name)
VALUES
    ('C0000', '新品・未使用'),
    ('C0001', '未使用に近い'),
    ('C0002', '目立った傷や汚れなし'),
    ('C0003', 'やや傷や汚れあり'),
    ('C0004', '傷や汚れあり'),
    ('C0005', '全体的に状態が悪い'),
    ('C0006', '見てからのお楽しみ');


-- =========================================
-- deliveries（配達方法）
-- ID：D0001～（自動採番）
-- =========================================

CREATE SEQUENCE deliveries_id_seq
    START WITH 1
    MINVALUE 1
    MAXVALUE 9999
    NO CYCLE;

CREATE TABLE deliveries
(
    delivery_id CHAR(5) NOT NULL
        DEFAULT ('D' || LPAD(NEXTVAL('deliveries_id_seq')::TEXT, 4, '0')),
    delivery_name VARCHAR(50) NOT NULL,

    PRIMARY KEY (delivery_id),
    UNIQUE (delivery_name)
);

ALTER TABLE deliveries OWNER TO merupori_admin;
ALTER SEQUENCE deliveries_id_seq OWNER TO merupori_admin;
ALTER SEQUENCE deliveries_id_seq OWNED BY deliveries.delivery_id;


-- =========================================
-- payments（支払方法）
-- ID：P0001～（自動採番）
-- =========================================

CREATE SEQUENCE payments_id_seq
    START WITH 1
    MINVALUE 1
    MAXVALUE 9999
    NO CYCLE;

CREATE TABLE payments
(
    pay_id CHAR(5) NOT NULL
        DEFAULT ('P' || LPAD(NEXTVAL('payments_id_seq')::TEXT, 4, '0')),
    pay_name VARCHAR(50) NOT NULL,

    PRIMARY KEY (pay_id),
    UNIQUE (pay_name)
);

ALTER TABLE payments OWNER TO merupori_admin;
ALTER SEQUENCE payments_id_seq OWNER TO merupori_admin;
ALTER SEQUENCE payments_id_seq OWNED BY payments.pay_id;


-- =========================================
-- goods（商品）
-- ID：G0001～（自動採番）
-- =========================================

CREATE SEQUENCE goods_id_seq
    START WITH 1
    MINVALUE 1
    MAXVALUE 9999
    NO CYCLE;

CREATE TABLE goods
(
    goods_id CHAR(5) NOT NULL
        DEFAULT ('G' || LPAD(NEXTVAL('goods_id_seq')::TEXT, 4, '0')),
    goods_name VARCHAR(100) NOT NULL,
    price INTEGER NOT NULL,
    register_date TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    memo TEXT NOT NULL,
    status BOOLEAN NOT NULL DEFAULT TRUE,
    category_id INTEGER NOT NULL,
    user_id CHAR(5) NOT NULL,
    condition_id CHAR(5) NOT NULL,
    delivery_id CHAR(5) NOT NULL,
	image_data       BYTEA,     -- 画像バイナリデータ
    image_type  VARCHAR(50),

    PRIMARY KEY (goods_id),

    FOREIGN KEY (category_id)
        REFERENCES categories (category_id),

    FOREIGN KEY (user_id)
        REFERENCES users (user_id),

    FOREIGN KEY (condition_id)
        REFERENCES conditions (condition_id),

    FOREIGN KEY (delivery_id)
        REFERENCES deliveries (delivery_id)
);

ALTER TABLE goods OWNER TO merupori_admin;
ALTER SEQUENCE goods_id_seq OWNER TO merupori_admin;
ALTER SEQUENCE goods_id_seq OWNED BY goods.goods_id;


-- =========================================
-- buys（購入情報）
-- ID：B0001～（自動採番）
-- =========================================

CREATE SEQUENCE buys_id_seq
    START WITH 1
    MINVALUE 1
    MAXVALUE 9999
    NO CYCLE;

CREATE TABLE public.buys
(
    buy_id CHAR(5) NOT NULL
        DEFAULT ('B' || LPAD(NEXTVAL('buys_id_seq')::TEXT, 4, '0')),
    user_id CHAR(5) NOT NULL,
    goods_id CHAR(5) NOT NULL,
    buy_date TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
	pickup_point TEXT NOT NULL,

    PRIMARY KEY (buy_id),

    FOREIGN KEY (user_id)
        REFERENCES users (user_id),

    FOREIGN KEY (goods_id)
        REFERENCES goods (goods_id)
);

ALTER TABLE buys OWNER TO merupori_admin;
ALTER SEQUENCE buys_id_seq OWNER TO merupori_admin;
ALTER SEQUENCE buys_id_seq OWNED BY buys.buy_id;

