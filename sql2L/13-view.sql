-- 视图：虚拟表，是从一个或多个表中导出的表

/*
视图特点：
1. 视图是一个虚拟表，不存储数据，只存储查询逻辑
2. 简化复杂查询
3. 保护数据安全，可以只暴露部分字段
4. 视图可以基于视图创建
*/

USE sql2L;

-- ---------- 1. 创建视图 ---------- --

-- 格式：CREATE VIEW 视图名 AS SELECT 查询语句;
CREATE VIEW view_product AS
SELECT pid, pname, price, category_id FROM product;

-- 创建带别名的视图
CREATE VIEW view_product_info AS
SELECT pname AS 商品名, price AS 价格 
FROM product 
WHERE price > 1000;

-- 创建基于多表的视图
CREATE VIEW view_hero_kongfu AS
SELECT h.hid, h.hname, k.kname 
FROM hero h 
LEFT JOIN kongfu k ON h.kongfu_id = k.kid;


-- ---------- 2. 查看视图 ---------- --

-- 查询视图（和查询表一样）
SELECT * FROM view_product;
SELECT * FROM view_product_info;
SELECT * FROM view_hero_kongfu;

-- 查看视图结构
DESC view_product;

-- 查看所有视图
SHOW TABLES;
SHOW FULL TABLES WHERE Table_type = 'VIEW';

-- 查看视图定义
SHOW CREATE VIEW view_product;


-- ---------- 3. 修改视图 ---------- --

-- 格式：CREATE OR REPLACE VIEW 视图名 AS SELECT 查询语句;
CREATE OR REPLACE VIEW view_product AS
SELECT pid, pname, price, category_id, price * 0.9 AS discount_price 
FROM product;

-- 格式：ALTER VIEW 视图名 AS SELECT 查询语句;
ALTER VIEW view_product AS
SELECT pid, pname, price, category_id FROM product;


-- ---------- 4. 更新视图（有限制） ---------- --

/*
可更新视图的条件：
1. 视图中不包含聚合函数（SUM、COUNT、MAX、MIN等）
2. 视图中不包含 DISTINCT、GROUP BY、HAVING
3. 视图中不包含 UNION、UNION ALL
4. 视图的基表中必须有主键
*/

-- 插入数据（如果视图满足条件）
INSERT INTO view_product (pname, price, category_id) VALUES ('新商品', 999, 'c001');

-- 更新数据
UPDATE view_product SET price = 888 WHERE pname = '新商品';

-- 删除数据
DELETE FROM view_product WHERE pname = '新商品';


-- ---------- 5. 删除视图 ---------- --

-- 格式：DROP VIEW 视图名;
DROP VIEW view_product;
DROP VIEW IF EXISTS view_product_info;


-- ---------- 6. 视图使用场景 ---------- --

/*
视图使用场景：
1. 简化复杂查询
2. 保护敏感数据（只暴露部分字段）
3. 提供数据安全
4. 数据汇总和统计
5. 兼容旧版本
*/
