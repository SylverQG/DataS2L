-- 索引：用于提高查询效率的数据结构

/*
索引类型：
1. 普通索引（INDEX）：最基本的索引，没有任何限制
2. 唯一索引（UNIQUE）：索引列的值必须唯一，但允许有空值
3. 主键索引（PRIMARY KEY）：特殊的唯一索引，不允许有空值
4. 复合索引（INDEX）：多个字段组合成的索引
5. 全文索引（FULLTEXT）：用于全文搜索
*/

USE sql2L;

-- ---------- 1. 创建索引 ---------- --

-- 建表时创建索引
CREATE TABLE IF NOT EXISTS user (
    id INT PRIMARY KEY AUTO_INCREMENT,
    username VARCHAR(50) NOT NULL,
    email VARCHAR(100),
    age INT,
    -- 普通索引
    INDEX idx_username (username),
    -- 唯一索引
    UNIQUE INDEX idx_email (email),
    -- 复合索引
    INDEX idx_username_age (username, age)
);

-- 建表后添加索引
-- 普通索引
CREATE INDEX idx_pname ON product(pname);
-- 唯一索引
CREATE UNIQUE INDEX idx_unique_email ON user(email);
-- 复合索引
CREATE INDEX idx_category_price ON product(category_id, price);

-- 使用 ALTER TABLE 添加索引
ALTER TABLE product ADD INDEX idx_price (price);
ALTER TABLE product ADD UNIQUE INDEX idx_unique_pid (pid);


-- ---------- 2. 查看索引 ---------- --

-- 查看表的索引
SHOW INDEX FROM product;
SHOW INDEXES FROM product;

-- 查看索引使用情况（MySQL）
EXPLAIN SELECT * FROM product WHERE pname = '联想';


-- ---------- 3. 删除索引 ---------- --

-- 删除索引
DROP INDEX idx_pname ON product;
DROP INDEX idx_category_price ON product;

-- 使用 ALTER TABLE 删除索引
ALTER TABLE product DROP INDEX idx_price;


-- ---------- 4. 索引使用原则 ---------- --

/*
索引优点：
1. 提高查询效率
2. 加速表与表之间的连接
3. 在使用 ORDER BY 和 GROUP BY 时，减少排序和分组的时间

索引缺点：
1. 占用磁盘空间
2. 增加 INSERT、UPDATE、DELETE 的操作时间（需要更新索引）

索引使用建议：
1. 适合建索引的字段：
   - 频繁查询的字段
   - 作为 WHERE 条件的字段
   - 作为 ORDER BY、GROUP BY 的字段
   - 外键字段

2. 不适合建索引的字段：
   - 数据量小的表
   - 频繁更新的字段
   - 区分度不高的字段（如性别、状态）
   - 大文本字段（TEXT、BLOB）
*/
