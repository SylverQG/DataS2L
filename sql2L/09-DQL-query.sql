/*
总的格式:
    SELECT
        字段列表 列名 [AS 别名], 列名 [AS 别名]…
    FROM
        表名
    WHERE
        分组前筛选
    GROUP BY 
        分组字段列表
    HAVING 
        分组后筛选条件
    ORDER BY 
        排序字段列表 列表1[ASC | DESC], 列表2[ASC | DESC]……
    LIMIT 
        偏移量|起始索引, 行数限制｜数据条数
*/


-- ---------- 1. 简单查询 ---------- --
-- 查询所有商品信息
SELECT * FROM product; -- 查询所有商品信息
SELECT pid, pname,price,category_id FROM product; -- 查询所有商品信息
-- 查询所有商品的指定项目
SELECT pname, price FROM product; -- 查询所有商品的指定项目，比如名称和价格
-- 别名查询
SELECT pname AS 商品名称, price AS 商品价格 FROM product AS p; -- 查询所有商品的指定项目，比如名称和价格，使用别名
SELECT pname AS 商品名称, price AS 商品价格 FROM product p; -- 查询所有商品的指定项目，比如名称、价格，使用别名 AS可以省略
-- 修改某列值输出
SELECT pname, price + 100 AS price FROM product AS p; -- 查询所有商品的价格，价格增加100元
SELECT pname, price + 100 pr FROM product p; -- 查询所有商品的指定项目，比如名称、价格，价格增加100元



-- ---------- 2. 条件查询 ---------- --
/*
格式:
    SELECT 字段列表 FROM 表名 WHERE 条件;
条件可以是:
    1.比较运算符(=, !=, >, <, >=, <=)
    2.逻辑运算符(AND, OR, NOT)
    3.like 模糊查询(_ 代表任意一个字符，% 代表任意多个字符)
    4.范围查询(BETWEEN, NOT BETWEEN, IN)
    5.空值查询(IS NULL, IS NOT NULL)
    6.日期时间
    7.正则表达式
    8.子查询
    9.连接查询
*/


-- 查询所有商品的指定项目，比如名称和价格，价格大于等于1000元
SELECT pname, price FROM product WHERE price >= 1000;
-- 查询所有商品的指定项目，比如名称和价格，价格大于等于1000元，且属于c001分类
SELECT pname, price FROM product WHERE price >= 1000 AND category_id = 'c001';
-- 查询所有商品的指定项目，比如名称和价格，价格在1000元到2000元之间
SELECT * FROM product WHERE price BETWEEN 1000 AND 2000;
-- 查询第二个字符为茶的所有商品信息，商品名共计2个字
SELECT * FROM product WHERE pname LIKE '_茶';
-- 查询商品名以茶结尾的所有商品信息
SELECT * FROM product WHERE pname LIKE '%茶';
-- 查询价格为1000元、2000元或者500元的所有商品信息
SELECT * FROM product WHERE price IN (1000, 2000, 500);


-- ---------- 3. 排序查询 ---------- --
/*
格式:
    SELECT 字段列表 FROM 表名 ORDER BY 排序字段列表 列表1[ASC | DESC], 列表2[ASC | DESC]……;
细节：
    1.默认按升序排序
    2.可以按多个字段排序，多个字段之间用逗号隔开
*/

-- 查询所有商品的指定项目，比如名称和价格，按价格升序排序
SELECT pname, price FROM product ORDER BY price ASC;
-- 查询所有商品的指定项目，比如名称和价格，按价格降序排序
SELECT pname, price FROM product ORDER BY price DESC;
-- 查询所有商品的指定项目，比如名称和价格，按价格升序排序，同时按商品名降序排序
SELECT pname, price FROM product ORDER BY price ASC, pname DESC;


-- ---------- 4. 聚合查询 ---------- --

/*
常用聚合函数
    1. COUNT(列名)：统计非 NULL值的数量
    2. SUM(列名)：统计列名的总和
    3. AVG(列名)：统计列名的平均值
    4. MAX(列名)：统计列名的最大值
    5. MIN(列名)：统计列名的最小值
    6. COUNT(*)：统计所有行的数量

    7. ROUND(列名, 小数位数)：对列名进行四舍五入，保留小数位数位
效率
    1. COUNT(主键列) > COUNT(1) > COUNT(列) > COUNT(*)
*/

SELECT COUNT(*) FROM product; -- 查询所有商品的数量
SELECT SUM(price) FROM product; -- 查询所有商品的价格总和
SELECT AVG(price) FROM product; -- 查询所有商品的价格平均值
SELECT MAX(price) FROM product; -- 查询所有商品的价格最大值
SELECT MIN(price) FROM product; -- 查询所有商品的价格最小值

SELECT ROUND(price, 2) FROM product; -- 查询所有商品的价格，保留2位小数


-- ---------- 5. 分组查询 ---------- --
/*
格式:
    SELECT 字段列表 
    FROM 表名 
    GROUP BY 分组字段列表;
细节：
    1.分组字段列表可以是多个字段，多个字段之间用逗号隔开
    2.分组字段列表可以是聚合函数，也可以是普通字段

格式:
    SELECT 字段列表 
    FROM 表名 
    WHERE 组前筛选条件
    GROUP BY 分组字段列表
    HAVING 分组后筛选条件;
细节:
    1.分组查询的查询列只能出现分组字段和聚合函数
    2.组前筛选用WHERE，组后筛选用HAVING
*/

SELECT category_id, COUNT(*) FROM product GROUP BY category_id; -- 查询每个分类的商品数量

SELECT category_id, COUNT(pid) AS 商品数量 FROM product GROUP BY category_id; -- 查询每个分类的商品数量

SELECT category_id, COUNT(pid) AS 商品数量 FROM product GROUP BY category_id HAVING 商品数量 > 0; -- 查询每个分类的商品数量，商品数量大于0

-- ---------- 6. 去重查询 ---------- --

/*
DISTINCT
格式:
    SELECT DISTINCT 字段列表 FROM 表名 WHERE 条件;
细节：
    1.去重查询的查询列只能出现普通字段
    2.去重查询的查询列之间用逗号隔开
    3.字段完全相同，才会被去重查询过滤掉
*/

SELECT DISTINCT category_id FROM product; -- 查询所有分类
SELECT DISTINCT pname, category_id FROM product WHERE price >= 1000; -- 查询所有价格大于等于1000元的分类

-- 当数据量较大时，建议分组查询，而不是去重查询
SELECT category_id FROM product GROUP BY category_id; -- 查询所有分类，去重
SELECT category_id, price FROM product GROUP BY category_id, price; -- 查询所有分类和价格，去重



-- ---------- 7. 分页查询 ---------- --
/*
优点：
    1.可以分页查询数据，避免一次查询所有数据，提高查询效率
    2.可以方便地实现分页显示数据
语法：
    SELECT 字段列表 FROM 表名 LIMIT 偏移量, 行数;
细节：
    1.SQL中每条数据都是有索引的，且索引是从0开始的
    2.参数
    总页数：数据总数量 + 每页数据量 - 1 // 每页数据量
    每页的数据条数：预先设定
    偏移量：(当前页 - 1) * 每页的数据条数
    数据总数量：COUNT(*)
*/

-- 3条数据，每页3条数据
SELECT * FROM product LIMIT 0, 3; -- 查询第1条到第3条数据
SELECT * FROM product LIMIT 3; -- 省略偏移量，默认从第1条数据开始

SELECT * FROM product LIMIT 3, 3; -- 查询第4条到第6条数据

-- 5条数据，每页5条数据
SELECT * FROM product LIMIT 0, 5; -- 查询第1条到第5条数据
SELECT * FROM product LIMIT 5, 5; -- 查询第6条到第10条数据
