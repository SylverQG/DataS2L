/*
表关系
    1.一对一关系
    2.一对多关系
    3.多对多关系
*/

/*
外键与外键约束
作用：保证插入数据的准确性；保证删除数据的完整性
缺点：
    过分强调使用主键外键，导致表关系复杂度增加
    添加外键约束后，数据操作会变慢，因为需要检查外键约束
    实际开发中，很少使用外键约束，而是从代码层面保持表之间的关系
*/

/*
格式：
    CONSTRAINT 约束名 FOREIGN KEY (外键字段) REFERENCES 主表(主键字段)
*/

-- ---------- 1. 外键和外键约束 ---------- --
USE sql2L;
SHOW TABLES;
-- 主表：部门表
CREATE TABLE dept(
    did INT PRIMARY KEY AUTO_INCREMENT,
    dname VARCHAR(10)
);
-- 从表：员工表
CREATE TABLE emp(
    eid INT PRIMARY KEY AUTO_INCREMENT,
    ename VARCHAR(10),
    salary DOUBLE,
    dept_id INT,
    FOREIGN KEY (dept_id) REFERENCES dept(did)
);-- 建表时添加外键约束
INSERT INTO dept VALUES (null, '销售部'), (null, '采购部'), (null, '财务部'),(null,'人力资源部');
-- 插入数据时，需要指定外键字段，否则会报错
INSERT INTO emp VALUES (1, '张三', 5000, 1), (2, '李四', 6000, 2), (3, '王五', 7000, 3), (4, '赵六', 8000, 4), (5, '王二', 9000, 5), (6, '王三', 10000, 6);


-- 删除外键约束
-- 格式：ALTER TABLE 表名 DROP FOREIGN 约束名;
ALTER TABLE emp DROP FOREIGN KEY fk_emp_dept;
SHOW CREATE TABLE emp;

-- 建表后，可以添加外键约束，前提是表数据之间必须是合法的
-- 格式：ALTER TABLE 表名 ADD CONSTRAINT 约束名 FOREIGN KEY (外键字段) REFERENCES 主表(主键字段);
ALTER TABLE emp ADD CONSTRAINT fk_emp_dept FOREIGN KEY (dept_id) REFERENCES dept(did);
SHOW CREATE TABLE emp;


-- ---------- 2. 关联查询操作 ---------- --
/*
1. 笛卡尔积（交叉连接）
2. 有条件连接
    1.有条件连接
        2.内连接：两个表之间有公共字段，连接条件是公共字段的等值关系（交集）AB
        3.左连接：左表的所有记录，右表符合条件的记录（左连接）A+AB
        4.右连接：右表的所有记录，左表符合条件的记录（右连接）B+AB
        5.全连接：左表的所有记录，右表符合条件的记录（全连接）A+B-AB
*/

/*
交叉连接
格式：
    SELECT * FROM 表1, 表2;
    SELECT * FROM 表1 join 表2;
结果：
    会产生大量脏数据，开发一般不用交叉连接
*/

SELECT * FROM hero, kongfu;

/*
有条件连接
格式：
    SELECT * 
    FROM 左表 
    [INNER|LEFT|RIGHT|FULL  JOIN] 右表 
    ON 连接条件; -- 连接条件比如：左表.字段 = 右表.字段
结果：
    会根据条件筛选出符合条件的记录，不会产生脏数据
*/

-- 内连接
-- 显式内连接
SELECT * FROM hero INNER JOIN kongfu ON hero.hid = kongfu.kid;--INNER 可以不写 -- 后面还可以加 WHERE 条件
-- 隐式内连接
SELECT * FROM hero , kongfu WHERE hero.hid = kongfu.kid;-- 等价于内连接

SELECT * FROM hero , kongfu WHERE hero.hid = kongfu.kid;-- 如果没有重名字段，条件可以省略表名

-- 外连接
/*
[LEFT|RIGHT] OUTER JOIN -- OUTER 可以不写
]
*/
-- 左连接
SELECT * FROM hero LEFT JOIN kongfu ON hero.hid = kongfu.kid;-- 左连接：左表的所有记录，右表符合条件的记录（左连接）A+AB
-- 右连接
SELECT * FROM hero RIGHT JOIN kongfu ON hero.hid = kongfu.kid;-- 右连接：右表的所有记录，左表符合条件的记录（右连接）B+AB
-- 全连接
-- mysql 不支持全连接
SELECT * FROM hero FULL JOIN kongfu ON hero.hid = kongfu.kid;-- 全连接：左表的所有记录，右表符合条件的记录（全连接）A+B-AB
-- > 相当于左连接+右连接

-- 使用 UNION 合并多个查询结果
-- SELECT * FROM hero UNION SELECT * FROM kongfu;

SELECT * FROM hero LEFT JOIN kongfu ON hero.hid = kongfu.kid 
UNION -- ALL 保留重复记录。 DISTINCT 去重（默认）
SELECT * FROM kongfu LEFT JOIN hero ON hero.hid = kongfu.kid;


-- ---------- 3. 子查询 ---------- --
/*
子查询：在查询语句中嵌套查询语句，子查询可以查询单条记录，也可以查询多条记录
格式：
    SELECT 字段1, 字段2, ... FROM 表 WHERE 子查询字段 = (子查询 SELECT 字段 FROM 表 WHERE 条件)
*/

SELECT MAX(price) FROM product;
SELECT * FROM product WHERE price = 5000;
-- 合并：查询价格最高的商品
SELECT * FROM product WHERE price = (SELECT MAX(price) FROM product);
-- > 实际 相当于
SELECT * FROM product p JOIN (SELECT MAX(price) FROM product) AS max_price ON p.price = max_price.price;

-- ---------- 4. CASE WHEN ---------- --
/*
CASE WHEN：根据条件进行分支判断
格式：
    CASE 条件
        WHEN 条件1 THEN 结果1
        WHEN 条件2 THEN 结果2
    ELSE 结果n
    END AS 结果字段
*/
-- c001:电脑；c002:家电；c003:饮料；c004:餐饮
SELECT *,
    CASE 
        WHEN category_id = 'c001' THEN '电脑'
        WHEN category_id = 'c002' THEN '家电'
        WHEN category_id = 'c003' THEN '饮料'
        WHEN category_id = 'c004' THEN '餐饮'
        ELSE '其他'
    END AS category_name
FROM product;

-- >简化
SELECT *,
    CASE category_id
        WHEN 'c001' THEN '电脑'
        WHEN 'c002' THEN '家电'
        WHEN 'c003' THEN '饮料'
        WHEN 'c004' THEN '餐饮'
        ELSE '其他'
    END AS category_name
FROM product;